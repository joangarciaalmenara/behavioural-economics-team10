# The Motive Matters · Team 10 classroom experiment

**Behavioural Economics · University of Amsterdam · 2026**

Does a fee change cooperation differently when it protects the person who imposes it and when it protects someone else? We adapted the abstract game from Nosenzo, Xiao and Xue (2024), then added a hypothetical workplace version to see whether the same behavioural patterns appeared in a more concrete setting.

## Experiment design

Player A chooses whether to impose a fee on B's Exclusive Project (EP). Player B uses the strategy method to specify a choice between the Communal Project (CP) and EP for both possible decisions by A. Player C observes the scenarios and answers questions about appropriateness and expected behaviour. In **Self**, A benefits from imposing the fee. In **Other**, A pays a cost to protect C. B's monetary incentives are identical across treatments for a given scenario and fee condition.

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

## Reference

Nosenzo, D., Xiao, E., & Xue, N. (2024). *The motive matters: Experimental evidence on the expressive function of punishment*. Games and Economic Behavior, 148, 44–67. [https://doi.org/10.1016/j.geb.2024.08.004](https://doi.org/10.1016/j.geb.2024.08.004)
