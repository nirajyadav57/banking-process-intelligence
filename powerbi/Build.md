# Build the report in Power BI Desktop

1. Import powerbi/Requests.csv as a table named Requests. Set period and request_id to Text. Use Whole Number for delayed and repeat_review. Use Decimal Number for minutes.
2. Create each measure in Measures.txt separately, in order. Format Late Rate and Repeat Rate as percentages with two decimal places. The measures already return proportions.
3. Add four cards for Requests Count, Mean Minutes, Late Rate and Repeat Rate.
4. Add clustered columns using period as the axis, channel as the legend and Late Rate as the value. Duplicate the chart and swap in Repeat Rate.
5. Add a matrix by period and channel with Mean First Wait, Mean Gap and Mean Minutes. Add slicers for complexity and channel. Title the page Synthetic service operations.
6. With no filters expect 1,200 requests and 29.83% late. Filter to 2026-02 and Online to verify 310 requests and 51.29% late. Clear filters before saving.
7. Save locally as Banking_Operations.pbix. Do not sum percentages or combine event rows with request-level totals.
