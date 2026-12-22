# MarketingROI Power BI build assets

This package implements the supplied `docs/powerbi_dashboard_guide.md` against `data/outputs/OLS_5_Predictions.xlsx`.

## Files

- `PowerQuery/` — M queries for `Predictions`, `Fact_ChannelSpend`, `Dim_Channel`, `Dim_DMA`, and static `KPI_Metadata`.
- `DAX/CalculatedTables.dax` — calculated date dimension, disconnected selectors, assumptions metadata, and the measure home table.
- `TabularEditor/` — measures grouped into the six requested display folders.
- `Model/Model_Design.md` — table roles, relationships, sorting, and model settings.
- `Report/Report_Page_Spec.md` — three-page visual and interaction build specification.
- `theme.json` — Power BI report theme.
- `..\powerbi_project\MarketingROI_MMM.pbip` — generated Power BI Project with its semantic model and three PBIR report pages.
- `PBIX_Implementation_Instructions.md` — ordered instructions for producing and validating the PBIX in Power BI Desktop.
- `AgenticPBI.md` — plain-language development walkthrough, information checklist, and reusable prompts for agent-assisted Power BI builds.
- `tools_required.md` — tools, resources, Desktop interaction limits, and the implementation/validation sequence used for this report.

The workbook source path is set to the provided file location in `PowerQuery/01_Predictions.m` and in the PBIP semantic model. Change `SourcePath` if the workbook is moved. Power BI Desktop initially rejected a top-level `$schema` property in `model.bim`; that property has been removed. The report's latest formatting pass increases header and slicer space, improves KPI/narrative sizing, and wraps glossary-table content; its 31 visual JSON files parse and fit the 1280×720 canvas without overlaps. Reopen the project in Desktop to verify the updated rendering and refresh to continue source validation before saving as PBIX.

