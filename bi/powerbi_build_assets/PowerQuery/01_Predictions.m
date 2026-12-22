let
    SourcePath = "C:\path\to\MMM\data\outputs\OLS_5_Predictions.xlsx",
    Workbook = Excel.Workbook(File.Contents(SourcePath), null, true),
    PredictionsSheet = Workbook{[Item = "Predictions", Kind = "Sheet"]}[Data],
    PromotedHeaders = Table.PromoteHeaders(PredictionsSheet, [PromoteAllScalars = true]),
    RenamedColumns = Table.RenameColumns(
        PromotedHeaders,
        {
            {"week_end_date", "Date"},
            {"dma_code", "DMA"},
            {"Avg_Feature_&_Display_ACV", "Feature & Display ACV"},
            {"Total_Meta_Spend", "Meta Spend"},
            {"Total_Google_Search_Spend", "Google Search Spend"},
            {"Total_Youtube_Spend", "YouTube Spend"},
            {"Total_Amazon_Spend", "Amazon Spend"},
            {"Total_Linear_TV_Spend", "Linear TV Spend"}
        },
        MissingField.Error
    ),
    ConvertedDate = Table.TransformColumns(
        RenamedColumns,
        {{"Date", each Date.From(_), type date}}
    ),
    TypedColumns = Table.TransformColumnTypes(
        ConvertedDate,
        {
            {"DMA", type text},
            {"Total_Sales", type number},
            {"Total_Unit_Sales", type number},
            {"Avg_Promotional_Price", type number},
            {"Avg_Weighted_Distribution", type number},
            {"Feature & Display ACV", type number},
            {"Meta Spend", type number},
            {"Google Search Spend", type number},
            {"YouTube Spend", type number},
            {"Amazon Spend", type number},
            {"Linear TV Spend", type number},
            {"Avg_Temperature", type number},
            {"Holiday_Flag", Int64.Type},
            {"Month", Int64.Type},
            {"coef_const", type number},
            {"coef_Avg_Feature_&_Display_ACV", type number},
            {"coef_Total_Meta_Spend", type number},
            {"coef_Total_Google_Search_Spend", type number},
            {"coef_Total_Youtube_Spend", type number},
            {"coef_Total_Amazon_Spend", type number},
            {"coef_Total_Linear_TV_Spend", type number},
            {"coef_DMA_501_NYC", type number},
            {"coef_DMA_803_LA", type number},
            {"coef_Month_2", type number},
            {"coef_Month_3", type number},
            {"coef_Month_4", type number},
            {"coef_Month_5", type number},
            {"coef_Month_7", type number},
            {"coef_Month_8", type number},
            {"coef_Month_9", type number},
            {"coef_Month_10", type number},
            {"coef_Month_11", type number},
            {"coef_Month_12", type number},
            {"Predicted Value", type number}
        },
        "en-US"
    )
in
    TypedColumns
