with source as (
    select * from {{ source('harr_house', 'guests') }}
),

renamed as (
    select
        guest_id,
        first_name,
        last_name,
        email,
        phone,
        date_of_birth,
        date_part('year', age(date_of_birth::date)) as age,
        case
            when date_part('year', age(date_of_birth::date)) < 25 then 'Under 25'
            when date_part('year', age(date_of_birth::date)) between 25 and 34 then '25-34'
            when date_part('year', age(date_of_birth::date)) between 35 and 44 then '35-44'
            when date_part('year', age(date_of_birth::date)) between 45 and 54 then '45-54'
            when date_part('year', age(date_of_birth::date)) between 55 and 64 then '55-64'
            else '65+'
        end as age_bucket,
        nationality,
        preferred_language,
        city_of_residence,
        country_of_residence,
        created_at
    from source
)

select * from renamed