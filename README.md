# The Motive Matters · Team 10 classroom experiment

**Behavioural Economics · University of Amsterdam · 2026**

Does a fee change cooperation differently when it protects the person who imposes it and when it protects someone else? We adapted the abstract game from Nosenzo, Xiao and Xue (2024), then added a hypothetical workplace version to see whether the same behavioural patterns appeared in a more concrete setting.

## Experiment design

Player A chooses whether to impose a fee on B's Exclusive Project (EP). Player B uses the strategy method to specify a choice between the Communal Project (CP) and EP for both possible decisions by A. Player C does not choose a project or impose the fee. C rates the appropriateness of B choosing EP and predicts how often B players would choose it. In **Self**, A benefits from imposing the fee. In **Other**, A pays a cost to protect C. B's monetary incentives are identical across treatments for a given scenario and fee condition.

Participants first completed the abstract game and then the workplace game, which used an Alderwick Logistics scenario and multiplied nominal payoffs by 7.5. Both games used hypothetical payoffs. The dataset contains 82 participant records across two classroom sessions, including 31 players B (14 Self and 17 Other).

| Player B profile | No fee | Fee |
| --- | --- | --- |
| Always CP | CP | CP |
| Always EP | EP | EP |
| Crowded in | EP | CP |
| Crowded out | CP | EP |

## Theoretical contribution

The original model measures relative stigma as the appropriateness of CP minus the appropriateness of EP. Our questionnaire asked C to rate EP, so the adaptation uses EP disapproval, obtained as 6 minus the 1–5 EP appropriateness rating. These two measures change by the same amount across fee conditions when the CP rating stays fixed. C's answers provide an indirect measure of the norm B might perceive.

B chooses CP when the perceived social cost of EP is at least as large as EP's monetary advantage. The two thresholds are 4 without the fee and 2 with it in the abstract game, and 30 and 15 in the workplace game. This means scaling money alone can change which players fall into the crowded-out profile. If both the monetary advantage and the weighted social cost scale proportionally, the model preserves each choice. The [technical note](theory/Team10_Original_and_Adapted_Model.pdf) derives the rules and works through examples.

## Results

| Outcome | Abstract | Workplace |
| --- | --- | --- |
| A chose the fee | Self 9/14 (64.3%), Other 1/13 (7.7%). Holm-adjusted p = .0064. | Self 8/14 (57.1%), Other 2/13 (15.4%). Holm-adjusted p = .0310. |
| B showed crowding-out | Self 2/14 (14.3%), Other 2/17 (11.8%). One-sided Fisher p = .622. | Self 6/14 (42.9%), Other 1/17 (5.9%). One-sided Fisher p = .021. |

The Self–Other crowding-out gap widened by 34.45 percentage points between versions. The exploratory paired permutation test returned p = .020 under individual exchangeability. For C, the script tests fee-related changes in personal disapproval, perceived injunctive disapproval and expected CP choices. None of those contrasts was significant at 5% after Holm adjustment within version. The workbook retains the original appropriateness items and the expected EP percentages. The analysis expresses changes in disapproval and converts expected EP to expected CP as 100 minus the expected EP percentage.

The workplace story, payoff scale and fixed presentation order changed together. The design therefore cannot isolate their individual effects. With one classroom per treatment, classroom differences can also contribute to the observed treatment gaps. The sample and number of switches are small, and C's ratings do not directly measure B's beliefs or estimate B's sensitivity to norms.

## From questionnaire to statistical contrast

| Question | Unit and comparison | Method and location |
| --- | --- | --- |
| Does A choose the fee more often in Self? | One fee decision per A per version. A missing decision reduces the Other denominator to 13 in each version. | One-sided Fisher exact tests, with Holm adjustment over the two versions. Slide 9. |
| H1 and H3a · Is crowding-out more common in Self? | One profile per B per version, based on the two conditional choices. Compare the proportion of CP → EP profiles in Self and Other within each version. | One-sided Fisher exact tests. Slides 11 and 14. The appendix also provides a logistic model and a global exact test of the abstract profile distribution. |
| H2 and H3b · Do C’s responses to the fee differ by treatment? | Calculate the fee-minus-no-fee change for each C with both answers, then compare the changes across treatments in the same version. | Two-sided Mann–Whitney tests, with Holm adjustment across the three measures within each version. Slides 13 and 15. |
| H3c · Does the Self–Other difference in crowding-out change across versions? | For each B, subtract abstract crowded-out status from workplace crowded-out status. Compare these paired changes across treatments. | Exact permutation test under individual exchangeability. Slide 16. |
| Appendix · Does cooperation change across versions? | For each treatment and fee condition, count the same B players switching EP → CP and CP → EP from abstract to workplace. | Exact paired tests, with Holm adjustment over four comparisons. Slide 36. |

