--GOOGLE VE FACEBOOK İÇİN GÜNLÜK HARCAMA METRİKLERİNİN ORTALAMA, MAKSİMUM VE MINIMUM DEĞERLERİNİ AYRI AYRI GÖSTER

--spend sütunu günlük harcamayı verir
select 
platform,
round(avg(spend),2) as avg_spend,
round(max(spend),2) as max_spend,
round(min(spend),2) as min_spend
from (
--Facebook verileri
select 
ad_date,
spend,
'facebook' as platform --hangi platforma ait olduğunu göstermek için platform sütunu ekledim.
from public.facebook_ads_basic_daily

union all

--Google verileri
select 
ad_date,
spend,
'google' as platform
from public.google_ads_basic_daily
) 
as combined_data
group by platform;

