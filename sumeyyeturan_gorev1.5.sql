--EN UZUN KESİNTİSİZ GÖSTERİME SAHİP ADSET_NAME İ (GOOGLE+FACEBOOK) VE SÜRESİNİ GÖSTEREN SORUGUYU YAZ

--Mantık:
--1. Google + Facebook verisi birleştirilir.
--2. Her adset için tarih sıralaması yapılır.
--3. Tarih farkı 1 günden büyükse yeni seri başlatılır.
--4. En uzun seri hesaplanır.

--Google+Facebook verisi birleştirilir.
with combined_ads as(
select
ad_date,
adset_name,
impressions
from public.google_ads_basic_daily

union all
--facebook_ads_basic_daily de adset_name yok o yüzden facebook_adset ten join ile çektik
select 
f.ad_date,
a.adset_name,
f.impressions
from public.facebook_ads_basic_daily f

join public.facebook_adset a
 on f.adset_id=a.adset_id
),

--Sadece gösterim olan günler filtrelendi
filtered as (
select  *
from combined_ads
where impressions>0
),

numbered as(
select*, 
--kesintisiz bloklar gruplandı 
ad_date-interval '1 day' *
--row_number() over(partition by adset_name order by ad_date) her adset için sıralama yapar ve numaralandırır 
row_number() over(partition by adset_name order by ad_date) as grp
from filtered
)

select 
adset_name,
count(*) as continuous_days --seri uzunluğu 
from numbered
group by adset_name,grp -- her kesintisiz blok için ayrı grup var
order by continuous_days desc
limit 1;