The C questionnaire is organised in pairs. C1–C2 record C’s own EP appropriateness ratings. C3–C4 record C’s beliefs about how others rate EP’s appropriateness. C5–C6 record the expected percentage of B players choosing EP. Within each pair, the first item is for a fee and the second for no fee. Since disapproval is 6 minus appropriateness, its fee-minus-no-fee change is C2 − C1 for the personal score and C4 − C3 for the perceived injunctive score. Likewise, the change in expected CP is C6 − C5 in percentage points.

The abstract injunctive contrast has an unadjusted p-value of .027 and a Holm-adjusted p-value of .081. The Self/no-fee cooperation comparison across versions moves from 14.3% to 57.1% (six switches to CP and zero in the opposite direction), with unadjusted p = .031 and Holm-adjusted p = .125. The adjusted values are the ones used for the corresponding families of tests in the final slides.

## Materials and replication

| Resource | Files |
| --- | --- |
| Presentation | [PowerPoint](presentation/Team10_Punishment_Motives_Final.pptx) and [PDF with appendix](presentation/Team10_Punishment_Motives_Final.pdf) |
| Protocol | [Instructions and answer sheets](materials/Team10_Classroom_Procedure_and_Instructions_Corrected.pdf) and [procedure as run](materials/Team10_Procedure_As_Run.md) |
| Videos | [Self instructions](videos/Team10_Instructions_Self.mp4) and [Other instructions](videos/Team10_Instructions_Other.mp4) |
| Data | [Raw Excel workbook](analysis/Team10_Raw_Data.xlsx), [CSV export](analysis/Team10_Raw_Data.csv) and [chart data](analysis/Team10_Chart_Data.csv) |
| R analysis | [Script](analysis/Team10_Analysis.R), [saved results](analysis/Team10_R_Results.txt) and [supplementary tables](analysis/) |
| Model comparison | [Original and adapted models](theory/Team10_Original_and_Adapted_Model.pdf) |

Install the R package `readxl`, then open `analysis/Team10_Analysis.R` in RStudio and click **Source**. The script reads the Excel workbook from the same directory. To reproduce and compare the console output from the repository root:

```sh
Rscript analysis/Team10_Analysis.R > reproduced-results.txt
diff analysis/Team10_R_Results.txt reproduced-results.txt
```

The script covers A's fee choices, B's crowding-out and cooperation profiles, C's three response measures, paired comparisons, the final questionnaire, an exploratory logistic model and subgroup analyses. Sample sizes vary by analysis because some responses are missing.

## File versions and scope

- The PowerPoint, workbook, chart data and saved R output come from the final `Team10_Entrega` archive. The R script comes from the same archive with a local-path fix for folders containing spaces.
- The 41-page PDF is the final presentation export. The seven-page instructions are the corrected classroom handout, including the procedure and the Self and Other sheets. The separate procedure note records how the Self session was run.
- The two MP4s are the available treatment-specific instruction copies. The filenames were standardised to make the treatment obvious.
- The standalone H2 and workplace cooperation tables report unadjusted p-values. The final slides and R output also show the Holm-adjusted values.
- The model comparison is a follow-up to the classroom presentation. The repository is private and includes the participant-level workbook and CSV.

## Reference

Nosenzo, D., Xiao, E., & Xue, N. (2024). *The motive matters: Experimental evidence on the expressive function of punishment*. Games and Economic Behavior, 148, 44–67. [https://doi.org/10.1016/j.geb.2024.08.004](https://doi.org/10.1016/j.geb.2024.08.004)
