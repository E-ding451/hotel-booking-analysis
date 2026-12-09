# Hotel Booking Analysis

## Overview
This project uses the Hotel Booking Demand dataset, obtained from Kaggle. The original dataset was published in 2019 by Nuno Antonio, Ana de Almeida, and Luis Nunes and contains 119,390 reservations across two hotels in Portugal.

The aim of this project was to investigate hotel cancellation patterns, booking lead time trends, and factors associated with average daily rate (ADR). These findings could help hotels better understand customer behavior, anticipate demand, and inform pricing decisions.

## Technologies
- R
- Statistical hypothesis testing
- Analysis of Variance (ANOVA)
- Multiple linear regression
- Exploratory data analysis and visualization

## Methodology

The dataset was imported into R, explored, and prepared for statistical analysis. Relevant variables were selected based on the research questions, and total nights were calculated by combining weekday and weekend stays. Histograms, bar plots, and boxplots were used to examine variable distributions and identify potential outliers.

Three research questions were investigated:

1. **Are first-time guests more likely to cancel their reservations than returning guests?** A two-sample proportion hypothesis test was conducted to compare cancellation rates between the two groups.

2. **Does average booking lead time differ across market segments?** A one-way ANOVA and Tukey's HSD test were conducted to identify significant differences in average booking lead times across market segments.

3. **Which reservation characteristics are significant predictors of average daily rate?** A multiple linear regression model was constructed using eight predictors. Backward stepwise selection, residual analysis, and outlier removal were performed to evaluate model performance and assumptions.

## Results

### Cancellation Patterns
- Approximately 37.79% of first-time guest reservations were canceled, compared to 14.49% of returning guest reservations.
- First-time guest reservations were approximately 2.61 times as likely to be canceled.
- The difference was statistically significant (p < 0.05).

### Booking Lead Time
- Average booking lead times differed significantly across market segments.
- Of the 28 pairwise comparisons conducted using Tukey's HSD test, 18 were statistically significant.
- Group reservations were made approximately 137 days earlier than direct reservations and 104 days earlier than online travel agency reservations, on average.

### Average Daily Rate
- Backward stepwise selection retained all eight predictors.
- The original regression model explained approximately 40.52% of the variation in ADR.
- After removing an extreme outlier, the model's R² increased to 44.73%, while the residual standard error decreased from €38.98 to €35.80.
- Guest composition, seasonality, and booking history were among the factors associated with room pricing.

These findings suggest that customer booking history, market segmentation, and reservation characteristics can provide useful insights into hotel demand and pricing.

## Limitations and Future Work

The dataset represents only two hotels in Portugal, limiting the generalizability of the findings. Additionally, several assumptions of ANOVA and multiple linear regression were violated, including normality and constant variance. Therefore, statistical significance and model estimates should be interpreted with caution.

Future work could explore alternative statistical methods, variable transformations, additional explanatory variables, and machine learning models to improve predictive performance. Evaluating models on unseen data would also help assess their generalizability.

## How to Run

1. Download and install R from https://cran.r-project.org/.
2. Download the Hotel Booking Demand dataset from Kaggle.
3. Place `hotel_bookings.csv` in the same directory as the R script.
4. Set the working directory to the project folder.
5. Run the R script to reproduce the statistical analyses and visualizations.

## References

- Mostipak, J. (2019). Hotel Booking Demand. Kaggle. https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand
- Antonio, N., de Almeida, A., & Nunes, L. (2019). Hotel booking demand datasets. Data in Brief, 22, 41–49.
