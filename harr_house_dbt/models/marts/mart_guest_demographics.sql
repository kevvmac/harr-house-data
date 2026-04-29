with guests as (
    select * from {{ ref('stg_guests') }}
),

stays as (
    select
        guest_id,
        count(*) as total_stays,
        min(check_in_date) as first_stay_date,
        max(check_in_date) as most_recent_stay_date
    from {{ ref('stg_stays') }}
    group by guest_id
),

joined as (
    select
        g.guest_id,
        g.first_name,
        g.last_name,
        g.email,
        g.date_of_birth,
        g.age,
        case
            when g.age < 25 then 'Under 25'
            when g.age between 25 and 34 then '25-34'
            when g.age between 35 and 44 then '35-44'
            when g.age between 45 and 54 then '45-54'
            when g.age between 55 and 64 then '55-64'
            else '65+'
        end as age_bucket,
        g.nationality,
        g.country_of_residence,
        g.city_of_residence,
        g.preferred_language,
        s.total_stays,
        case
            when s.total_stays > 1 then true
            else false
        end as is_repeat_guest,
        s.first_stay_date,
        s.most_recent_stay_date
    from guests g
    left join stays s on g.guest_id = s.guest_id
)

select * from joined