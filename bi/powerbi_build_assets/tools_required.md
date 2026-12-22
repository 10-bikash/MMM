# Tools Required and How the Agent Worked

This note explains the tools and sequence used to develop the Marketing ROI Power BI project. It also distinguishes work done on project files from work performed inside Power BI Desktop.

## Important: What “Connected to Power BI Desktop” Meant

The agent did not establish a live connection to the Power BI Service, a tenant, XMLA endpoint, database, or Power BI REST API. The main work was done by reading and editing local project files.

Power BI Desktop was approached through its user interface using the approved Computer Use capability. This is like operating the visible application with UI controls; it is not the same as connecting to the model through an API.

The first attempt to build directly in Desktop could not proceed because the application window was not targetable. The report was therefore prepared as a PBIP project using local files. After compatibility fixes, Power BI Desktop displayed the project’s three pages. However, the latest formatting edits were not freshly reloaded and visually checked in Desktop. Desktop had also warned about incomplete or empty tables; a successful data refresh was not confirmed.

As a result, this work delivered a PBIP project and its build assets, not a verified final PBIX. The PBIP still needs to be reopened, refreshed, checked, and saved as PBIX in Power BI Desktop.

## Tools and Resources

### Needed for an agent-assisted Power BI build

- **Source access:** the Excel workbook, database, or other approved data source, plus permission to read it.
- **Workspace file access:** the ability to inspect the source guide and project files, and create or update Power Query, DAX, model, report, and documentation files.
- **Power BI Desktop:** required to check actual report rendering, refresh data, and save a PBIX.
- **Computer Use/UI access (when available):** allows the agent to inspect and operate the Desktop window after the user enables it. It is not required to generate many PBIP files, but it is important for verifying the project in Desktop.
- **Optional Tabular Editor:** helpful for organizing measures and display folders. The manual Desktop workflow can be used without it.
- **Validation information:** expected row counts, date ranges, known totals, relationship rules, and example calculations.

For this report, the primary inputs were `data/outputs/OLS_5_Predictions.xlsx`, the MarketingROI build guide, the requested page/KPI specifications, the existing build assets, and the user's screenshots and error reports.

### Tool categories used during development

| Tool category | What it was used for |
|---|---|
| Workspace search (`glob`, `rg`) | Find the build guide, queries, DAX files, model files, visuals, themes, and documentation. |
| Workspace file reading (`view`) | Inspect source specifications and existing Power Query, DAX, model, report, and README content before editing. |
| File editing (`apply_patch`) | Make targeted updates to project JSON and Markdown files. |
| Local command/validation tools (PowerShell) | Run local checks such as JSON parsing and visual-layout bounds/overlap checks. |
| Computer Use for Power BI Desktop | Inspect Desktop UI state and attempt to open or reload the PBIP project through the application UI. |

Representative call names in this work include `functions.glob`, `functions.view`, and `functions.rg` for locating and reading files; `functions.apply_patch` for edits; `functions.powershell` for local checks; and the Computer Use `exec_js` entry point for Desktop UI inspection and interaction. These are not a complete raw event log. The Desktop UI interface exposes app/window and accessibility state rather than a Power BI development API.

## How the Agent Understood the Request

The agent followed a requirements-to-artifacts process:

1. **Read the build guide.** Extract the business goal, intended audience, required pages, measures, assumptions, theme, and delivery format.
2. **Inspect the source workbook and existing assets.** Check sheet and column names, data types, source paths, existing queries, DAX, and model design.
3. **Translate business requirements into a model.** Identify fact tables, dimensions, relationships, disconnected selectors, and the measures needed by the visuals.
4. **Create report specifications and assets.** Produce the Power Query, DAX, model design, theme, Tabular Editor folder structure, page/visual specifications, and PBIX instructions.
5. **Assemble the PBIP project.** Create the semantic model and report definitions in the project folder so Power BI Desktop can open them.
6. **Respond to Desktop errors.** Use the error messages to correct reported project compatibility issues, including model metadata and report settings.
7. **Adjust formatting from user feedback.** Review the supplied screenshots and update the PBIR visual layout and theme to address clipping, spacing, callout sizes, and table readability.
8. **Run static checks and report limits.** Parse report JSON and check that visual positions fit the canvas and do not overlap. Keep these file checks separate from Desktop refresh and rendering checks.

## Sequence of Implementation

1. **Source and requirements:** read the agent guide and inspect `data/outputs/OLS_5_Predictions.xlsx`.
2. **Power Query:** read the `Predictions` sheet, promote headers, rename columns, apply types, and unpivot channel spend into a channel-level fact table. Add supporting channel, DMA, and glossary tables.
3. **Data model:** define fact and dimension tables, date and DMA relationships, sort settings, and disconnected scenario/glossary tables.
4. **DAX:** create calculated tables and measures for revenue, contribution, ROI, what-if scenarios, rankings, and narratives. Group measures into the requested display folders.
5. **Report design:** specify the three pages, slicers, KPI cards, charts, recommendation matrix, glossary, and interactions.
6. **Theme and PBIP:** create the theme and assemble the semantic model and report definitions in the PBIP project.
7. **Compatibility and layout:** correct issues reported while opening the project, then apply formatting changes requested from the screenshots.
8. **Validation:** perform static checks on the project files. A separate Desktop refresh and visual inspection is still required for final sign-off.

## Checks Completed and Still Needed

### Completed static checks

- The latest formatting pass had 37 report-definition JSON files parse successfully.
- The report has three pages and 31 visuals.
- The 31 visuals fit within the 1280 x 720 canvas and have no detected overlaps.

These checks inspect files and layout coordinates; they do not prove that the workbook refresh succeeds or that Power BI Desktop renders every visual as intended.

### Still needed in Power BI Desktop

1. Open `bi\powerbi_project\MarketingROI_MMM.pbip`.
2. Refresh the model and resolve any workbook path, permission, or incomplete-data warning.
3. Verify expected data counts: 312 `Predictions` rows, 104 weekly dates, three DMAs, and 1,560 `Fact_ChannelSpend` rows.
4. Confirm relationships, slicers, key DAX results, and scenario behavior.
5. Inspect all three pages after the latest formatting edits have loaded.
6. Save as `.pbix` only after refresh and visual checks pass.

## What Was Not Used

- No Power BI Service or tenant API connection was used.
- No automated database or XMLA connection to a live semantic model was used.
- No successful data refresh was confirmed as part of the latest formatting pass.
- No final PBIX was saved or verified.

These limits matter: a generated PBIP and passing static checks are useful project deliverables, but they are not substitutes for refreshing and reviewing the report in Power BI Desktop.
