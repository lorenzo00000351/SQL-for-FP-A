create view bsvalues as

select distinct country, year(Date) as Year,
sum(case when class= 'Assets'then Amount else 0 end) OVER(partition by country order by Year(date)) as assets,
sum(case when Subclass2= 'Current Assets'then Amount else 0 end) OVER(partition by country order by Year(date)) as current_assets,
sum(case when Subclass2= 'Non-Current Assets'then Amount else 0 end) OVER(partition by country order by Year(date)) as non_current_assets,
sum(case when subclass= 'Liabilities'then Amount else 0 end) OVER(partition by country order by Year(date)) as liabilities,
sum(case when Subclass2= 'Current Liabilities'then Amount else 0 end) OVER(partition by country order by Year(date)) as current_liabilities,
sum(case when Subclass2= 'Long Term Liabilities'then Amount else 0 end) OVER(partition by country order by Year(date)) as non_current_liabilities,
sum(case when Subclass= 'Owners Equity'then Amount else 0 end) OVER(partition by country order by Year(date)) as equity,
sum(case when Class= 'Liabilities and Owners Equity'then Amount else 0 end) OVER(partition by country order by Year(date)) as liabilities_and_equity,
sum(case when Account= 'Inventory'then Amount else 0 end) OVER(partition by country order by Year(date)) as inventory
from GL
join COA on gl.account_key = COA.Account_key
JOIN Territory t on gl.territory_key=t.territory_key




