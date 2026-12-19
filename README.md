# AtmoSync – Micro-Climate Analytics

An IoT-based data analytics project for monitoring agricultural shipments, analysing environmental conditions, identifying potential shipment risks, and supporting data-driven decisions.

## Technologies

- Python
- Apache Kafka
- Snowflake
- dbt
- Streamlit
- Plotly
- SQL
- Pandas

## Project Features

- Synthetic sensor data generation for shipment monitoring.
- Real-time-style sensor data streaming using Apache Kafka.
- Sensor data storage in Snowflake.
- Data transformation and quality testing using dbt.
- Shipment-level analytics and illustrative risk classification.
- Interactive dashboard for monitoring temperature, humidity, vibration, and shipment risk.

## Dashboard

The Streamlit dashboard uses exported CSV files generated from the project analytics.

To run the dashboard locally:

```bash
pip install -r Dashboard/requirements.txt
streamlit run Dashboard/app.py
```

## Important Note

The project uses synthetic sensor readings for demonstration. Risk thresholds are illustrative and are not scientifically validated spoilage limits. The dashboard currently reads CSV exports and does not provide a live Kafka or Snowflake connection.