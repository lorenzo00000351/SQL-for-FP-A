create view PLVALUES as

select year(date) as year,country,
    SUM(CASE WHEN Subclass = 'Sales' THEN Amount ELSE 0 END) AS sales,
    SUM(CASE WHEN class = 'Trading account' THEN Amount ELSE 0 END) AS Gross_profit,
    SUM(CASE WHEN subclass IN ('Sales', 'Cost of Sales', 'Operating Expenses') THEN amount ELSE 0 END) AS EBITDA,
    SUM(CASE WHEN class IN ('Trading account', 'Operating account') THEN Amount ELSE 0 END) AS Operating_Profit,
    SUM(CASE WHEN class IN ('Trading account', 'Operating account', 'Non-operating') THEN amount ELSE 0 END) AS EBIT,
    SUM(CASE WHEN report = 'Profit and Loss' THEN Amount ELSE 0 END) AS net_profit

from gl 
join COA on gl.account_key=COA.Account_key
join territory t on gl.Territory_key=t.territory_key
group by year(date),country

# put the coming query in a new notebook

SELECT
    country,year,
    SUM(Gross_profit) * 100.0 / sum(sales) AS gp_percentage,
    SUM(Operating_profit) * 100.0 / sum(sales) AS op_percentage,
    SUM(EBITDA) * 100.0 / sum(sales) AS ebitda_percentage,
    SUM(EBIT) * 100.0 / sum(sales) AS ebit_percentage,
    SUM(net_profit) * 100.0 / sum(sales) AS np_percentage
FROM PLVALUES
where country IN ('Australia','USA')
group by year,country
order by country