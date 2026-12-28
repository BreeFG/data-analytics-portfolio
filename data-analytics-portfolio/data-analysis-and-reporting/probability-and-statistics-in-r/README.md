# Probability and Statistics in R

Ten short analyses written in R Markdown for a graduate course in probability models for data science (Old Dominion University, Fall 2026). Each one takes a business or engineering question, models it with the right statistical tool, and explains the result in plain language.

## Analyses

| # | Analysis | Business question | Methods |
| --- | --- | --- | --- |
| 01 | [Air quality distributions](01_air_quality_distributions.Rmd) ([output](rendered/01_air_quality_distributions.pdf)) | How do ozone, temperature and wind behave across a summer? | Bar plots, stem-and-leaf, dotplots, histograms, boxplots, grouped boxplots |
| 02 | [YouTube outliers](02_youtube_outliers.Rmd) ([output](rendered/02_youtube_outliers.pdf)) | What is a "typical" top YouTube channel, and who are the true outliers? | Mean vs. median, standard deviation, five-number summary, 1.5 × IQR rule |
| 03 | [Counting and quality-control simulation](03_counting_and_quality_control_simulation.Rmd) ([output](rendered/03_counting_and_quality_control_simulation.pdf)) | How strong is a PIN, and how likely is a test sample to catch a defective batch? | Product rule, permutations, combinations, 10,000-trial simulation |
| 04 | [Netflix retention and Bayes' theorem](04_netflix_retention_bayes.Rmd) | Is a viewer's first genre linked to whether they cancel? | Conditional probability, independence, Bayes' theorem, `prop.table()` |
| 05 | [Credit card fraud signals](05_credit_card_fraud_signals.Rmd) ([output](rendered/05_credit_card_fraud_signals.pdf)) | How well does a transparent rule-based fraud flag work, and what does review cost? | Feature engineering, PMF, CDF, expected value, conditional fraud rate |
| 06 | [Discrete distributions for business cases](06_discrete_distributions_business_cases.Rmd) ([output](rendered/06_discrete_distributions_business_cases.pdf)) | Chip defects, help desk ticket spikes, sales conversions and polling | Binomial, Poisson, geometric, negative binomial, hypergeometric |
| 07 | [LLM API latency](07_llm_api_latency_continuous.Rmd) ([output](rendered/07_llm_api_latency_continuous.pdf)) | How long does an AI API take to return its first token? | Probability density, CDF, `integrate()`, `uniroot()` for the median |
| 08 | [LLM API response times](08_llm_api_response_normal_distribution.Rmd) ([output](rendered/08_llm_api_response_normal_distribution.pdf)) | How often is the API slow, and how many slow calls per hour? | Normal distribution, Empirical Rule simulation, normal approximation to the binomial, exponential distribution |
| 09 | [NBA joint distributions](09_nba_joint_distributions_correlation.Rmd) ([output](rendered/09_nba_joint_distributions_correlation.pdf)) | Do three-point attempts and turnovers rise together? | Joint and marginal PMFs, independence, conditional expectation, covariance, correlation |
| 10 | [Central Limit Theorem](10_central_limit_theorem_business_cases.Rmd) ([output](rendered/10_central_limit_theorem_business_cases.pdf)) | How unusual is an average salary or delivery time, and how does sample size change that? | Sampling distributions, standard error, `pnorm()` |

## How to run

Open any `.Rmd` file in RStudio and click **Knit**. Most analyses need only base R. Lab 03 uses the `gtools` package (`install.packages("gtools")`).

## Data

- 01 uses R's built-in `airquality` dataset.
- 02 uses the [Global YouTube Statistics 2023](https://www.kaggle.com/datasets/nelgiriyewithana/global-youtube-statistics-2023) dataset from Kaggle.
- 05 uses the [Credit Card Fraud Detection](https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud) dataset from Kaggle (`creditcard.csv`).
- 04 used a course-provided dataset that isn't included here.
- 03 and 06 through 10 use given parameters or simulated data, so they need no files.

Place a downloaded file in this folder before knitting the analysis that uses it.

## Skills shown

R, R Markdown, base R graphics, descriptive statistics, outlier detection, probability modeling, simulation with `set.seed()` for reproducibility, and translating statistical results into business recommendations.
