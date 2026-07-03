with base as (

    select
        name,
        age,

        case
            when age >= 18 then 'Adulto'
            else 'Menor'
        end as age_group

    from {{ ref('analise_inscritos') }}

)

select
    *,
    case
        when age_group = 'Adulto' then 'Maior'
        else 'Menor'
    end as classificacao

from base