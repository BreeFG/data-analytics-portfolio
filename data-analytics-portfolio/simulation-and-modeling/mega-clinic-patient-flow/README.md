# Mega Clinic Patient Flow Simulation

**Recommendation:** invest in faster exam equipment. It cut average time in the clinic from 129.5 to 72.8 minutes (about 44%), far more than the other options.

*Course:* BNAL 721 Simulation Modeling, Old Dominion University (November 2026). *Team project.*

## Business question
A 24/7 clinic was getting low patient satisfaction scores because of long visits. Management could afford one of three changes at the same cost: add a second nurse, buy faster exam equipment, or expand exam procedures so fewer patients need repeat exams. Which change shortens patient visits the most?

## Approach
1. **Conceptual model:** mapped patient flow through sign-in, the nurse's station, exam rooms, lab/X-ray and checkout, including patients who return to the exam room more than once.
2. **Model:** built a discrete-event simulation in Arena with exponential arrivals (mean 5.95 minutes), triangular service times and branching probabilities for each route.
3. **Experiment:** ran the current clinic and the three alternatives, each for 30 simulated days per replication.
4. **Analysis:** compared total visit time and station waits using 95% confidence intervals.

## Key results

| Option | Avg visit time (min) | Change vs. current |
| --- | --- | --- |
| Current operations | 129.5 | |
| Second nurse | 126.7 | -2.1% |
| Expanded exam procedures | 118.8 | -8.2% |
| **Faster exam equipment** | **72.8** | **-43.8%** |

- With faster equipment, the 95% confidence interval (71.0 to 74.6 minutes) doesn't overlap the current clinic's (112.0 to 146.9), so the improvement is statistically clear.
- A second nurse shortened the nurse's station wait but left patients waiting for exams, which is where the bottleneck was.

## Files

| Folder | Contents |
| --- | --- |
| [report/](report) | Full business report with conceptual model, input analysis, model logic, experimental design and results appendices |
| [arena-models/](arena-models) | Arena models for the baseline and all three alternatives (`.doe`) |
| [siman-code/](siman-code) | SIMAN model and experiment files for the baseline and second-nurse scenarios |
| [results/](results) | Arena output reports for each scenario, plus the tables and charts used in the report |

## Skills
Discrete-event simulation · bottleneck analysis · healthcare operations · confidence intervals · business reporting

## Team
Mariama Bangura, Bree Freytes-Glover, Nydera Flythe
