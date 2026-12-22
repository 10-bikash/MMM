# Marketing Mix Modeling (MMM)

A standalone, end-to-end Marketing Mix Modeling project covering exploratory data analysis, OLS regression modeling (with heteroscedasticity-robust standard errors and adstock/saturation robustness checks), and an interactive Power BI dashboard for ROI evaluation and what-if budget planning.

## Key Results (`OLS_5` Primary Model)

Across **104 weeks** (`2024-01-07` to `2025-12-28`) and **3 DMAs** (`DMA_501_NYC`, `DMA_602_CHI`, `DMA_803_LA`):

- **Total Sales:** `$48,814,738.56` (`$48,803,231.53` predicted)
- **Total Media Spend:** `$11,299,925.10`
- **Media-Attributed Incremental Revenue:** `$10,764,400.81` (**22.05%** of total revenue; blended ROI: **0.95**)
- **Baseline & Non-Media Revenue:** `$38,050,337.75` (**77.95%** of total revenue, residual of total sales minus media-attributed revenue)
- **Model Fit (train, `n = 218`, HC3 robust SE):** `R² = 0.987`, `Adj. R² = 0.986`, `F = 604.3`, `Durbin-Watson = 1.901`, `AIC = 4229`

| Channel | Total Spend | ROI (`$ / $1`) | Attributed Revenue | Share of Total Revenue | Est. Lift per `+$1,000` | Statistical Significance (`p`) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Google Search** | `$1,372,398.58` | **2.21** | `$3,029,251.08` | 6.21% | `$2,207.27` | `0.000` (significant) |
| **Amazon** | `$1,042,923.47` | **1.32** | `$1,375,226.21` | 2.82% | `$1,318.63` | `0.025` (significant) |
| **Meta** | `$3,464,925.51` | **1.11** | `$3,842,124.40` | 7.87% | `$1,108.86` | `0.000` (significant) |
| **YouTube** | `$2,100,427.54` | 0.55 | `$1,149,967.97` | 2.36% | `$547.49` | `0.093` (caution: not sig. at 5%) |
| **Linear TV** | `$3,319,250.00` | 0.41 | `$1,367,831.14` | 2.80% | `$412.09` | `0.000` (significant) |

> **Highlights:** Google Search delivers the highest return per dollar spent (`2.21x`), Meta generates the largest total incremental revenue (`$3.84M`), and YouTube remains directionally positive across model versions without reaching 5% statistical significance. Because `OLS_5` is linear with constant channel coefficients, marginal lift estimates are flat across spend levels; `OLS_6`/`OLS_7` (adstock + log saturation) are documented as robustness checks (`Adj. R² = 0.982` / `0.980`).

## Business Questions Addressed

1. **Channel Investment:** How much was invested in each media channel during the period?
2. **Return on Spend:** How many dollars of incremental revenue were generated per `$1` spent?
3. **Revenue Share:** What percentage of total revenue came from each marketing channel?
4. **Budget Simulation:** If `+$1,000` (or any selected what-if budget) is added to a channel, how much incremental revenue is expected?
5. **Baseline Demand:** How much revenue is driven by brand equity, distribution, and organic demand rather than media?

## Repository Structure

```text
MMM/
├── data/
│   ├── raw/
│   │   └── cpg_master_daily_mmm_dataset.xlsx     # Daily (2,193 rows) & weekly aggregated (312 rows) synthetic CPG dataset
│   └── outputs/
│       ├── OLS_4_Predictions.xlsx                # OLS_4 predictions & coefficients
│       └── OLS_5_Predictions.xlsx                # Primary OLS_5 predictions & coefficients (Power BI source)
├── notebooks/
│   └── mmm_modelling.ipynb                       # EDA, multicollinearity/VIF checks, OLS modeling, diagnostics & exports
├── bi/
│   ├── powerbi_project/                          # Power BI Project (PBIP) — semantic model & PBIR report
│   │   ├── MarketingROI_MMM.pbip
│   │   ├── MarketingROI_MMM.Report/
│   │   ├── MarketingROI_MMM.SemanticModel/
│   │   └── README.md
│   ├── powerbi_build_assets/                     # Modular Power Query, DAX, Tabular Editor, theme & build docs
│   │   ├── DAX/CalculatedTables.dax
│   │   ├── Model/Model_Design.md
│   │   ├── PowerQuery/                           # M scripts (01_Predictions.m .. 05_KPI_Metadata.m)
│   │   ├── Report/Report_Page_Spec.md
│   │   ├── TabularEditor/                        # Measures grouped across 6 display folders
│   │   ├── AgenticPBI.md
│   │   ├── PBIX_Implementation_Instructions.md
│   │   ├── theme.json
│   │   └── tools_required.md
│   └── MarketingROI_Hub.pbix                     # Packaged Power BI workbook (re-save from PBIP after updating path)
├── docs/
│   ├── mmm_case_study.pdf                        # Full case study & model comparison walkthrough (38 pages)
│   ├── mmm_case_study.docx                       # Editable DOCX version of the case study
│   ├── mmm_framework_guide.docx                  # MMM industry framework & KPI foundations
│   └── powerbi_dashboard_guide.md                # Detailed Power BI dashboard specification
├── .gitignore
└── README.md
```

## Dataset Overview

- **Source type:** Synthetic CPG dataset (aligned with typical syndicated retail panel schemas)
- **Raw granularity:** 2,193 daily observations, 15 columns (zero missing values)
- **Modeled granularity:** 312 weekly DMA observations (104 weeks × 3 DMAs)
- **Media channels:** `Meta Spend`, `Google Search Spend`, `Youtube Spend`, `Amazon Spend`, `Linear TV Spend`
- **Distribution & pricing:** `weighted_distribution_acv`, `feature_and_display_acv`, `base_price_usd`, `promotional_price_usd`
- **External & calendar controls:** `Average_Temperature`, `Holiday_Flag`, `Month`
- **Dimensions & targets:** `date` / `week_end_date`, `dma_code`, `SKU_ID`, `Total_Sales_USD`, `Unit_Sales`

