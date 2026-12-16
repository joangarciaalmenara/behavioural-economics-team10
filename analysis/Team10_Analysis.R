# Run in RStudio with Source, or with Rscript. Requires the readxl package.
script <- grep("^--file=", commandArgs(), value = TRUE)
source_file <- if (length(script)) gsub("~+~", " ", sub("^--file=", "", script[1]), fixed = TRUE) else sys.frame(1)$ofile
folder <- if (is.null(source_file)) getwd() else dirname(normalizePath(source_file))
path <- file.path(folder, "Team10_Raw_Data.xlsx")
if (!requireNamespace("readxl", quietly = TRUE)) stop("Install the readxl package.")
d <- as.data.frame(readxl::read_excel(path, na = c("", "No answer")))
stopifnot(nrow(d) == 82L, !anyDuplicated(d$paper_id))
group <- factor(d$treatment, levels = c("Self", "Other"))
print(table(Role = d$role, Treatment = group))

versions <- c("abstract", "workplace")
get <- function(version, field) d[[paste0(version, "_", field)]]
percentage <- function(x) 100 * mean(x, na.rm = TRUE)
comparison <- function(x, eligible, alternative = "greater") {
  counts <- table(group[eligible], factor(x[eligible], levels = c(TRUE, FALSE)))
  list(counts = counts, p = fisher.test(counts, alternative = alternative)$p.value)
}
b <- d$role == "B"
a <- d$role == "A"
c_player <- d$role == "C"
profile <- function(version) {
  paste(get(version, "b2_cp_or_ep_if_no_fee"), get(version, "b1_cp_or_ep_if_fee"), sep = " → ")
}
profiles <- setNames(lapply(versions, profile), versions)
stopifnot(all(vapply(profiles, function(x) all(x[b] %in%
  c("CP → CP", "EP → EP", "EP → CP", "CP → EP")), logical(1))))
crowded <- lapply(profiles, function(x) x == "CP → EP")
cat("\nPlayer A, H1 and H3a\n")
a_tests <- lapply(versions, function(v) comparison(get(v, "a_fee_or_no_fee") == "Fee", a))
print(a_tests)
print(p.adjust(vapply(a_tests, function(x) x$p, numeric(1)), "holm"))
b_tests <- lapply(crowded, comparison, eligible = b)
print(b_tests)
print(lapply(profiles, function(x) table(group[b], x[b])))
print(fisher.test(table(group[b], profiles$abstract[b])))

fields <- list(
  Personal = c("c1_ep_appropriateness_if_fee", "c2_ep_appropriateness_if_no_fee"),
  Injunctive = c("c3_others_ep_appropriateness_if_fee", "c4_others_ep_appropriateness_if_no_fee"),
  Expected_CP = c("c5_pct_b_choose_ep_if_fee", "c6_pct_b_choose_ep_if_no_fee")
)
changes <- lapply(versions, function(v) lapply(fields, function(f) get(v, f[2]) - get(v, f[1])))
names(changes) <- versions
cat("\nH2 and H3b, with Holm adjustment within version\n")
norm_tests <- lapply(changes, function(items) {
  estimates <- t(vapply(items, function(x) {
    self <- x[c_player & group == "Self" & !is.na(x)]
    other <- x[c_player & group == "Other" & !is.na(x)]
    c(n_Self = length(self), n_Other = length(other), Self = mean(self),
      Other = mean(other), p = wilcox.test(other, self, exact = FALSE)$p.value)
  }, numeric(5)))
  cbind(estimates, Holm = p.adjust(estimates[, "p"], "holm"))
})
print(norm_tests)
cat("\nAdapted Table 1, complete pairs\n")
for (v in versions) for (measure in names(fields)) {
  f <- fields[[measure]]
  ceiling <- if (measure == "Expected_CP") 100 else 6
  scores <- cbind(No_fee = ceiling - get(v, f[2]), Fee = ceiling - get(v, f[1]))
  valid <- c_player & complete.cases(scores)
  cat(v, measure, "\n")
  print(by(cbind(scores, Change = scores[, 2] - scores[, 1])[valid, , drop = FALSE],
           group[valid], function(x) rbind(mean = colMeans(x), sd = apply(x, 2, sd))))
}

cat("\nH3c, exact permutation of player-level paired changes\n")
change <- as.integer(crowded$workplace[b]) - as.integer(crowded$abstract[b])
self <- group[b] == "Self"
n <- sum(self)
delta <- mean(change[self]) - mean(change[!self])
counts <- table(factor(change, levels = -1:1))
perms <- expand.grid(plus = 0:unname(counts[3]), minus = 0:unname(counts[1]))
perms$zero <- n - perms$plus - perms$minus
perms <- subset(perms, zero >= 0 & zero <= counts[2])
treated_sum <- perms$plus - perms$minus
differences <- treated_sum/n - (sum(change) - treated_sum)/(length(change) - n)
weights <- choose(counts[3], perms$plus) * choose(counts[1], perms$minus) *
  choose(counts[2], perms$zero) / choose(length(change), n)
stopifnot(abs(sum(weights) - 1) < 1e-10)
p_perm <- sum(weights[abs(differences) >= abs(delta) - 1e-12])
print(table(group[b], change))
print(c(gap_change_pp = delta * 100, p = p_perm))
# This test assumes individual exchangeability; there was one classroom per treatment.

