# Power BI Dashboard Build Guide

# MarketingROI Power BI Build Specification
## MMM POC Dashboard using OLS_5 Predictions

---

# Objective

Build a 3-page Power BI report using the Marketing Mix Model (MMM) output dataset.

Primary dataset:

- data/outputs/OLS_5_Predictions.xlsx
- Sheet: Predictions

Purpose:

Create an executive-ready storytelling dashboard that answers:

1. How did the business perform?
2. What drove revenue?
3. Which channels generated the highest return?
4. What should be the next investment decision?
5. What happens if additional budget is invested?
6. How are all KPIs calculated?

Audience:

- CMO
- VP Marketing
- Finance Leadership
- Sales Leadership
- Marketing Analytics Teams

The report must look like a modern consulting-style MMM dashboard.

---

# REPORT STRUCTURE

Create exactly 3 pages:

1. Executive Story
2. Marketing ROI & Scenario Planning
3. Glossary & KPI Definitions

---

# DATA MODEL

## Fact Table

Predictions

Expected fields:

Date Fields

- week_end_date
- Month

Business Metrics

- Total_Sales
- Predicted Value

Media Variables

- Total_Meta_Spend
- Total_Google_Search_Spend
- Total_Youtube_Spend
- Total_Amazon_Spend
- Total_Linear_TV_Spend

Merchandising

- Avg_Feature_&_Display_ACV

Model Coefficients

- coef_Total_Meta_Spend
- coef_Total_Google_Search_Spend
- coef_Total_Youtube_Spend
- coef_Total_Amazon_Spend
- coef_Total_Linear_TV_Spend
- coef_Avg_Feature_&_Display_ACV

Geography

- dma_code

---

## Dimension Table – Date

Create Dim_Date

Columns:

Date

Year

Quarter

MonthNumber

MonthName

YearMonth

MonthStart

MonthEnd

DAX:

Year =
YEAR(Dim_Date[Date])

Quarter =
"Q" & FORMAT(Dim_Date[Date],"Q")

MonthName =
FORMAT(Dim_Date[Date],"MMM")

YearMonth =
FORMAT(Dim_Date[Date],"YYYY-MM")

---

## Dimension Table – Channel

Dim_Channel

| Channel | ROI_Coefficient |
|----------|-----------|
| Meta | 1.10886205 |
| Google Search | 2.20726772 |
| Amazon | 1.31862620 |
| YouTube | 0.54749233 |
| Linear TV | 0.41209042 |

Add Sorting Order column.

---

## Dimension Table – DMA

Dim_DMA

Distinct dma_code values from source.

---

# RELATIONSHIPS

Dim_Date[Date]
→ Predictions[week_end_date]

Dim_DMA[dma_code]
→ Predictions[dma_code]

Dim_Channel is disconnected and used for ROI calculations.

---

# POWER QUERY TRANSFORMATIONS

## Query 1 – Predictions

Rename columns to business-friendly names.

Examples:

Total_Meta_Spend → Meta Spend

Total_Google_Search_Spend → Google Search Spend

Total_Youtube_Spend → YouTube Spend

Total_Amazon_Spend → Amazon Spend

Total_Linear_TV_Spend → Linear TV Spend

---

## Query 2 – Channel Spend Table

Duplicate Predictions query.

Keep:

- week_end_date
- dma_code
- Meta Spend
- Google Search Spend
- YouTube Spend
- Amazon Spend
- Linear TV Spend

Unpivot Spend Columns.

Result:

Fact_ChannelSpend

Columns:

Date

DMA

Channel

Spend

---

## Query 3 – Channel ROI Table

Reference query.

Columns:

Channel

ROI Coefficient

Expected rows:

Meta

Google Search

Amazon

YouTube

Linear TV

---

## Query 4 – KPI Metadata Table

Static table.

Columns:

Metric

Definition

Category

Used in Glossary page.

---

# DAX MEASURE FOLDERS

Create folders:

01 Revenue

02 Contribution

03 ROI

04 What If

05 Rankings

06 Narratives

---

# REVENUE MEASURES

## Total Revenue

Total Revenue =
SUM(Predictions[Total_Sales])

---

## Predicted Revenue

Predicted Revenue =
SUM(Predictions[Predicted Value])

