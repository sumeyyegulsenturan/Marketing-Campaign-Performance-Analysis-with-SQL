--AYLIK BAZDA EN BÜYÜK ERİŞİM ARTIŞI YAŞAYAN KAMPANYAYI BELİRLE
--Facebook için
with monthly_reach as(
select 
--campaign_name e ulaşmak için join yaptım 
date_trunc('month',f.ad_date) as month, --tarih ay bazına indi
c.campaign_name,
sum(f.reach) as total_reach --sum(reach) her kampanya için toplam erişim
from public.facebook_ads_basic_daily f
join public.facebook_campaign c
on f.campaign_id=c.campaign_id
group by month,c.campaign_name 
),

reach_growth as(
select 
month,
campaign_name,
total_reach,
total_reach-lag(total_reach)-- lag ile bir önceki ayın toplam erişimine ulaşıp fark aldım
over(partition by campaign_name order by month) as reach_increase

from monthly_reach
)

select 
month,
campaign_name,
round(reach_increase,2) as reach_increase
from reach_growth
where reach_increase is not null --ilk ay için lag olmayacağından null gelir
order by reach_increase desc 
limit 1;

--Google için
with monthly_reach as(
select
date_trunc('month',ad_date) as month,
campaign_name,
sum(reach) as total_reach
from public.google_ads_basic_daily
group by month,campaign_name
),
reach_growth as(
select 
month,
campaign_name,
total_reach,
total_reach-lag(total_reach)

over(partition by campaign_name order by month) as reach_increase

from monthly_reach
)
select 
month,
campaign_name,
reach_increase
from reach_growth
where reach_increase is not null 
order by reach_increase desc 
limit 1;