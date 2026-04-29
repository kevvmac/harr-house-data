with source as (
    select * from {{ source('harr_house', 'stays') }}
),

renamed as (
    select
        stay_id,
        guest_id,
        property,
        reservation_id,
        room_type,
        check_in_date,
        check_out_date,
        (check_out_date - check_in_date) as length_of_stay_nights,
        booking_channel,
        created_at
    from source
)

select * from renamed