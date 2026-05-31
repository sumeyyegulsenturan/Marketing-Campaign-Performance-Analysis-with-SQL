--HAFTALIK EN YÜKSEK TOPLAM VALUE'YA SAHİP KAMPANYAYI BUL (HAFTAYI VE REKOR DEĞERİNİ BELİRT)
with combined_campaigns as (
--Google
select 
to_char(date_trunc('week',ad_date),'DD.MM.YYYY') as week_start,
--haftanın başlangıç tarihini çektim
--to_char gerkesiz olmuş olabilir :/
campaign_name,
value
from public.google_ads_basic_daily

union all

--Facebook
select 
to_char(date_trunc('week',f.ad_date),'DD.MM.YYYY')as week_start,
--facebook için campaign_name yok o yüzden join yaptım
--facebook_campaign tablosu ve facebook_ads_basic_daily i birleştirerek campaign_name e ulaştım
c.campaign_name,
f.value
from public.facebook_ads_basic_daily f

join public.facebook_campaign c 
on f.campaign_id=c.campaign_id 
)
select
week_start,
campaign_name,
round(sum(value),2)as total_value
from combined_campaigns
group by week_start,campaign_name -- her hafta ve kampanya için total_value hesaplandı
order by total_value desc --yüksekten düşüğe sıraladım 
limit 1;--ve en yükseği aldım

