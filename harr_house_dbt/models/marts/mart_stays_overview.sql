with stays as (
    select * from {{ ref('stg_stays') }}
),

guests as (
    select
        guest_id,
        first_name,
        last_name,
        nationality,
        country_of_residence
    from {{ ref('stg_guests') }}
),

joined as (
    select
        s.stay_id,
        s.guest_id,
        g.first_name,
        g.last_name,
        g.nationality,
        g.country_of_residence,
        s.property,
        s.reservation_id,
        s.room_type,
        s.check_in_date,
        s.check_out_date,
        s.length_of_stay_nights,
        date_part('month', s.check_in_date) as check_in_month,
        date_part('year', s.check_in_date) as check_in_year,
        s.booking_channel,
        s.created_at
    from stays s
    left join guests g on s.guest_id = g.guest_id
)

select * from joined