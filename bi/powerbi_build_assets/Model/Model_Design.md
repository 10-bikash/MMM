# Semantic model design

## Tables

| Table | Kind | Grain / purpose |
|---|---|---|
| `Predictions` | Power Query fact | One row per week-end date and DMA. Contains actual and predicted sales, spend, merchandising, and OLS coefficients. |
| `Fact_ChannelSpend` | Power Query fact | One row per date, DMA, and channel. Contains unpivoted spend for channel-level visuals and ROI denominators. |
| `Dim_Date` | DAX calculated dimension | One row per calendar date from the first through last source date. |
| `Dim_DMA` | Power Query dimension | One row per distinct source DMA. |
| `Dim_Channel` | Power Query dimension | Five channels, static ROI coefficients, and visual sort order. Deliberately disconnected. |
| `InvestmentChannel` | DAX calculated selector | Disconnected channel selector for scenario calculations. |
| `AdditionalBudget` | DAX calculated parameter | Disconnected values from 0 to 1,000,000 in 10,000 increments. |
| `Revenue_Bridge` | DAX calculated selector | Disconnected categories for the revenue-composition donut. |
| `KPI_Metadata` | Power Query static metadata | Glossary rows and their business meanings, DAX logic, interpretation, and decision usage. |
| `Model_Assumptions` | DAX calculated metadata | POC assumptions for the glossary page. |
| `Metrics` | DAX calculated home table | Holds all measures; hide its `Placeholder` column. |

## Relationships

Create only these active, one-to-many, single-direction relationships:

| One side | Many side | Cross-filter |
|---|---|---|
| `Dim_Date[Date]` | `Predictions[Date]` | Single |
| `Dim_Date[Date]` | `Fact_ChannelSpend[Date]` | Single |
| `Dim_DMA[DMA]` | `Predictions[DMA]` | Single |
| `Dim_DMA[DMA]` | `Fact_ChannelSpend[DMA]` | Single |

Do not relate `Dim_Channel` to either fact table. `Channel Spend` maps the selected channel to `Fact_ChannelSpend[Channel]` using `TREATAS`; channel-attributed revenue is selected by the `Incremental Revenue` measure. Keep `InvestmentChannel`, `AdditionalBudget`, `Revenue_Bridge`, `KPI_Metadata`, `Model_Assumptions`, and `Metrics` disconnected.

## Sort and model settings

- Mark `Dim_Date` as the date table using `Dim_Date[Date]`.
- Sort `Dim_Date[MonthName]` by `Dim_Date[MonthNumber]`.
- Sort `Dim_Date[YearMonth]` by `Dim_Date[MonthStart]`.
- Sort `Dim_Channel[Channel]` by `Dim_Channel[SortOrder]`.
- Sort `Revenue_Bridge[Component]` by `Revenue_Bridge[SortOrder]`.
- Set `Predictions[Date]` and `Fact_ChannelSpend[Date]` to Date.
- Set revenue, spend, and coefficient fields to Decimal Number; set `Holiday_Flag`, `Month`, and `Dim_Date[Year]` / `MonthNumber` to whole number.
- Hide technical coefficient columns, source `Month`, fact foreign keys, `Dim_Channel[SortOrder]`, `Revenue_Bridge[SortOrder]`, and `Metrics[Placeholder]` from report view. Keep the coefficients in the model because the revenue attribution measures use them.
- Set `Dim_Channel[ROI_Coefficient]` to decimal with two or three displayed decimals. It is the static OLS channel coefficient used by the scenario assumptions.
- Disable Auto date/time for this file; use `Dim_Date` for all date slicing.

## Source coverage check

The supplied workbook contains 312 data rows, 104 distinct weekly dates from 2024-01-07 through 2025-12-28, and three DMAs (`DMA_501_NYC`, `DMA_602_CHI`, and `DMA_803_LA`). Validate these counts after refresh. There should be 5 spend rows per source row in `Fact_ChannelSpend` (1,560 rows).

