# Protest Veritas

Are protests getting more common and more violent? And can we tell, before a protest starts, whether it will turn violent?

This is my final project for the Ironhack Data Analytics bootcamp. It uses Python, SQL, Tableau and machine learning on 30 years of protest data.

## Tableau

[Protest Veritas on Tableau Public](https://public.tableau.com/app/profile/charles.payne3852/viz/shared/DRDWG73DY)

The final deck is `slides/protest_veritas_presentation_vf.pptx`, with a PDF copy beside it.

## Business problem

Leaders in Europe fear that protests are rising and turning more violent. They need to know if that fear is true. They also want a way to spot which protests are most likely to turn violent, so they can plan police and safety resources.

## Objectives

1. Find out if the number of protests changed from 1990 to 2019.
2. Find out if the share of violent protests changed over the same time.
3. Build a model that flags protests likely to see protester violence.
4. Find which features drive that risk, both worldwide and in Europe.

## Key findings

- **Protests roughly doubled.** The trend line rose from about 330 to 670 protests a year (p < 0.0001). Most of the rise came after 2010. The median protest got smaller.
- **Violence fell as a share worldwide.** Protester violence fell from about 30% to 23% of protests (p = 0.01). State violence fell from about 17.5% to 11%. Protests with both fell from about 11% to 4%.
- **Europe is busy but flat.** In the EU + UK, protester violence stayed at about 18% with no real trend up or down (p = 0.33). That is 7 to 11 points below the world in every five-year period since 1990.
- **Police brutality protests are the most violent in Europe.** About 38% of them turned violent. France is the hotspot (39% of its 2015 to 2019 protests turned violent). The violence comes from small groups, such as youth, anarchists and yellow vests, not from whole causes.
- **Where and who matter most.** Country and protester identity predict violence best. The demand, the size and the length of a protest add little.
- **The model catches 2 in 3 violent protests.** The balanced logistic model finds 66% of violent protests. About 45% of its alarms are right.

## Recommendations

- Treat the rise in protests as a planning issue, not a sign of growing violence.
- Watch police brutality, price and tax protests most closely, above all in France, Greece and Spain.
- Use country and group history to rank protests by risk.
- Use the model to sort protests for review, not to decide alone. It raises about one false alarm for each real hit.

## Dataset and limitations

**Source:** [Mass Mobilization Project](https://massmobilization.github.io/) (Clark and Regan). It records protests against governments, coded from news reports.

**After cleaning:**

| Item | Count |
|---|---|
| Protests (1990 to 2019) | 14,996 |
| Campaigns | 12,883 |
| Countries | 166 |

**Limitations:**

- The data comes from news reports. Small or local protests may go unrecorded, and more small protests get recorded in later years.
- It does not cover the United States.
- It ends in April 2020. I dropped 2020 because the year is incomplete.
- Crowd size is often a rough word estimate, such as "thousands". I turned these into numbers, which adds error.
- "Campaign" is my own grouping, not a field in the source. A campaign is a run of protests in the same country, by the same group, with the same demand, each starting within 30 days of the last.

I also checked the trend against [ACLED](https://acleddata.com/) data for ten Western European countries. ACLED counts events in a different way, so I used it only as a sense check.

## Analysis summary

1. **Cleaning.** I turned crowd size text into numbers, built start and end dates, and flagged state violence from the state response field.
2. **Database.** I split the data into three tables (protests, campaigns, countries) and loaded them into MySQL. The diagram is in `figures/erd_protest_veritas.png`.
3. **Trends.** I counted protests and violent shares by year, worldwide and for Europe.
4. **Feature tests.** I used chi-square tests and Cramér's V to test which features link to protester violence.
5. **Models.** I compared a dummy baseline, KNN and logistic regression. I scored them on recall, because missing a violent protest costs more than a false alarm.
6. **Tableau.** I built dashboards and a story for the talk.

## Model results

Results are on the test set (3,000 protests, 795 violent) for protester violence.

| Model | Recall | Precision |
|---|---|---|
| Dummy baseline | 0.27 | 0.28 |
| KNN (k = 5) | 0.39 | 0.51 |
| **Logistic regression, balanced (chosen)** | **0.66** | **0.45** |
| Logistic regression, Europe only | 0.69 | 0.36 |

- I chose balanced logistic regression. It catches far more violent protests than KNN.
- A grid search over C and class weight picked C = 1 with balanced weights, the same as the default.
- Permutation importance put country first and protester identity second, in both the global and the Europe model.
- The final Europe model uses only country, identity and demand. It scores as well as the full model.
- I built the same model for state violence (recall 0.65, precision 0.31) and for violence on both sides (recall 0.55, precision 0.18). Adding protester violence as a feature barely helped the state model.

### Features tested and dropped

- `multi_protest` (is the protest part of a campaign of more than one protest): no link to violence (Cramér's V 0.02, p = 0.056). It also scored below zero in permutation tests.
- `num_protests` (number of protests in the campaign): no real predictive value in KNN. I kept it in the logistic model as a weak feature, renamed `num_protests_in_campaign`.

## Project structure

```
final-project/
├── data/
│   ├── raw/                 # source CSV and early cleaning outputs
│   └── clean/               # final tables for SQL, Tableau and models
│       └── working_tables/  # in-between tables
├── figures/                 # charts from the notebooks
│   └── tables/              # result tables as CSV
├── notebooks/               # analysis, in run order below
├── qr_code/                 # QR code to the Tableau story
├── slides/                  # final deck: protest_veritas_presentation_vf.pptx (and .pdf)
├── sql_scripts/             # create script, export query and SQL analysis
├── tableu/                  # link to the Tableau Public workbook
├── pyproject.toml
├── uv.lock
└── .python-version
```

## Installation

You need [uv](https://docs.astral.sh/uv/) and Python 3.10. The `.python-version` file sets the version.

```bash
git clone https://github.com/charles-payne-ii/Protest-Veritas.git
cd Protest-Veritas
uv sync
uv run jupyter lab
```

The SQL step needs a local MySQL server. Put your password in a `.env` file in the project root:

```
SQL_PASSWORD=your_password
```

## How to reproduce

Run each notebook from top to bottom, in this order.

| Step | File | What it does |
|---|---|---|
| 1 | `notebooks/data_cleaning_final.ipynb` | Cleans the raw data and builds the size and violence fields |
| 2 | `notebooks/protest_table.ipynb` | Builds the campaign ids and the protests table |
| 3 | `notebooks/countries_table.ipynb` | Builds the countries table |
| 4 | `notebooks/campaigns_table.ipynb` | Builds the campaigns table |
| 5 | `sql_scripts/sql_protest_veritas_db.sql` | Creates the MySQL database and tables |
| 6 | `notebooks/sql_upload.ipynb` | Loads the three tables into MySQL (one-time load; see note below) |
| 7 | `sql_scripts/sql_protest_bridge_table_export.sql` | Joins the tables into one flat table; save it as `data/clean/working_tables/tableu_protests.csv` |
| 8 | `notebooks/EDA_protest_violence.ipynb` | Trend analysis; saves `data/clean/tableu_protest_violence.csv`, the file the models and Tableau use |
| 9 | `notebooks/feature_engineering.ipynb` | Chi-square and Cramér's V tests |
| 10 | `notebooks/knn_protest_data.ipynb` | KNN models |
| 11 | `notebooks/logistic_ml_protest_data.ipynb` | Logistic models (chosen), grid search, importance |
| 12 | `notebooks/logistic_model_europe.ipynb` | Europe-only logistic model |

`sql_upload.ipynb` appends rows, so run it once on empty tables. A second run stops with a duplicate key error. To reload, empty the tables or rerun `sql_protest_veritas_db.sql` first.

`sql_scripts/sql_protest_eda.sql` holds the SQL analysis queries. `notebooks/EDA_charts.ipynb` holds first-look charts from early cleaning.

## Next steps

- Clean up and group the thousands of protester identity labels into fewer, broader types, such as unions, students and nationalists.
- Try tree models, such as random forest and gradient boosting, which can handle many categories.
- Add newer data from 2020 onward.

## Author

Charles Payne II
