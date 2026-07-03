
with mart_inscritos as (

select 
age_range,
count(*) as qtd_inscritos
from {{ ref('analise_inscritos') }}
group by 1
order by 2 desc
)

SELECT * FROM mart_inscritos