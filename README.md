# MLOps Pipeline with Apache Airflow

End-to-end MLOps pipeline demonstrating data ingestion, validation, model training, evaluation, and conditional promotion using Apache Airflow and MLflow.

## Setup

1. Create and activate virtual environment:

```bash
python3.12 -m venv venv
source venv/bin/activate
```

2. Install dependencies:

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

Or install manually:

```bash
export AIRFLOW_VERSION=2.9.3
export PYTHON_VERSION="$(python -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')"
pip install "apache-airflow==${AIRFLOW_VERSION}" --constraint "https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${PYTHON_VERSION}.txt"
pip install pandas scikit-learn mlflow pyarrow
```

3. Initialize Airflow:

```bash
airflow standalone
```

4. Copy DAG to Airflow directory:

```bash
mkdir -p ~/airflow/dags
cp dags/mlops_pipeline.py ~/airflow/dags/
```

## Usage

1. Access Airflow UI at `http://localhost:8080`
2. Login with credentials shown in terminal (default: `admin` / password from `~/airflow/standalone_admin_password.txt`)
3. Find and enable the `mlops_end_to_end_demo` DAG
4. Trigger the DAG to run the pipeline

## Pipeline Tasks

- **ingest_data**: Downloads Heart Disease dataset from GitHub
- **validate_data**: Validates data schema and checks for missing values
- **split_data**: Splits data into train/test sets
- **train_model**: Trains Logistic Regression model with MLflow logging
- **evaluate_model**: Evaluates model and logs metrics to MLflow
- **promote_if_good**: Conditionally promotes model if accuracy >= 0.80

## Artifacts

All artifacts are stored in `~/airflow/mlops_demo/`:
- `data/`: Raw data files
- `artifacts/`: Intermediate artifacts (splits, models, metrics)
- `registry/`: Promoted models
- `mlruns/`: MLflow tracking data

## View MLflow Runs

```bash
mlflow ui --backend-store-uri "file://$HOME/airflow/mlops_demo/mlruns" --port 5000
```

Then visit `http://localhost:5000`.

## Requirements

- Python 3.10+ (Python 3.12 recommended)
- Apache Airflow 2.9.3
- pandas, scikit-learn, mlflow, pyarrow

