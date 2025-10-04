# Predictive Analytics Assignment - Group 3

## Overview

This project demonstrates comprehensive predictive analytics techniques through two distinct machine learning approaches: regression analysis for power consumption forecasting and classification analysis for standard of living prediction. The work showcases end-to-end data science workflows from raw data processing to model evaluation and visualization.

## Project Structure

### Part A - Electric Power Consumption Prediction
**File:** `PartA.r`

Focuses on predicting electric power consumption using time series regression models. The analysis explores multiple regression approaches to forecast electricity demand patterns and provides insights into future power consumption trends up to 2050.

**Key Features:**
- Four different regression models including linear, polynomial, and logarithmic approaches
- Comprehensive model evaluation using MAE, MSE, RMSE, and R-squared metrics
- Visual comparison of model performance on both training and testing datasets
- Future prediction capabilities with uncertainty analysis

**Dataset:** Electric.csv containing yearly power consumption data in Terawatt-hours

### Part B - Standard of Living Classification
**File:** `PartB.r`

Implements classification algorithms to predict standard of living categories based on socioeconomic indicators. The project includes extensive data preprocessing, exploratory data analysis, and comparison of multiple machine learning algorithms.

**Key Features:**
- Comprehensive data cleaning and preprocessing pipeline
- Missing value handling with median imputation strategies
- Categorical variable encoding and feature engineering
- Three classification algorithms: K-Nearest Neighbors, Support Vector Machine, and Random Forest
- Feature importance analysis and model performance comparison

**Dataset:** living.csv containing country-level demographic, economic, and social indicators

## Technical Implementation

### Data Processing Pipeline
The project implements robust ETL (Extract, Transform, Load) processes with automated data quality assurance:
- **Data Extraction:** CSV file ingestion with proper formatting and encoding
- **Data Transformation:** Missing value detection, data type conversions, categorical encoding, and feature standardization
- **Data Loading:** Clean dataset export for downstream analysis and model training

### Machine Learning Models

**Regression Models (Part A):**
1. Simple Linear Regression
2. Polynomial Regression (2nd degree)
3. Polynomial Regression (3rd degree)
4. Logarithmic Regression

**Classification Models (Part B):**
1. K-Nearest Neighbors (k=7)
2. Support Vector Machine with RBF kernel
3. Random Forest (104 trees)

### Evaluation Metrics
- **Regression:** Mean Absolute Error, Mean Squared Error, Root Mean Squared Error, R-squared
- **Classification:** Accuracy, F1-Score, Confusion Matrix Analysis

## Getting Started

### Prerequisites
The following R packages are required:
```r
install.packages(c("Metrics", "caTools", "ggplot2", "dplyr", "corrplot", 
                   "caret", "e1071", "randomForest", "class", "MLmetrics"))
```

### Running the Analysis

1. **Part A - Power Consumption Analysis:**
   ```r
   source("PartA.r")
   ```
   Ensure `Electric.csv` is available in the `R_files/` directory

2. **Part B - Living Standards Classification:**
   ```r
   source("PartB.r")
   ```
   Ensure `living.csv` is available in the `R_files/` directory

## Results and Insights

### Power Consumption Forecasting
The analysis reveals significant trends in electricity consumption patterns with polynomial models showing superior performance for capturing non-linear growth trends. Model 2 (polynomial degree 2) demonstrates optimal balance between accuracy and complexity for future predictions.

### Standard of Living Classification
Random Forest emerges as the top-performing classifier with robust accuracy and excellent feature importance insights. The model identifies key socioeconomic indicators that most significantly influence living standards across different countries.

## Data Quality and Preprocessing

The project emphasizes rigorous data quality assurance with systematic handling of:
- Missing values through statistical imputation
- Data type inconsistencies and format standardization
- Categorical variable encoding for machine learning compatibility
- Outlier detection and treatment strategies

## Visualization and Reporting

Comprehensive visualizations include:
- Model performance comparisons across different metrics
- Feature importance rankings for interpretability
- Predictive trend analysis with confidence intervals
- Exploratory data analysis with distribution and correlation plots

## Future Enhancements

Potential areas for expansion include:
- Integration with real-time data sources and APIs
- Implementation of advanced ensemble methods
- Cross-validation with temporal splits for time series data
- Integration with cloud-based machine learning platforms
- Development of interactive dashboards for model monitoring

## Technical Notes

- All models include proper train-test splits to ensure unbiased evaluation
- Reproducible results through consistent random seed setting
- Modular code structure for easy maintenance and extension
- Comprehensive error handling and data validation checks

This project demonstrates practical application of machine learning techniques with emphasis on real-world data challenges, model interpretability, and actionable insights for decision-making processes.