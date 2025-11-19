#!/bin/bash

# MLOps Airflow Setup Script
# This script sets up the Airflow environment and installs dependencies

set -e

echo "🚀 Setting up MLOps Pipeline with Apache Airflow"

# Check Python version
PYTHON_VERSION=$(python3.12 --version 2>/dev/null || python3 --version)
echo "Using: $PYTHON_VERSION"

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    if command -v python3.12 &> /dev/null; then
        python3.12 -m venv venv
    else
        python3 -m venv venv
    fi
fi

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source venv/bin/activate

# Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip

# Install Airflow
echo "📥 Installing Apache Airflow..."
export AIRFLOW_VERSION=2.9.3
export PYTHON_VERSION="$(python -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')"

if [ -f "requirements.txt" ]; then
    echo "📦 Installing from requirements.txt..."
    pip install -r requirements.txt
else
    echo "📦 Installing Airflow with constraints..."
    pip install "apache-airflow==${AIRFLOW_VERSION}" --constraint "https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${PYTHON_VERSION}.txt"
    echo "📦 Installing ML dependencies..."
    pip install pandas scikit-learn mlflow pyarrow
fi

# Copy DAG to Airflow directory
echo "📋 Setting up DAG file..."
AIRFLOW_HOME="${AIRFLOW_HOME:-$HOME/airflow}"
mkdir -p "$AIRFLOW_HOME/dags"
if [ -f "dags/mlops_pipeline.py" ]; then
    cp dags/mlops_pipeline.py "$AIRFLOW_HOME/dags/"
    echo "✅ DAG copied to $AIRFLOW_HOME/dags/"
else
    echo "⚠️  Warning: dags/mlops_pipeline.py not found"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Run: source venv/bin/activate"
echo "2. Run: airflow standalone"
echo "3. Open http://localhost:8080 in your browser"
echo "4. Find and enable the 'mlops_end_to_end_demo' DAG"
echo ""
echo "To view MLflow runs:"
echo "  mlflow ui --backend-store-uri \"file://$AIRFLOW_HOME/mlops_demo/mlruns\" --port 5000"

