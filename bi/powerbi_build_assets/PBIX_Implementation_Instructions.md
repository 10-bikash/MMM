# PBIX implementation instructions

## Fast path: open the generated PBIP

1. Open `..\powerbi_project\MarketingROI_MMM.pbip` in Power BI Desktop.
2. Refresh the model and approve access to `data/outputs/OLS_5_Predictions.xlsx` if prompted.
3. Verify the table row counts, relationships, report pages, visuals, and measures using the validation steps below.
4. Choose **File > Save As**, select **Power BI Desktop (*.pbix)**, and save as `MarketingROI_Hub.pbix`.

The PBIP includes the semantic model, report pages, visuals, theme, and measures. Desktop initially rejected the top-level `$schema` property in `model.bim`; it was removed. Subsequent open attempts exposed invalid calculated-table column bindings, the reserved table name `Measures`, and a missing required `layoutOptimization` property in `report.json`. These have been corrected; the measure home table is `Metrics`, calculated date columns use inferred calculated-table bindings, and the report sets `layoutOptimization` to `None` because it has no phone layout. The project opened in Desktop with all three pages before the latest formatting edits. After those edits, all 31 visual JSON files parse, remain within the 1280×720 canvas, and have no layout overlaps. Reopen in Desktop to verify the updated rendering. Desktop previously warned that some tables have incomplete or no data; refresh and verify workbook access before saving as PBIX. Use the remaining steps as an alternate manual build path or to diagnose and adjust the project in Desktop.

The latest formatting pass gives titles and slicers more vertical space, uses smaller KPI callouts to prevent clipping, fits the narrative to its card, and wraps glossary/reference table text with explicit column widths. See `Report/Report_Page_Spec.md` for the layout and theme details.

## Manual build path

## 1. Create the PBIX and load the source query

1. Open Power BI Desktop and choose **Blank report**.
2. Select **Home > Transform data > Transform data** to open Power Query Editor.
3. Choose **Home > New Source > Blank Query**. Rename the query to `Predictions`.
4. Open **Home > Advanced Editor**, replace the contents with `PowerQuery/01_Predictions.m`, and select **Done**.
5. If the workbook has moved, update the `SourcePath` value at the top of the query. Confirm the preview has 312 rows, `Date` is Date type, and `DMA` is text.

## 2. Add the remaining Power Query tables

For each query below, create a **Blank Query**, set the exact query name, and paste the associated `.m` file into Advanced Editor:

| Query name | File |
|---|---|
| `Fact_ChannelSpend` | `PowerQuery/02_Fact_ChannelSpend.m` |
| `Dim_Channel` | `PowerQuery/03_Dim_Channel.m` |
| `Dim_DMA` | `PowerQuery/04_Dim_DMA.m` |
| `KPI_Metadata` | `PowerQuery/05_KPI_Metadata.m` |

Confirm `Fact_ChannelSpend` has the four columns `Date`, `DMA`, `Channel`, and `Spend`; channel values must be `Meta`, `Google Search`, `YouTube`, `Amazon`, and `Linear TV`. It should have 1,560 rows. Select **Close & Apply**.

## 3. Create calculated tables

In Power BI Desktop, select **Modeling > New table**. For every expression in `DAX/CalculatedTables.dax`, create a separate calculated table with the exact name shown immediately before its `=` sign. Do not paste the whole file as one expression. Create:

- `Dim_Date`
- `InvestmentChannel`
- `AdditionalBudget`
- `Revenue_Bridge`
- `Model_Assumptions`
- `Metrics`

`AdditionalBudget` provides 0 through 1,000,000 in 10,000 increments. It is the disconnected equivalent of the guide's What-If parameter. The default used by the measure is 100,000; later set the report slicer's initial selection to 100,000.

## 4. Configure the semantic model

1. Create the four active one-to-many, single-direction relationships listed in `Model/Model_Design.md`.
2. Do not create relationships from `Dim_Channel` to either fact table; the ROI measures use `TREATAS`.
3. Mark `Dim_Date` as the date table using `Dim_Date[Date]`.
4. Apply the sort-by-column settings and hide technical columns as specified in `Model/Model_Design.md`.
5. In **File > Options and settings > Options > Current File > Data Load**, disable Auto date/time.
6. Confirm the model has no ambiguous or many-to-many relationships. Keep all selector/metadata tables disconnected.

## 5. Add the DAX measures

The measure definitions are grouped under `TabularEditor/` by the six display folders. Create each measure in the `Metrics` home table using the expression following its `=` sign. The DAX files are grouped snippets; add each named expression as an individual measure.

If using Tabular Editor:

1. Open the model from **External Tools > Tabular Editor**.
2. Add each measure to the `Metrics` table and set its **Display Folder** to the corresponding folder name (`01 Revenue`, `02 Contribution`, `03 ROI`, `04 What If`, `05 Rankings`, or `06 Narratives`).
3. Save changes and return to Power BI Desktop.

Use the formats stated in each DAX file's header. At minimum: currency for revenue/spend/impact/net gain; percentage for accuracy, contribution, baseline share, and lift; two decimal places for ROI.

## 6. Apply the report theme

In Power BI Desktop, choose **View > Themes > Browse for themes**, then select `theme.json`. Confirm the report uses Segoe UI and the navy, teal, green, warning, and light background colors specified by the guide.

## 7. Build the report pages and visuals

Create exactly three pages, in this order:

1. `Executive Story`
2. `Marketing ROI & Scenario Planning`
3. `Glossary & KPI Definitions`

Use `Report/Report_Page_Spec.md` for exact titles, visual types, fields, measures, slicers, and sorting. Set the title and subtitle text as specified in the original guide. Sync the Date and DMA slicers between the first two pages. Set the What-If budget slicer to single-select with 100,000 selected initially, and the channel selector to single-select.

For the ROI ranking visual, use the Analytics pane to add a constant line at 1.0. For the recommendation matrix, use `[Investment Recommendation]`; its thresholds are Scale above 1.5, Increase from 1.0 through 1.5, Maintain from 0.75 to below 1.0, and Review below 0.75.

## 8. Validate and save

1. Refresh the model and confirm the source has 312 rows, 104 distinct dates from 2024-01-07 to 2025-12-28, and three DMAs.
2. Confirm `Fact_ChannelSpend` has 1,560 rows and all five channel names.
3. Select a Date range and each DMA in turn; verify Pages 1 and 2 update consistently.
4. Compare the channel ROI values with `Dim_Channel[ROI_Coefficient]`. They should agree for this source because the channel coefficients are constant and the incremental revenue measures multiply spend by those coefficients.
5. Test the scenario with budget 100,000 and each channel. `Expected Revenue Impact` should equal budget times the selected ROI; `Net Gain` should equal impact less budget.
6. Verify all three pages, the glossary definitions, and the assumptions panel before saving.
7. Save the finished file as `MarketingROI_Hub.pbix` in the desired project folder.

The source build assets do not themselves create or save a PBIX. The generated PBIP is a Power BI Project that can be opened and saved as PBIX in Power BI Desktop after refresh and validation.

