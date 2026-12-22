let
    Source = #table(
        type table [
            Channel = text,
            ROI_Coefficient = number,
            SortOrder = Int64.Type
        ],
        {
            {"Meta", 1.10886205, 1},
            {"Google Search", 2.20726772, 2},
            {"Amazon", 1.31862620, 3},
            {"YouTube", 0.54749233, 4},
            {"Linear TV", 0.41209042, 5}
        }
    )
in
    Source
