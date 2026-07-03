with stg_inscritos as (

    select
        name,
        age
    from {{ ref('inscritos') }}

)

select
    trim(upper(name)) as name,
    age,

    case
        when age < 18 then 'Menor de idade'
        when age between 18 and 24 then '18-24'
        when age between 25 and 34 then '25-34'
        when age between 35 and 44 then '35-44'
        when age between 45 and 59 then '45-59'
        else '60+'
    end as age_range,

    case
        when age >= 18 then 'Adulto'
        else 'Menor'
    end as age_group

from stg_inscritos