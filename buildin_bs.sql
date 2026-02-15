select   country, report, class, subclass,subclass2,account, subaccount, [2018], [2019], [2020]
FROM (
select
distinct year(date) as year, country, report, class, subclass,subclass2,account, subaccount,
sum(amount) over (partition by country,subaccount order by Year(date)) as amt
from GL 
join COA on gl.account_key=coa.account_key
join territory t on gl.territory_key= t.territory_key
where report= 'Balance Sheet'
)  as table1
PIVOT
( sum(amt) for year in ([2018], [2019], [2020])) as table2
