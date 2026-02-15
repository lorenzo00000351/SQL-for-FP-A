select  rank, Type, subtype, [2018], [2019], [2020]

 from 
-- table to generate cash flow statement 
(
select rank, Type, subtype, year(date) as year, 
sum ( 
    case 
    when valuetype= 'All_FTP' then amount           -- summing all values 
    when valuetype= 'All_FTP_CS' then amount * -1.0 -- picking values that need cs converted sign then sum
    when valuetype= 'All_FTP_Negative'  and amount< 0 then amount -- picking only negatives values 
    when valuetype= 'All_FTP_Positive'  and amount > 0 then amount -- these values must be positive and must be summed 
    when valuetype= 'All_FTP_Positive_CS'  and amount  >0 then amount *-1.0 -- these values must be positive to ensure we change sign and must be summed 
    when valuetype= 'All_FTP_Negative_CS'  and amount< 0 then amount* -1.0
    else 0 end ) 
    
    as Amount 
from CF 
Join gl on cf.account_key= gl.account_key
where valuetype not in ('Opening_balance', 'Closing_balance') -- remove beg year and end year cash not needed
group by rank, type, subtype, year(date)
) as table1

pivot(sum(amount)for year in ([2018], [2019], [2020]) ) as table2


-- THE TO COMING CODE AFTER UNION ARE EXPLAINED SEPARATELY IN CASH BEG AND CASH END DOCUMENT 
-- HERE WE JUST USE UNION TO MERGE THE TABLES 
-- VERY IMPORTANT THAT THEY ALL HAVE SAME COLUMNS 




UNION --concat 2 tables 

-- ADD CASH END OF YEAR 

select rank,type,subtype,[2018],[2019],[2020] 
from (
select distinct rank,type,subtype, Year(date) as year, 
sum(amount) over (partition by rank,type,subtype 
                    order by year(date)) as amount 
from gl 
join cf on gl.account_key = CF.account_key
where type = 'Cash and Cash equivalents at the end of the year') as Table1

pivot (sum(amount) for year in([2018],[2019],[2020] )) as table2


UNION 

-- ADD CASH BEGINNING OF YEAR 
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