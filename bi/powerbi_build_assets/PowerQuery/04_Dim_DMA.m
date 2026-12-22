let
    Source = Predictions,
    SelectedColumns = Table.SelectColumns(Source, {"DMA"}),
    DistinctDMA = Table.Distinct(SelectedColumns),
    SortedDMA = Table.Sort(DistinctDMA, {{"DMA", Order.Ascending}})
in
    SortedDMA
