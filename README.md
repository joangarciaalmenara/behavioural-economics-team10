# The Motive Matters · Team 10 classroom experiment

Behavioural Economics, University of Amsterdam. This classroom project revisits the expressive function of punishment and extends the abstract game with a hypothetical workplace version.

| Folder | Contents |
| --- | --- |
| [Presentation](presentation/) | Final slides in PowerPoint and PDF, including the appendix |
| [Materials](materials/) | Classroom instructions, response sheets and procedure as run |
| [Videos](videos/) | Instructional videos for Self and Other |
| [Analysis](analysis/) | Raw Excel and CSV data, R script, saved output, chart data and supporting tables |
| [Theory](theory/) | Comparison of the original and adapted models, decision rules and payoff scaling |

## Reproduce the analysis

Install the R package `readxl`, then open `analysis/Team10_Analysis.R` in RStudio and click **Source**. From the repository root, the equivalent command is:

```sh
Rscript analysis/Team10_Analysis.R
```

The script reads the Excel file from its own folder. The saved output and chart data are provided alongside it.

## Original study

Nosenzo, D., Xiao, E., & Xue, N. (2024). *The motive matters: Experimental evidence on the expressive function of punishment*. Games and Economic Behavior, 148, 44–67. [Article](https://doi.org/10.1016/j.geb.2024.08.004)
