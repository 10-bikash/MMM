# How This Power BI Report Was Built

This guide explains, in simple steps, how the Marketing ROI Power BI report was put together and what information an AI agent needs to build a similar report.

## What Was Built

The project uses `data/outputs/OLS_5_Predictions.xlsx` and contains:

- Power Query steps to clean and reshape the workbook data.
- A semantic data model with fact tables, lookup tables, relationships, and measures.
- DAX calculations for revenue, contribution, ROI, rankings, and budget scenarios.
- Three report pages: Executive Story, Marketing ROI & Scenario Planning, and Glossary & KPI Definitions.
- A report theme and a Power BI Project (`.pbip`) that can be opened in Power BI Desktop.

The build assets are in this folder. The PBIP project is in the sibling `powerbi_project` folder.

## Step-by-Step: How the Report Was Developed

### 1. Understand the business request

First, identify who will use the report and the decisions it should support. This report is for marketing, finance, sales, and analytics leaders. It answers questions such as:

- How much did the business sell?
- How much revenue is attributed to marketing?
- Which channels have the strongest return?
- What might happen if more budget is invested?
- How are the measures defined?

The agent guide is the source of the requested pages, KPIs, assumptions, and design requirements.

### 2. Inspect the workbook

Check the Excel workbook before writing transformations:

- Confirm the workbook and worksheet names.
- Review the column names and data types.
- Identify the row grain (here, one row per week-end date and DMA).
- Check date coverage, distinct geographies, missing values, and numeric columns.

For this project, the `Predictions` sheet is the source. The expected source has 312 rows, 104 weekly dates, and three DMAs. These counts are checks to perform after refresh, not a substitute for refreshing the actual workbook.

### 3. Create Power Query transformations

Power Query is the data-preparation step. The queries in `PowerQuery`:

1. Read the `Predictions` sheet.
2. Promote the first row to column headers.
3. Rename source columns to readable business names.
4. Set dates, text, whole numbers, and decimal numbers to appropriate data types.
5. Reshape channel spending into a separate table with one row per date, DMA, and channel.
6. Create supporting channel, DMA, and KPI glossary tables.

The reshaped spend table is useful because visuals can compare channels consistently. Five channel rows are expected for each source row, resulting in 1,560 spend rows.

If the workbook is moved, update the source path in the `Predictions` Power Query query and in the PBIP model as needed.

### 4. Design the data model

Decide what each table represents and how tables should filter each other:

- `Predictions` holds actual and predicted sales, spend, and model coefficients.
- `Fact_ChannelSpend` holds channel spending in a long, chart-friendly format.
- `Dim_Date` and `Dim_DMA` provide date and geography filters.
- `Dim_Channel` provides channel names and ROI coefficients.
- Selector and glossary tables provide scenario controls, revenue-bridge categories, definitions, and assumptions.
- `Metrics` is the home for the DAX measures.

Date and DMA dimensions filter both fact tables. The channel dimension is intentionally disconnected; the channel measures apply the selected channel in their calculations instead. Keeping scenario selectors disconnected lets users choose assumptions without changing the underlying facts.

### 5. Write and organize DAX measures

Create each measure separately and group it into a display folder:

1. Revenue
2. Contribution
3. ROI
4. What If
5. Rankings
6. Narratives

Examples include Total Revenue, Media Incremental Revenue, Baseline Share %, Channel ROI, Expected Revenue Impact, and Investment Recommendation. Apply the requested formats, such as currency for money, percentages for shares, and two decimal places for ROI.

Before relying on a measure, compare it with a small hand calculation or a known source total. Also confirm that filters change it as expected.

### 6. Plan the report pages

Write down the purpose of each page before arranging visuals:

1. **Executive Story:** headline KPIs, actual-versus-predicted sales, revenue composition, channel contribution, and a concise takeaway.
2. **Marketing ROI & Scenario Planning:** channel ROI, spend versus attributed revenue, scenario controls, scenario results, and investment recommendations.
3. **Glossary & KPI Definitions:** business definitions, calculation references, and model assumptions.

Use business questions as visual titles. Keep important filters consistent between the first two pages, and keep the glossary page static.

### 7. Apply a consistent theme and layout

Set the colors, font, page size, title style, card sizes, table wrapping, and spacing. In this project, the report uses a 16:9, 1280 x 720 layout with Segoe UI, a light background, navy headings, and teal accents.

The later formatting pass added space for headings and slicers, adjusted card and narrative text sizes, and made glossary tables easier to read with wrapped text and set column widths.

### 8. Generate the PBIP project

The report was assembled as a Power BI Project, which stores the report definition and semantic model as project files. PBIP is useful for review and file-based editing. It is not itself a finished `.pbix` file.

Power BI Desktop reported compatibility issues during earlier opening attempts. The project was adjusted to address the reported model and report-definition issues, including calculated-table metadata, a reserved table name, and a required report layout setting.

### 9. Validate the project

Use two kinds of checks:

- **File checks:** confirm report JSON files parse, the expected pages and visuals exist, and visual positions fit the canvas without overlap.
- **Power BI checks:** open the PBIP in Desktop, refresh the source, verify table counts and relationships, test slicers and calculations, and inspect how the pages actually render.

