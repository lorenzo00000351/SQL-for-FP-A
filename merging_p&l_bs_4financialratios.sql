

create view  finvalues as

select bs.*, pl.sales, pl.Gross_profit, pl.EBITDA, pl.EBIT, pl.Operating_profit, pl.net_profit, pl.cost_of_sales, pl.cost_of_interest 

from bsvalues bs

join PLVALUES pl on bs.country=pl.country and bs.year=pl.year