---

## Total Media Spend

Total Media Spend =
SUM(Fact_ChannelSpend[Spend])

---

## Prediction Accuracy

Prediction Accuracy % =
1 -
DIVIDE(
ABS([Total Revenue]-[Predicted Revenue]),
[Total Revenue]
)

---

# INCREMENTAL REVENUE MEASURES

Meta Incremental Revenue =
SUMX(
Predictions,
Predictions[Meta Spend] *
Predictions[coef_Total_Meta_Spend]
)

Google Incremental Revenue =
SUMX(
Predictions,
Predictions[Google Search Spend] *
Predictions[coef_Total_Google_Search_Spend]
)

YouTube Incremental Revenue =
SUMX(
Predictions,
Predictions[YouTube Spend] *
Predictions[coef_Total_Youtube_Spend]
)

Amazon Incremental Revenue =
SUMX(
Predictions,
Predictions[Amazon Spend] *
Predictions[coef_Total_Amazon_Spend]
)

TV Incremental Revenue =
SUMX(
Predictions,
Predictions[Linear TV Spend] *
Predictions[coef_Total_Linear_TV_Spend]
)

---

## Total Media Incremental Revenue

Media Incremental Revenue =

[Meta Incremental Revenue]
+
[Google Incremental Revenue]
+
[YouTube Incremental Revenue]
+
[Amazon Incremental Revenue]
+
[TV Incremental Revenue]

---

## Feature Display Revenue

Feature Display Revenue =
SUMX(
Predictions,
Predictions[Avg_Feature_&_Display_ACV]
*
Predictions[coef_Avg_Feature_&_Display_ACV]
)

---

## Baseline Revenue

Baseline Revenue =

[Total Revenue]
-
[Media Incremental Revenue]
-
[Feature Display Revenue]

---

## Baseline Share %

Baseline Share % =
DIVIDE(
[Baseline Revenue],
[Total Revenue]
)

---

# CONTRIBUTION MEASURES

## Media Contribution %

Media Contribution % =
DIVIDE(
[Media Incremental Revenue],
[Total Revenue]
)

---

## Channel Contribution %

Channel Contribution % =
DIVIDE(
[Incremental Revenue],
[Total Revenue]
)

---

# ROI MEASURES

Selected Channel ROI =
MAX(Dim_Channel[ROI_Coefficient])

---

Channel ROI =
DIVIDE(
[Incremental Revenue],
[Channel Spend]
)

---

# RANKING MEASURES

ROI Rank =
RANKX(
ALL(Dim_Channel[Channel]),
[Channel ROI],
,
DESC
)

---

Best ROI Channel =
TOPN(
1,
ALL(Dim_Channel),
[Channel ROI],
DESC
)

---

Worst ROI Channel =
TOPN(
1,
ALL(Dim_Channel),
[Channel ROI],
ASC
)

---

# WHAT IF ANALYSIS

## Create Parameter

Name:

Additional Budget

Type:

Whole Number

Range:

0

Maximum:

1,000,000

Increment:

10,000

Default:

100,000

Show slicer:

Yes

---

## Channel Selection Table

Investment Channel

Meta

Google Search

Amazon

YouTube

Linear TV

---

## Selected ROI Measure

SWITCH based on selected channel.

---

Selected ROI =
SWITCH(
SELECTEDVALUE(InvestmentChannel[Channel]),
"Google Search",2.20726772,
"Meta",1.10886205,
"Amazon",1.31862620,
"YouTube",0.54749233,
"Linear TV",0.41209042
)

---

## Expected Revenue Impact

Expected Revenue Impact =
[Additional Budget Value]
*
[Selected ROI]

---

## Net Gain

Net Gain =
[Expected Revenue Impact]
-
[Additional Budget Value]

---

## Revenue Lift %

Revenue Lift % =
DIVIDE(
[Expected Revenue Impact],
[Total Revenue]
)

---

# PAGE 1
# Executive Story

Page Title

MarketingROI | Sales & Marketing Contribution

Subtitle

How did marketing contribute to business growth?

---

## Section 1

Visual Title

How much revenue did the business generate?

Visual

KPI Card

Measure

Total Revenue

---

Visual Title

How much did we invest in marketing?

Visual

