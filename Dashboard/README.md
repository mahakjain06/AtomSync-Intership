# AtmoSync Dashboard

A Streamlit + Plotly dashboard using the supplied AtmoSync CSV exports.

## Run locally

```bash
pip install -r requirements.txt
streamlit run app.py
```

## Data files

Place these files in `data/`:

- `dashboard_kpis.csv` â€” KPI values stored as `metric,value` rows.
- `shipment_summary.csv` â€” shipment-level aggregate metrics.
- `shipment_risk_report.csv` â€” shipment risk labels, joined by `shipment_id`.
- `cleaned_sensor_readings.csv` â€” timestamped cleaned sensor readings.

The dashboard reads the CSVs at startup. Use Streamlit's rerun/refresh after replacing the exports.

## Important

This dashboard reads CSV exports. It does not claim a live Kafka or Snowflake connection.
Risk thresholds are illustrative demo thresholds and are not scientifically validated spoilage limits.
