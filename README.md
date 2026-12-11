# Hospital Admissions and Billing Analysis

An end-to-end analysis of 50,000 hospital admissions (January 2019 to May 2024). The project cleans the raw patient records in Python, loads them into SQL for analysis, and presents the results in an interactive Power BI dashboard.

## Business Problem

The hospital wants to understand its patient admissions, treatment patterns, and billing so it can plan capacity, control costs, and improve patient care.

**Overarching question:**
> How can the hospital use its patient admission and billing data to identify trends, control costs, and improve capacity and treatment planning?

## Dataset

| Item | Detail |
|---|---|
| Records | 50,000 admissions after cleaning (55,500 raw rows) |
| Period | January 2019 to May 2024 |
| Columns | 15 |
| Key fields | Name, Age, Gender, Blood Type, Medical Condition, Date of Admission, Doctor, Hospital, Insurance Provider, Billing Amount, Room Number, Admission Type, Discharge Date, Medication, Test Results |

**Missing data:** 96 Billing Amount values are blank in the cleaned file. These are negative amounts that were blanked during cleaning.

## Repository Structure

```
hospital-admissions-analysis/
├── data/
│   ├── raw/              Unclean_file.csv
│   └── processed/        clean_file_final.csv
├── python/
│   └── clean_data.py
├── sql/
│   ├── create_tables.sql
│   └── analysis_queries.sql
├── powerbi/
│   └── Clean_Dashboard.pbix
├── reports/
│   ├── project_report.docx
│   └── presentation.pptx
└── README.md
```

## Methods

1. **Python (`python/clean_data.py`)**: removes duplicates, standardises names and hospital labels, removes titles and company suffixes, rounds billing to two decimals, blanks negative billing, converts dates, and creates Age Group and Length of Stay.
2. **SQL (`sql/`)**: loads the cleaned table and runs queries on billing by condition, admission type, insurer and doctor, length of stay, abnormal test rate by age group, and monthly admission trends.
3. **Power BI (`powerbi/`)**: four-page dashboard (Overview, Finance, Clinical, Patients and Stay) with slicers for year, gender and admission type.

## How to Run

**Requirements:** Python 3.9+, pandas, SQL Server (or any SQL database), Power BI Desktop.

```bash
pip install pandas
```

1. Place `Unclean_file.csv` in `data/raw/`.
2. Run the cleaning script:
   ```bash
   python python/clean_data.py
   ```
   This writes `data/processed/clean_file_final.csv`.
3. Load the processed file into SQL Server, then run `sql/create_tables.sql` and `sql/analysis_queries.sql`.
4. Open `powerbi/Clean_Dashboard.pbix` in Power BI Desktop and refresh the data source, pointing it to `data/processed/clean_file_final.csv`.

## Key Results

| Measure | Value |
|---|---|
| Total patients | 50,000 |
| Total billing | $1,277.83M |
| Average billing | $25,605.81 |
| Average length of stay | 15.5 days |
| Abnormal test rate | 33.5% |
| Emergency admissions | 33% |

- Average billing ranges only from $25,285 (cancer) to $25,838 (obesity).
- Average stay is 15.4 to 15.7 days for every condition and admission type.
- Each insurer carries 19.7% to 20.2% of total billing.
- Monthly admissions have stayed around 800 to 900 since 2019.

## Limitations

- The abnormal test rate (about 33%) and the even spread across conditions suggest the data may be sampled or generated. Confirm the source before drawing clinical conclusions.
- Hospital names are reduced to surnames because company words were removed during cleaning. "Smith", for example, combines different hospitals.
- Doctor names have no ID, so doctors with the same name cannot be told apart.
- The data ends on 7 May 2024, so May 2024 is a partial month.
- There is no patient ID, so repeat visits cannot be measured.

