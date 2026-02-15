select rank,type,subtype,[2018],[2019],[2020] 
from (
select distinct rank,type,subtype, Year(date) as year, 
sum(amount) over (partition by rank,type,subtype 
                    order by year(date)) as amount 
from gl 
join cf on gl.account_key = CF.account_key
where type = 'Cash and Cash equivalents at the end of the year') as Table1

pivot (sum(amount) for year in([2018],[2019],[2020] )) as table2
