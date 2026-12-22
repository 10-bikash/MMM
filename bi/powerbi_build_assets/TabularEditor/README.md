# Tabular Editor measure library

The measure definitions are grouped in folders matching the requested Power BI display folders:

- `01 Revenue`
- `02 Contribution`
- `03 ROI`
- `04 What If`
- `05 Rankings`
- `06 Narratives`

In the model, create a `Metrics` table (the calculated table expression is in `../DAX/CalculatedTables.dax`), then create each named measure from the corresponding `.dax` file. Set each measure's Display Folder to the folder name shown above. The `.dax` files are source snippets, not a Tabular Editor project or deployable `.bim` file. The build instructions describe loading the model and creating the measures in Tabular Editor.

