# Report page and visual specification

Build exactly these three pages, in this order. Apply the imported MarketingROI theme and a consistent 16:9 canvas with a light `#F8F9FA` background, navy titles, and teal accents. Use the complete question as each visual title.

## Page 1 — Executive Story

**Page title:** MarketingROI | Sales & Marketing Contribution  
**Subtitle:** How did marketing contribute to business growth?

Add Date and DMA slicers near the top. Use `Dim_Date[Date]` as a Between slicer and `Dim_DMA[DMA]` as a dropdown; sync both slicers with Page 2.

1. Four KPI cards across the top:
   - “How much revenue did the business generate?” — `[Total Revenue]`
   - “How much did we invest in marketing?” — `[Total Media Spend]`
   - “How much revenue is attributed to media?” — `[Media Incremental Revenue]`
   - “What share comes from baseline demand?” — `[Baseline Share %]`
2. Line chart titled “How closely does the model track historical sales?”:
   - X-axis: `Dim_Date[YearMonth]`
   - Y-axis: `[Total Revenue]`, `[Predicted Revenue]`
   - Sort `YearMonth` ascending (by `MonthStart`).
3. Donut titled “What drives company revenue?”:
   - Legend: `Revenue_Bridge[Component]`
   - Values: `[Revenue Bridge Value]`
   - Sort components by `SortOrder`.
4. Horizontal bar chart titled “Which channels contribute most to total sales?”:
   - Y-axis: `Dim_Channel[Channel]`
   - X-axis: `[Channel Contribution %]`
   - Sort descending by `[Channel Contribution %]`.
5. Smart Narrative titled “What is the business takeaway?”:
   - Include Total Revenue, Media Contribution %, Best ROI Channel, and Baseline Share %.
   - Use `[Executive Narrative]` in a card/text visual if the Smart Narrative visual does not support the desired measure inserts in the installed Desktop version.

## Page 2 — Marketing ROI & Scenario Planning

**Page title:** Marketing ROI & What-If Analysis  
**Subtitle:** Where should the next marketing dollar go?

Repeat the synced Date and DMA slicers from Page 1.

1. Horizontal ROI ranking titled “How many dollars did each $1 of spend return?”:
   - Category: `Dim_Channel[Channel]`
   - Value: `[Channel ROI]`
   - Sort descending by ROI.
   - Add an Analytics constant line at 1.0, labelled “$1 revenue per $1 spend”.
2. Clustered column chart titled “How much did we spend and what revenue was attributed?”:
   - X-axis: `Dim_Channel[Channel]`
   - Values: `[Channel Spend]`, `[Incremental Revenue]`.
3. Horizontal bar chart titled “If we invest another $1,000, how much revenue could each channel generate?”:
   - Category: `Dim_Channel[Channel]`
   - Value: `[Revenue per $1,000]`
   - Sort descending.
4. Scenario planner titled “What happens if we add budget to a channel?”:
   - Single-select slicer: `InvestmentChannel[Channel]`.
   - Single-select budget slicer: `AdditionalBudget[Additional Budget]`; set its initial selection to 100,000.
   - Result cards: `[Expected Revenue Impact]`, `[Net Gain]`, `[Revenue Lift %]`, and `[Selected ROI]`.
5. Recommendation matrix titled “Where should we invest next?”:
   - Rows: `Dim_Channel[Channel]`
   - Values: `[Channel ROI]`, `[Investment Recommendation]`
   - Business rules: ROI > 1.5 = Scale; 1.0–1.5 = Increase; 0.75–<1.0 = Maintain; <0.75 = Review.

## Page 3 — Glossary & KPI Definitions

**Page title:** MMM KPI Glossary

1. Glossary matrix:
   - Rows: `KPI_Metadata[Metric]`
   - Values: `Business Meaning`, `DAX Logic`, `Interpretation`, `Decision Usage`.
2. Calculation reference matrix (can be a second view of the same glossary table):
   - Show Metric and DAX Logic for ROI, Baseline Share, Contribution %, Marginal Revenue, Revenue Lift %, and Net Gain.
3. Assumptions information panel:
   - Display `Model_Assumptions[Assumption]` and `Model_Assumptions[Statement]`.

The glossary and assumptions tables are static/disconnected and do not change with the Date or DMA slicers.

## Interactions and formatting

- Sync Date and DMA slicers between Pages 1 and 2. Keep the glossary page static.
- Confirm each chart responds to those slicers; channel selection must be driven by its axis category or scenario slicer, not a relationship.
- Use currency with zero decimal places for headline revenue/spend; use one decimal place for percentages; use two decimals for ROI.
- Use data labels where they improve readability, avoid unnecessary gridlines, and retain visible units in axes/titles.
- Keep the requested page names and page order exact.

## PBIP formatting

- Use 20 pt page titles with a 44 px-high textbox and 12 pt subtitles with a 26 px-high textbox.
- Give top-row slicers at least 76 px of height on Page 1 and 80 px on Page 2 so date controls and dropdown values remain visible.
- Use 24 pt card callouts for KPI/scenario values; keep the Page 1 narrative callout at 14 pt.
- Use 11 pt table labels, wrapped cell text, and explicit column widths for the glossary, calculation reference, and assumptions tables.
- Keep all report visuals within the 1280 x 720 canvas with clear vertical spacing between headers, controls, cards, and charts.

