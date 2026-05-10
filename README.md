# Steam Games Analysis 🎮

Automated data pipeline for analyzing 122,000+ Steam games using Python, MySql,and Power BI.

## Project Overview
This project pulls monthly Steam games data from Kaggle, cleans and transforms it using Python, loads it into SQL Server, and visualizes insights in Power BI.

## Pipeline Architecture
├── data/
│   └── games.csv / games.json
├── download.py        # Kaggle API download script
├── cleaning.py        # Data cleaning & transformation
├── etl.py             # Load to SQL Server
└── logs/
└── pipeline.log
## Tech Stack
- **Python** — Data cleaning & ETL (pandas, kagglehub)
- ** Mysql** — Data warehouse 
- **Power BI** — Dashboards & reporting
- **Linux (Nobara)** — Automation via cron job
- **Samba** — Cross-network file sharing (Linux → Windows)

## Automation
- Runs automatically on the **1st of every month at 2AM** via Linux cron
- Linux drops a `steam_ready.flag` into shared Samba folder
- Windows Task Scheduler detects flag → triggers Power BI refresh

## Dataset
- **Source:** [Steam Games Dataset](https://www.kaggle.com/datasets/fronkongames/steam-games-dataset)
- **Size:** 122,000+ games
- **Updated:** Monthly
