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