with source as (
    select * from {{ source('harr_house', 'pre_arrival_responses') }}
),

renamed as (
    select
        response_id,
        stay_id,
        purpose_of_travel,
        celebration_type,
        event_type,
        sport_type,
        group_type,
        how_heard,
        special_requests,
        submitted_language,
        submitted_at
    from source
)

select * from renamed