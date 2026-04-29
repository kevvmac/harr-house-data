with responses as (
    select * from {{ ref('stg_pre_arrival_responses') }}
),

stays as (
    select
        stay_id,
        guest_id,
        property,
        check_in_date,
        check_out_date,
        length_of_stay_nights,
        room_type
    from {{ ref('stg_stays') }}
),

guests as (
    select
        guest_id,
        first_name,
        last_name,
        nationality,
        country_of_residence,
        preferred_language
    from {{ ref('stg_guests') }}
),

joined as (
    select
        r.response_id,
        r.stay_id,
        s.property,
        s.check_in_date,
        s.length_of_stay_nights,
        s.room_type,
        g.first_name,
        g.last_name,
        g.nationality,
        g.country_of_residence,
        g.preferred_language,
        r.purpose_of_travel,
        r.celebration_type,
        r.event_type,
        r.sport_type,
        r.group_type,
        r.how_heard,
        r.special_requests,
        r.submitted_language,
        r.submitted_at
    from responses r
    left join stays s on r.stay_id = s.stay_id
    left join guests g on s.guest_id = g.guest_id
)

select * from joined