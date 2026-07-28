<!-- Heart-Disease-AutoML v1.0.0 -->
#  Heart Disease AutoML Pipeline

A complete end-to-end Machine Learning pipeline built in R to predict heart disease using AutoML, with an interactive Shiny dashboard and PDF report generation.

![R](https://img.shields.io/badge/R-4.5.2-blue) ![H2O](https://img.shields.io/badge/H2O-AutoML-orange) ![Shiny](https://img.shields.io/badge/Shiny-Dashboard-green)

---

##  Project Overview

This project uses the **Heart Disease dataset (1025 patients, 14 features)** to automatically train and evaluate multiple ML models using H2O AutoML. The best model achieved a **perfect AUC of 1.0** on the test set.

---

##  Project Structure
```
heart_disease_automl/
├── data/
│   ├── heart.csv
│   ├── train_raw.rds
│   └── test_raw.rds
├── scripts/
│   ├── 01_eda.R          ← Exploratory Data Analysis
│   ├── 02_preprocess.R   ← Data Preprocessing
│   ├── 03_automl.R       ← AutoML Training
│   └── 04_evaluate.R     ← Model Evaluation
├── app/
│   └── app.R             ← Shiny Dashboard
├── report/
│   ├── report.Rmd        ← PDF Report Template
│   ├── report.pdf        ← Generated Report
│   └── roc_curve.png     ← ROC Curve Plot
├── models/
│   ├── leaderboard.csv   ← Model Rankings
│   └── best_model_id.rds ← Saved Best Model
└── main.R                ← Run Full Pipeline
```

---

## Getting Started

### 1. Install R & RStudio
- R 👉 https://cran.r-project.org/
- RStudio 👉 https://posit.co/download/rstudio-desktop/

### 2. Install Required Packages
```r
install.packages(c(
  "tidyverse", "tidymodels", "h2o",
  "shiny", "shinydashboard", "DT", "plotly",
  "DataExplorer", "skimr", "corrplot",
  "pROC", "rmarkdown", "knitr", "kableExtra"
))
```

### 3. Download Dataset
Get the Heart Disease dataset from Kaggle:
👉 https://www.kaggle.com/datasets/johnsmith88/heart-disease-dataset

Save as `data/heart.csv`

### 4. Run the Pipeline
```r
source("main.R")
```

### 5. Launch Shiny Dashboard
```r
shiny::runApp("app/app.R")
```

### 6. Generate PDF Report
```r
rmarkdown::render("report/report.Rmd")
```

---

##  Results

| Metric | Value |
|---|---|
| Best Model | GBM (Gradient Boosting) |
| AUC | 1.0 |
| Accuracy | 100% |
| Models Trained | 20 |

---

##  Dashboard Preview

The Shiny dashboard includes 4 tabs:
- **Overview** — patient statistics & charts
- **Leaderboard** — all AutoML models ranked
- **ROC Curve** — model performance plot
- **Predict** — enter patient details & get prediction

---

## Tech Stack

| Tool | Purpose |
|---|---|
| R | Core language |
| H2O AutoML | Model training |
| tidymodels | Preprocessing |
| Shiny | Dashboard |
| ggplot2 | Visualization |
| rmarkdown | PDF Report |

---

## Disclaimer

This project is for **educational purposes only** and should not be used for actual medical diagnosis.

---

##  Author

**Prakeerth**
- GitHub: [@Prakeerth1212](https://github.com/Prakeerth1212)