let
    Source = #table(
        type table [
            Metric = text,
            #"Business Meaning" = text,
            #"DAX Logic" = text,
            Interpretation = text,
            #"Decision Usage" = text,
            Category = text
        ],
        {
            {
                "Total Revenue",
                "Revenue generated during the selected period.",
                "[Total Revenue] = SUM(Predictions[Total_Sales])",
                "Observed sales across the selected dates and DMAs.",
                "Use as the business outcome and context for all contribution and lift metrics.",
                "Revenue"
            },
            {
                "Predicted Revenue",
                "Revenue predicted by the OLS model.",
                "[Predicted Revenue] = SUM(Predictions[Predicted Value])",
                "Model estimate of revenue for the selected period.",
                "Compare with Total Revenue to monitor model fit.",
                "Model"
            },
            {
                "Prediction Accuracy",
                "One minus absolute revenue error divided by actual revenue.",
                "1 - DIVIDE(ABS([Total Revenue]-[Predicted Revenue]),[Total Revenue])",
                "Higher is closer; may be below zero when the model error exceeds actual revenue.",
                "Use as a directional model-fit check, not as a causal-validation statistic.",
                "Model"
            },
            {
                "Media Spend",
                "Total investment across the five paid media channels.",
                "[Total Media Spend] = SUM(Fact_ChannelSpend[Spend])",
                "Total selected-period media outlay.",
                "Use to understand investment scale and spend mix.",
                "Spend"
            },
            {
                "Media Incremental Revenue",
                "Revenue attributed to paid media by spend times its OLS coefficient.",
                "[Media Incremental Revenue] = SUM of five channel incremental revenue measures",
                "Directional model-attributed revenue from paid media.",
                "Use to compare modeled paid-media impact with revenue and spend.",
                "Contribution"
            },
            {
                "Feature Display Revenue",
                "Revenue attributed to merchandising using ACV times its OLS coefficient.",
                "[Feature Display Revenue] = SUMX(Predictions,[Feature & Display ACV]*[coef_Avg_Feature_&_Display_ACV])",
                "Directional model-attributed merchandising contribution.",
                "Use to distinguish merchandising contribution from media and baseline.",
                "Contribution"
            },
            {
                "Baseline Revenue",
                "Actual revenue after subtracting media and feature/display attributed revenue.",
                "[Baseline Revenue] = [Total Revenue]-[Media Incremental Revenue]-[Feature Display Revenue]",
                "Residual organic and structural demand under this POC definition.",
                "Use to contextualize attributed contribution; it is not a separately validated causal estimate.",
                "Contribution"
            },
            {
                "Baseline Share",
                "Baseline revenue as a percentage of total revenue.",
                "[Baseline Share %] = DIVIDE([Baseline Revenue],[Total Revenue])",
                "Share of observed revenue assigned to baseline.",
                "Use to understand the relative size of non-media contribution.",
                "Contribution"
            },
            {
                "ROI",
                "Incremental revenue divided by channel spend.",
                "[Channel ROI] = DIVIDE([Incremental Revenue],[Channel Spend])",
                "Modeled incremental revenue for each dollar spent.",
                "Compare channels directionally; use the stated model assumptions.",
                "ROI"
            },
            {
                "Contribution %",
                "Incremental revenue as a percentage of total revenue.",
                "[Channel Contribution %] = DIVIDE([Incremental Revenue],[Total Revenue])",
                "Share of company revenue attributed to the selected channel.",
                "Use to compare channel scale of contribution.",
                "Contribution"
            },
            {
                "Marginal Revenue",
                "Expected incremental revenue for an additional $1,000 investment.",
                "[Revenue per $1,000] = [Channel ROI]*1000",
                "Directional revenue estimate at the constant modeled return.",
                "Use to compare equal-sized hypothetical investments across channels.",
                "Scenario"
            },
            {
                "Revenue Lift %",
                "Expected revenue impact from additional budget divided by current revenue.",
                "[Revenue Lift %] = DIVIDE([Expected Revenue Impact],[Total Revenue])",
                "Scenario impact as a proportion of selected-period revenue.",
                "Use to size a scenario relative to current revenue.",
                "Scenario"
            },
            {
                "Net Gain",
                "Expected revenue impact less the additional budget.",
                "[Net Gain] = [Expected Revenue Impact]-[Additional Budget Value]",
                "Modeled incremental revenue after subtracting the investment amount.",
                "Use as a directional gross-return-minus-spend scenario metric.",
                "Scenario"
            }
        }
    )
in
    Source
