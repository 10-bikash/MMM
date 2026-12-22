# MarketingROI MMM Power BI Project

Open `MarketingROI_MMM.pbip` in Power BI Desktop. The project includes the semantic model (TMSL `model.bim`), PBIR report pages, visuals, measures, relationships, and the MarketingROI theme.

## Before refreshing

The Power Query source uses `C:\path\to\MMM\data\outputs\OLS_5_Predictions.xlsx`. If moved, update `SourcePath` in `MarketingROI_MMM.SemanticModel\model.bim` or edit the Predictions query in Desktop.

Refresh on first open and approve local workbook access if prompted. Verify 312 Predictions rows, 1,560 Fact_ChannelSpend rows, 104 dates, and three DMAs.

Pages: Executive Story; Marketing ROI & Scenario Planning; Glossary & KPI Definitions. Date and DMA slicers are synced across Pages 1 and 2. The budget slicer is single-select with $100,000 initially selected. The ROI ranking includes the 1.0 reference line.

## Create PBIX

1. Open `MarketingROI_MMM.pbip` in Power BI Desktop.
2. Refresh and resolve any local file access prompt.
3. Confirm pages, relationships, visuals, and measures.
4. Choose File > Save As, select Power BI Desktop (*.pbix), and save as `MarketingROI_Hub.pbix`.

Generated from the provided build assets. Desktop initially rejected the top-level `$schema` property, then exposed model issues: calculated `Dim_Date` columns needed inferred calculated-table bindings, `Measures` is a reserved table name, and the report definition needed `layoutOptimization`. These have been corrected; the measure home table is now `Metrics`, and PBIR references are consistent. The project now opens in Desktop and all three pages display. The 31 visual containers fit within the 1280×720 canvas with no overlaps or out-of-bounds placements. Desktop still warns that some tables have incomplete or no data; refresh and verify workbook access before saving as PBIX.
