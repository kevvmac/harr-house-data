with stays as (
    select * from {{ ref('stg_stays') }}
),

guests as (
    select * from {{ ref('stg_guests') }}
),

responses as (
    select * from {{ ref('stg_pre_arrival_responses') }}
),

joined as (
    select
        s.stay_id,
        s.reservation_id,
        s.property,
        s.room_type,
        s.check_in_date,
        s.check_out_date,
        s.length_of_stay_nights,
        s.booking_channel,
        g.guest_id,
        g.first_name,
        g.last_name,
        g.email,
        g.phone,
        g.age,
        g.age_bucket,
        g.nationality,
        g.country_of_residence,
        g.city_of_residence,
        g.preferred_language,
        r.purpose_of_travel,
        r.celebration_type,
        r.event_type,
        r.sport_type,
        r.group_type,
        r.how_heard,
        r.special_requests,
        r.submitted_language
    from stays s
    left join guests g on s.guest_id = g.guest_id
    left join responses r on s.stay_id = r.stay_id
)

select * from joined