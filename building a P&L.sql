select country,account_key,Report,class,account,

format([2018],'N0') as '2018',
format([2019],'N0') as '2019',
format([2020],'N0') as '2020'

FROM (
Select country,gl.account_key,report,class,account,YEAR(Date) as year ,amount 
from GL
join COA on gl.account_key= COA.account_key
join territory t on gl.territory_key= t.Territory_key
where report= 'Profit and Loss' 
group by country,gl.account_key,report,class,account,year(date) ,amount

 ) as table1

PIVOT
(Sum(amount) for year in ([2018],[2019],[2020])) as table2 
order by country,account_key




