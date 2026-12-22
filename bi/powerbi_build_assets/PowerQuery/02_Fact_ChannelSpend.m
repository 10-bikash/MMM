let
    Source = Predictions,
    SelectedColumns = Table.SelectColumns(
        Source,
        {
            "Date",
            "DMA",
            "Meta Spend",
            "Google Search Spend",
            "YouTube Spend",
            "Amazon Spend",
            "Linear TV Spend"
        }
    ),
    ChannelNames = Table.RenameColumns(
        SelectedColumns,
        {
            {"Meta Spend", "Meta"},
            {"Google Search Spend", "Google Search"},
            {"YouTube Spend", "YouTube"},
            {"Amazon Spend", "Amazon"},
            {"Linear TV Spend", "Linear TV"}
        }
    ),
    UnpivotedSpend = Table.UnpivotOtherColumns(
        ChannelNames,
        {"Date", "DMA"},
        "Channel",
        "Spend"
    ),
    TypedColumns = Table.TransformColumnTypes(
        UnpivotedSpend,
        {
            {"Date", type date},
            {"DMA", type text},
            {"Channel", type text},
            {"Spend", type number}
        },
        "en-US"
    ),
    ReorderedColumns = Table.ReorderColumns(
        TypedColumns,
        {"Date", "DMA", "Channel", "Spend"}
    )
in
    ReorderedColumns
