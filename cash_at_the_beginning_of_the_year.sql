select rank, Type, subtype, [2018],[2019],[2020] FROM 
(
-- how to get cash at the beginning of the year
-- why is rank 1 and type hardcoded?? 
--well we're gonna use lag to find cash at the beginning of the year using cash at the end 
select Rank=1, Type= 'Cash and Cash equivalents at the start of the year', subtype,year,
lag(amount,1,0) over(order by year ASC) as amount  --mega hardcoding 
from (                                           -- use lag so that 2020 begin balance is 2019 ending balance ( if no value lag returns zero) 
select distinct rank,type,subtype, Year(date) as year,           -- cumulative lag so 2018=2017 2019=2018 and so on 
sum(amount) over (partition by rank,type,subtype 
                    order by year(date)) as amount 
from gl 
join cf on gl.account_key = CF.account_key
where type = 'Cash and Cash equivalents at the end of the year' ) as table1
) as table2 

pivot ( sum(amount) for year in ([2018],[2019],[2020] )) as table3