cat("\nAppendix paired cooperation and crowded-out status\n")
paired_test <- function(x, y, keep) {
  gain <- sum(!x[keep] & y[keep])
  loss <- sum(x[keep] & !y[keep])
  c(before = percentage(x[keep]), after = percentage(y[keep]),
    gain = gain, loss = loss, p = if (gain + loss) binom.test(gain, gain + loss)$p.value else 1)
}
cooperation <- do.call(rbind, lapply(levels(group), function(g) {
  t(vapply(c("b2_cp_or_ep_if_no_fee", "b1_cp_or_ep_if_fee"), function(f) {
    paired_test(get("abstract", f) == "CP", get("workplace", f) == "CP", b & group == g)
  }, numeric(5)))
}))
print(cbind(cooperation, Holm = p.adjust(cooperation[, "p"], "holm")))
print(sapply(levels(group), function(g) paired_test(crowded$abstract, crowded$workplace, b & group == g)))
for (g in levels(group)) print(sapply(names(fields), function(m) {
  x <- changes$abstract[[m]]
  y <- changes$workplace[[m]]
  keep <- c_player & group == g & complete.cases(x,y)
  c(mean_change = mean(y[keep]-x[keep]), p = wilcox.test(y[keep], x[keep], paired = TRUE, exact = FALSE)$p.value)
}))
cat("\nFinal questionnaire\n")
print(table(d$role, d$same_or_different, useNA = "ifany"))
keep <- b & d$same_or_different %in% c("Different", "Same")
tab <- table(d$same_or_different[keep], (profiles$abstract != profiles$workplace)[keep])
print(tab)
print(fisher.test(tab))

stopifnot(round(b_tests$abstract$p, 3) == .622, round(b_tests$workplace$p, 3) == .021,
          round(delta * 100, 1) == 34.5, round(p_perm, 3) == .020)

cat("\nAppendix H1 logistic model\n")
model <- glm(crowded$abstract[b] ~ self, family = binomial())
print(summary(model)$coefficients)
coef_self <- coef(model)[2]
se_self <- sqrt(vcov(model)[2, 2])
print(exp(c(OR = unname(coef_self), lower = coef_self - qnorm(.975)*se_self,
            upper = coef_self + qnorm(.975)*se_self)))

# Exact rank-sum permutation with ties, defining the two-sided p by twice
# the smaller inclusive tail. Compute the rank-sum distribution by counting
# subsets of each size and (doubled) rank sum.
rank_permutation <- function(x, y) {
  scores <- as.integer(2 * rank(c(x, y)))
  n <- length(x)
  observed <- sum(scores[seq_len(n)])
  counts <- matrix(0, nrow = n + 1, ncol = sum(scores) + 1)
  counts[1, 1] <- 1
  for (i in seq_along(scores)) {
    score <- scores[i]
    columns <- seq_len(ncol(counts) - score)
    for (j in seq(min(i, n), 1)) {
      counts[j + 1, columns + score] <- counts[j + 1, columns + score] +
        counts[j, columns]
    }
  }
  dist <- counts[n + 1, ] / choose(length(scores), n)
  sums <- seq_along(dist) - 1
  min(1, 2 * min(sum(dist[sums <= observed]), sum(dist[sums >= observed])))
}
cat("\nExploratory subgroup comparisons (exact rank permutation for C)\n")
for (field in c("gender", "game_theory_course")) {
  levels_sub <- if (field == "gender") c("Female", "Male") else c("Yes", "No")
  rows <- list()
  for (version in versions) for (role in c("A", "B", "C")) {
    outcome <- switch(role, A = get(version, "a_fee_or_no_fee") == "Fee",
                      B = crowded[[version]], C = changes[[version]]$Personal)
    values <- lapply(levels_sub, function(g) {
      outcome[which(d$role == role & d[[field]] == g & !is.na(outcome))]
    })
    if (role == "C") {
      p <- rank_permutation(values[[1]], values[[2]])
    } else {
      counts <- t(vapply(values, function(x) c(sum(x), sum(!x)), numeric(2)))
      p <- fisher.test(counts)$p.value
    }
    desc <- vapply(values, function(x) {
      if (role == "C") sprintf("%+.2f (n=%d)", mean(x), length(x))
      else sprintf("%d/%d", sum(x), length(x))
    }, character(1))
    rows[[length(rows) + 1]] <- data.frame(version, role, first = desc[1], second = desc[2], p)
  }
  results <- do.call(rbind, rows)
  results$Holm <- p.adjust(results$p, "holm")
  cat(field, paste(levels_sub, collapse = " vs "), "\n")
  print(results, row.names = FALSE)
}

cat("\nSource values for the experimental charts\n")
chart_data <- do.call(rbind, lapply(versions, function(v) {
  count <- table(group[b], factor(profiles[[v]][b],
    levels = c("CP → CP", "EP → EP", "EP → CP", "CP → EP")))
  cells <- as.data.frame(count, responseName = "count")
  names(cells)[1:2] <- c("treatment", "profile")
  cells$version <- v
  cells$n <- as.integer(rowSums(count)[cells$treatment])
  cells$percent <- 100 * cells$count / cells$n
  cells
}))
print(chart_data, row.names = FALSE)
write.csv(chart_data, file.path(folder, "Team10_Chart_Data.csv"), row.names = FALSE)
