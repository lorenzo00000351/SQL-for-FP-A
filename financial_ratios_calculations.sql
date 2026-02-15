SELECT
    country,
    year,
    SUM(Gross_profit) * 100.0 / SUM(sales) AS gp_margin,
    SUM(Operating_profit) * 100.0 / SUM(sales) AS op_margin,
    SUM(EBITDA) * 100.0 / SUM(sales) AS ebitda_margin,
    SUM(EBIT) * 100.0 / SUM(sales) AS ebit_margin,
    SUM(net_profit) * 100.0 / SUM(sales) AS np_margin,
    SUM(sales) * 100.0 / SUM(assets) AS asset_turnover,
    SUM(EBIT) * 100.0 / SUM(equity + non_current_liabilities) AS ROCE,
    SUM(net_profit) * 100.0 / SUM(equity) AS ROE,
    SUM(liabilities) * 100.0 / SUM(equity) AS gearing,
    SUM(current_assets) * 100.0 / SUM(current_liabilities) AS current_ratio,
    (SUM(current_assets) - SUM(inventory)) * 100.0 / SUM(current_liabilities) AS quick_ratio,
    SUM(EBIT) * -100.0 / SUM(cost_of_interest) AS interest_coverage,
    SUM(inventory) * 365.0 * -100.0 / SUM(cost_of_sales) AS inventory_turnover_period,
    SUM(ar) * 365.0 * 100.0 / SUM(sales) AS ar_turnover_period,
    SUM(ap) * 365.0 * -100.0 / SUM(cost_of_sales) AS ap_turnover_period
FROM finvalues
GROUP BY year, country
ORDER BY country;