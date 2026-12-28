# Highway Toll Plaza Staffing Simulation

**Recommendation:** open 4 change-making booths and 2 exact-change booths. It's the smallest staffing that keeps average waits under one second for every driver: about 0.9 seconds for drivers who need change and 0.2 seconds for drivers with exact change.

*Course:* BNAL 721 Simulation Modeling, Old Dominion University (December 2026). *Team project.*

## Business question
A toll plaza has eight booths: four that make change and four exact-change only. About 1,180 cars arrive per hour on Friday mornings, and 40% of drivers need change, so they can only use the slower change-making booths. Management sets staffing before each six-hour shift and must open at least two booths of each type. How many of each should be open to keep lines short without paying idle attendants?

## Approach
1. **Input analysis:** fit a distribution to recorded times between car arrivals (exponential, mean about 3.04 seconds) using Arena Input Analyzer.
2. **Model:** built a discrete-event simulation in Arena. Drivers choose the open booth with the shortest line; ties go left for drivers needing change and right for drivers with exact change.
3. **Experiment:** tested all 9 combinations of 2, 3 or 4 booths of each type, with 30 replications of a 6-hour shift per scenario.
4. **Analysis:** compared waiting time, time at the plaza, line length and booth utilization using 95% confidence intervals and Welch comparisons.

## Key results

| Scenario (change + exact) | Avg wait, change cars (s) | Avg wait, exact cars (s) | Avg time at plaza (s) |
| --- | --- | --- | --- |
| 2 + 2 (minimum allowed) | 10.35 ± 0.37 | 1.17 ± 0.03 | 13.27 ± 0.17 |
| 3 + 2 | 2.43 ± 0.06 | 0.46 ± 0.02 | 9.99 ± 0.04 |
| **4 + 2 (recommended)** | **0.89 ± 0.02** | **0.19 ± 0.01** | **9.35 ± 0.02** |
| 4 + 3 | 0.51 ± 0.02 | 0.04 ± 0.00 | 8.67 ± 0.02 |
| 4 + 4 (all open) | 0.39 ± 0.02 | 0.01 ± 0.00 | 8.42 ± 0.02 |

Values are means of 30 runs ± the 95% confidence-interval half-width. All nine scenarios are in the report.

- The number of **change-making** booths drives waits. Adding a third one cut the wait for drivers needing change from 10.3 to 2.4 seconds.
- Past six booths, gains are small. A seventh booth saves about a quarter second per car.

## Files

| Folder | Contents |
| --- | --- |
| [report/](report) | Full business report with appendices: conceptual model, input analysis, model logic, experimental design, output and sensitivity analysis |
| [arena-models/](arena-models) | Arena baseline model (`.doe`, opens in Rockwell Arena) |
| [siman-code/](siman-code) | SIMAN model (`.mod`) and experiment (`.exp`) files, readable as plain text |
| [results/](results) | Scenario comparison workbook with replication data and booth-level detail |

## Skills
Discrete-event simulation · input data analysis · experimental design · confidence intervals · scenario comparison · business reporting

## Team
Mariama Bangura, Bree Freytes-Glover, Bennett Shealor
