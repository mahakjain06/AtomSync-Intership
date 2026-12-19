{{ config(materialized='view') }}

SELECT
    SHIPMENT_ID,
    TOTAL_READINGS,
    AVG_TEMPERATURE_C,
    MAX_TEMPERATURE_C,
    AVG_HUMIDITY_PERCENT,
    AVG_VIBRATION_G,
    MAX_VIBRATION_G,

    CASE
        WHEN MAX_TEMPERATURE_C > 10
          OR MAX_VIBRATION_G > 1.5
          OR AVG_HUMIDITY_PERCENT > 90
        THEN 'High'

        WHEN AVG_TEMPERATURE_C > 8
          OR AVG_VIBRATION_G > 0.8
        THEN 'Medium'

        ELSE 'Low'
    END AS RISK_LEVEL

FROM {{ ref('shipment_summary') }}