## Model Comparison Summary

| Model | Key Specification | Train `R²` | Adj. `R²` | AIC | Durbin-Watson | Status |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `OLS_4` | Linear OLS (feature-selected weekly model) | `0.987` | `0.985` | `4232` | `1.900` | Baseline comparison |
| **`OLS_5`** | Linear OLS with HC3 robust standard errors | **`0.987`** | **`0.986`** | **`4229`** | **`1.901`** | **Selected primary model** |
| `OLS_6` | Geometric adstock + log saturation (all 5 channels) | `0.984` | `0.982` | `4276` | `2.012` | Robustness check |
| `OLS_7` | Adstock + log saturation (reduced channel set) | `0.982` | `0.980` | `4297` | `2.141` | Robustness check |

## Getting Started

### Prerequisites

- **Python 3.10+** for running the modeling notebook
- **Power BI Desktop** (Windows) for opening, refreshing, and publishing the dashboard

### 1. Run the Python Modeling Notebook

```bash
pip install numpy pandas matplotlib seaborn plotly statsmodels openpyxl jupyter
jupyter notebook notebooks/mmm_modelling.ipynb
```

The notebook reads from `../data/raw/cpg_master_daily_mmm_dataset.xlsx` and exports model prediction workbooks (`OLS_4_Predictions.xlsx`, `OLS_5_Predictions.xlsx`, `OLS_6_Predictions.xlsx`) to `../data/outputs/`.

### 2. Open and Refresh the Power BI Dashboard

1. Open `bi/powerbi_project/MarketingROI_MMM.pbip` in Power BI Desktop.
2. Update `SourcePath` in `bi/powerbi_project/MarketingROI_MMM.SemanticModel/model.bim` (or via **Transform data → Predictions → Advanced Editor**) to point to your local path for `data/outputs/OLS_5_Predictions.xlsx`.
3. Click **Refresh** and verify:
   - `Predictions`: **312** rows
   - `Fact_ChannelSpend`: **1,560** rows
   - **104** distinct weekly dates across **3** DMAs
4. Save a refreshed packaged copy to `bi/MarketingROI_Hub.pbix` via **File → Save As → Power BI Desktop (`*.pbix`)**.

#### Dashboard Pages

1. **Executive Story** — Total revenue, media-attributed incremental revenue, media spend, baseline share, revenue bridge, actual vs. predicted sales, and dynamic executive narrative.
2. **Marketing ROI & Scenario Planning** — Channel ROI ranking (with `1.0` break-even line), spend vs. attributed revenue, investment recommendation matrix (`Scale`, `Increase`, `Maintain`, `Review`), lift per `+$1,000`, and interactive what-if budget simulator (`$0`–`$1,000,000` in `$10,000` increments).
3. **Glossary & KPI Definitions** — KPI metadata, calculation references, and modeling assumptions.

#### DAX Measure Folders (`bi/powerbi_build_assets/TabularEditor/`)

- `01 Revenue` — `Total Revenue`, `Predicted Revenue`, `Total Media Spend`, `Prediction Accuracy %`, channel incremental revenues, `Media Incremental Revenue`, `Feature Display Revenue`, `Baseline Revenue`, `Baseline Share %`
- `02 Contribution` — `Media Contribution %`, `Incremental Revenue`, `Channel Contribution %`, `Revenue Bridge Value`
- `03 ROI` — `Channel Spend`, `Selected Channel ROI`, `Channel ROI`
- `04 What If` — `Additional Budget Value`, `Selected ROI`, `Expected Revenue Impact`, `Net Gain`, `Revenue Lift %`
- `05 Rankings` — `ROI Rank`, `Best ROI Channel`, `Worst ROI Channel`, `Investment Recommendation`
- `06 Narratives` — `Executive Narrative`

## Documentation

- [docs/mmm_case_study.pdf](docs/mmm_case_study.pdf) / [docs/mmm_case_study.docx](docs/mmm_case_study.docx) — End-to-end modeling narrative, EDA charts, model iterations, and business findings.
- [docs/mmm_framework_guide.docx](docs/mmm_framework_guide.docx) — Conceptual MMM framework and KPI foundations.
- [docs/powerbi_dashboard_guide.md](docs/powerbi_dashboard_guide.md) — Dashboard specification, semantic model design, and visual layout requirements.
- [bi/powerbi_project/README.md](bi/powerbi_project/README.md) — PBIP quickstart and validation checklist.
- [bi/powerbi_build_assets/PBIX_Implementation_Instructions.md](bi/powerbi_build_assets/PBIX_Implementation_Instructions.md) — Step-by-step manual build instructions for Power BI Desktop.

## Limitations & Future Work

- **Synthetic dataset:** Results are directional and intended for learning, prototyping, and framework demonstration.
- **Linear ROI assumption:** `OLS_5` estimates flat marginal returns; applying selective adstock/saturation (e.g., for channels exhibiting carry-over) tuned with Optuna or Bayesian MMM (e.g., PyMC-Marketing / Meridian) is a natural next step.
- **Additional features:** Incorporating funnel metrics (impressions, clicks, reach), audience demographics, and richer holiday/promotion flags can improve explanatory power.
- **Power BI binary:** `bi/MarketingROI_Hub.pbix` should be re-saved from `bi/powerbi_project/MarketingROI_MMM.pbip` after configuring your local `SourcePath`.