KPI Card

Measure

Total Media Spend

---

Visual Title

How much revenue is attributed to media?

Visual

KPI Card

Measure

Media Incremental Revenue

---

Visual Title

What share comes from baseline demand?

Visual

KPI Card

Measure

Baseline Share %

---

## Section 2

Visual Title

How closely does the model track historical sales?

Visual

Line Chart

Actual Revenue

Predicted Revenue

Axis

YearMonth

---

## Section 3

Visual Title

What drives company revenue?

Visual

Donut

Segments:

Baseline Revenue

Feature Display Revenue

Media Incremental Revenue

---

## Section 4

Visual Title

Which channels contribute most to total sales?

Visual

Horizontal Bar

Metric

Contribution %

Sort descending.

---

## Section 5

Visual Title

What is the business takeaway?

Visual

Smart Narrative

Include:

Total Revenue

Media Contribution

Best Channel

Baseline Share

---

# PAGE 2
# Marketing ROI & Scenario Planning

Page Title

Marketing ROI & What-If Analysis

Subtitle

Where should the next marketing dollar go?

---

## Visual 1

Question

How many dollars did each $1 of spend return?

Visual

Horizontal ROI Ranking

Metric

ROI

Reference line = 1.0

---

## Visual 2

Question

How much did we spend and what revenue was attributed?

Visual

Clustered Column

Spend

Incremental Revenue

By Channel

---

## Visual 3

Question

If we invest another $1,000, how much revenue could each channel generate?

Visual

Horizontal Bar

Metric

ROI × 1000

---

## Visual 4

Question

What happens if we add budget to a channel?

Visual

Scenario Planner

Controls:

Budget Slider

Channel Selector

Result Cards

Expected Revenue Impact

Net Gain

Revenue Lift %

ROI

---

## Visual 5

Question

Where should we invest next?

Visual

Recommendation Matrix

Columns:

Channel

ROI

Recommendation

Business Rules

ROI > 1.5 = Scale

ROI 1.0-1.5 = Increase

ROI 0.75-1.0 = Maintain

ROI < 0.75 = Review

---

# PAGE 3
# Glossary & KPI Definitions

Title

MMM KPI Glossary

Purpose

Explain every KPI, business interpretation, formula and usage.

---

## Visual

Table / Matrix

Columns:

KPI

Business Meaning

DAX Logic

Interpretation

Decision Usage

---

Populate:

| KPI | Description |
|------|------|
| Total Revenue | Revenue generated during period |
| Predicted Revenue | Revenue predicted by model |
| Prediction Accuracy | Model fit measure |
| Media Spend | Total investment |
| Media Incremental Revenue | Revenue attributed to paid media |
| Feature Display Revenue | Revenue from merchandising |
| Baseline Revenue | Organic + structural demand |
| Baseline Share | Baseline contribution percentage |
| ROI | Revenue generated for every $1 spent |
| Contribution % | Share of total company revenue |
| Marginal Revenue | Revenue generated by next $1,000 |
| Revenue Lift % | Expected uplift from additional spend |
| Net Gain | Incremental revenue less spend |

---

## Visual

Calculation Reference Matrix

Example:

ROI

Formula

Incremental Revenue ÷ Spend

---

Baseline Share %

Formula

Baseline Revenue ÷ Total Revenue

---

Contribution %

Formula

Incremental Revenue ÷ Total Revenue

---

## Visual

Model Assumptions

Show as information panel.

Include:

- Synthetic dataset used for proof of concept.
- OLS model is linear.
- No adstock applied.
- No saturation applied.
- ROI equals model coefficient.
- Scenario planner assumes constant marginal return.
- Results are directional and suitable for POC use.

---

# THEME

Colors

Primary Navy

#0D3B66

Secondary Teal

#1B9AAA

Success

#2E8B57

Warning

#E76F51

Background

#F8F9FA

Font

Segoe UI

---

# DELIVERY REQUIREMENTS

The generated Power BI report must:

- Follow storytelling flow.
- Use business questions as chart titles.
- Use executive-friendly visual design.
- Use dynamic DAX measures.
- Support filtering by Date and DMA.
- Include What-If scenario planning.
- Include a complete glossary page.
- Be presentation ready for senior leadership review.