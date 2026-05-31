-- TOPLAM ROMI (GOOGLE VE FACEBOOK DAHİL) AÇISINDAN ENYÜKSEK 5 GÜNÜ SIRALA (AZALAN ŞEKİLDE TARİH VE DEĞER)
--ROMI = (total_value-total_spend)/total_spend
--Toplam romi için tabloları birleştirdik
with combined_data as(
select 
ad_date,
coalesce(spend,0) as spend, --coalesce ile, değer null ise yerine 0 değerini aldım  
coalesce(value,0) as value
from public.google_ads_basic_daily 

union all 
 
select 
ad_date,
coalesce(spend,0),
coalesce(value,0)
from public.facebook_ads_basic_daily
),

--Aynı tarihteki tüm satırları toplayarak günlük toplam performansı belirledim
daily_totals as(
select 
ad_date, 
sum(spend) as total_spend,
sum(value) as total_value
from combined_data
group by ad_date
)

select 
ad_date,
round((total_value-total_spend)::numeric/nullif(total_spend,0),2)as total_romi 
--nullif ile total_spend=0 ise sonucu null yaptım
--::numeric tam sayı bölmesini engelledim
from daily_totals
where total_spend>0 --harcama yoksa romi hesaplamak anlamsız olduğundan koşulu ekledim 
order by total_romi desc 
limit 5;