The latest formatting files passed static checks: 37 report-definition JSON files parsed, and 31 visuals were within the canvas with no overlaps. Static checks do not prove that the workbook refreshes or that the visuals render correctly in Desktop.

### 10. Refresh and save as PBIX

Open `bi\powerbi_project\MarketingROI_MMM.pbip` in Power BI Desktop. Refresh the data, resolve any source access or incomplete-data warnings, inspect all three pages, and test the key calculations. Only after those checks pass should you use **File > Save As** to save a `.pbix`.

**Current verification note:** The most recent formatting edits were not reloaded and visually checked in a fresh Desktop session. Desktop had previously warned that some tables had incomplete or no data. Reopen, refresh, and verify those items before treating the report as fully validated or saving a final PBIX.

## Information an Agent Needs

Provide as many of these items as possible before asking an agent to build a report:

### Data

- The source workbook or files, and permission to read them.
- The exact file, worksheet, table, or database object to use.
- A data dictionary: what columns mean, their types, and units (currency, timezone, percentages, etc.).
- The grain of each table, such as one row per week and region.
- Expected row counts, date range, categories, and known data-quality issues.
- How the source will be refreshed, and whether credentials or a gateway are needed.

### Business requirements

- The report audience and the decisions they need to make.
- The questions each report page should answer.
- Definitions and exact formulas for KPIs, ROI, attribution, and scenarios.
- Business assumptions, thresholds, rounding rules, and edge cases.
- Which filters should affect which pages and visuals.

### Design and delivery

- Required page names, order, and visual types.
- Brand colors, fonts, logo, accessibility requirements, and preferred layout.
- Whether the deliverable should be PBIP, PBIX, or both.
- Power BI Desktop version and whether Tabular Editor is available. Tabular Editor can help organize measures, but the report can also be built without it.
- How the finished report will be reviewed and what values or behaviors count as correct.

Do not provide passwords or secrets in a prompt. Use approved local or organizational access for protected data. For sensitive datasets, confirm that the agent is permitted to work with the data in the current environment.

## Reusable Prompt Template

Copy this prompt and replace the bracketed parts:

```text
Act as a Power BI report-building assistant. Build a report from [source file or data source].

Business goal:
[What decisions should the report support?]

Audience:
[Who will use the report?]

Source details:
- File/table/sheet: [exact name]
- Row grain: [what one row represents]
- Key columns and definitions: [list or attach data dictionary]
- Expected row counts/date range/categories: [known checks]
- Refresh/access requirements: [path, credentials process, gateway, etc.]

Required report:
- Pages and order: [list]
- Questions each page must answer: [list]
- Required visuals and fields: [list]
- Filters and page interactions: [list]
- KPIs and exact formulas: [provide definitions; do not invent them]
- Business assumptions and thresholds: [list]

Design:
- Brand colors/fonts: [details]
- Canvas/layout: [details]
- Accessibility or formatting requirements: [details]

Deliverables:
[PBIP, PBIX, Power Query, DAX, model documentation, theme, implementation guide]

Work in these stages:
1. Inspect the source and report any missing or ambiguous requirements before making major assumptions.
2. Propose the data transformations and model, then build them using the supplied definitions.
3. Create and format the measures, pages, visuals, and interactions.
4. Validate data counts, relationships, calculations, filters, and visual layout. Use Power BI Desktop to verify refresh and rendering when available.
5. Clearly separate checks that passed from checks that could not be performed. Do not claim a PBIX is complete unless it has been refreshed and verified in Desktop.

Keep the solution focused on the requirements. Do not fabricate data, business rules, or successful validation results. If an important requirement is unclear, ask me before choosing between materially different options.
```

## Example Prompt for This Report

```text
Use data/outputs/OLS_5_Predictions.xlsx, sheet Predictions, and the MarketingROI Power BI build guide in this project folder to create an executive-ready MMM report.

Create exactly three pages:
1. Executive Story
2. Marketing ROI & Scenario Planning
3. Glossary & KPI Definitions

Use the supplied KPI definitions, channel coefficients, scenario assumptions, page specifications, and theme. Support Date and DMA filtering on the first two pages. Include channel ROI ranking, a budget scenario selector, recommendations, and a glossary of calculations and assumptions.

Deliver a PBIP project plus Power Query, DAX, model, theme, and step-by-step PBIX instructions. Validate the source row counts, relationships, measure behavior, page definitions, and visual layout. Open and refresh the project in Power BI Desktop if available. Clearly identify anything not verified; do not claim a finished PBIX unless it has been refreshed and checked in Desktop.
```

## Companion Build Files

- `README.md` — inventory of the build assets.
- `tools_required.md` — tools used, Desktop interaction details, and validation status.
- `PBIX_Implementation_Instructions.md` — Desktop steps for opening, refreshing, validating, and saving as PBIX.
- `Model\Model_Design.md` — table roles, relationships, sorting, and model settings.
- `Report\Report_Page_Spec.md` — page and visual specifications.
- `PowerQuery\` — source queries and transformations.
- `DAX\CalculatedTables.dax` and `TabularEditor\` — calculated tables and measures.
- `theme.json` — report colors and typography.
