# Nutrition, Physical Activity and Obesity: BRFSS Classification

**Result:** after cleaning 110,880 survey records and removing columns that leaked the answer, a tuned decision tree classified survey questions into their topic area with about 70% cross-validated accuracy, compared with about 51% for logistic regression.

*Course project, M.S. Data Science and Analytics, Old Dominion University.*

## Question
Using the CDC's Behavioral Risk Factor Surveillance System (BRFSS) data on nutrition, physical activity and obesity, can a model predict which topic area (obesity and weight status, physical activity, or fruits and vegetables) a record belongs to from its location, year and demographic group?

## Data
CDC *Nutrition, Physical Activity, and Obesity: Behavioral Risk Factor Surveillance System* dataset (data.cdc.gov): 110,880 rows × 33 columns.

## Approach
1. **Exploration:** structure, missing values, key categories, and summaries of reported percentages by year, topic and state.
2. **Cleaning and leakage control:** dropped rows with no target and removed columns that are aliases of the target (question text and IDs) so the model can't "cheat." This left 97,666 rows.
3. **Feature engineering:** one-hot encoded state and demographic group (about 90 features).
4. **Modeling:** 80/20 train/test split stratified on the target, grid-search hyperparameter tuning with cross-validation, and decision tree, logistic regression, random forest, SVM and KNN models. SVM and KNN were tuned on a stratified subsample to keep run times practical.
5. **Diagnostics:** validation curves and learning curves to check convergence and overfitting.

## Results
| Model | Best cross-validated accuracy |
| --- | --- |
| Decision tree (entropy, max depth 10) | 0.70 |
| Logistic regression (multinomial) | 0.51 |

The notebook also documents why leakage removal matters: with those columns left in, accuracy would be close to 100% and meaningless.

## Files
- [brfss_nutrition_obesity_analysis.ipynb](brfss_nutrition_obesity_analysis.ipynb): exploration, cleaning, modeling and diagnostics

## Tools
Python · pandas · scikit-learn · Matplotlib · Seaborn
