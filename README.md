# AI Incident Log Analyzer

An IT operations prototype that applies machine learning to incident triage, helping classify incident descriptions, assess potential impact, assign priorities, and retrieve relevant resolution suggestions.

## Overview

Inspired by my experience supporting enterprise IT services at Orange Business Services, this project explores how AI and automation could assist support teams in making more consistent, informed triage decisions.

## Features

- Classify incidents by category, severity, and impact scope.
- Estimate affected users and services using rule-based logic.
- Assign incident priorities from P1 to P4.
- Retrieve similar incidents using TF-IDF and cosine similarity.
- Display model confidence and suggested resolutions.
- Analyze individual incident descriptions or CSV batches.
- Visualize incident patterns and export prediction results.
- Provide an interactive Streamlit interface and FastAPI backend.

## Technology Stack

- Python
- FastAPI and Uvicorn
- Streamlit
- Scikit-learn
- Pandas and NumPy
- Matplotlib
- Joblib
- Docker and Docker Compose (local container setup)

## How It Works

1. The application receives an incident description.
2. Text preprocessing prepares the input for the trained classification models.
3. Logistic regression models predict category, impact scope, and severity.
4. Rule-based logic estimates service impact and assigns a priority.
5. Similarity search retrieves the closest incident in the dataset and its associated resolution.
6. The interface presents the results for review.

## Illustrative Example

**Input:** Multiple users cannot access payroll and HR applications after an SSO outage.

**Example output:**

| Field | Result |
| --- | --- |
| Category | Authentication |
| Impact | Multiple Users |
| Severity | High |
| Priority | P2 |
| Suggested resolution | Restore SSO service and validate the identity provider |

Results depend on the trained models and dataset. Impact counts and suggested resolutions are estimates, not verified production findings.

## Application Screenshots

The following screenshots show the actual Streamlit interface running locally with sample incident data.

### Single incident analysis

![Single incident analysis](screenshots/incident-analyzer-single.png)

### Batch incident analysis

![Batch analysis](screenshots/incident-analyzer-batch.png)

### Incident charts

![Incident charts](screenshots/incident-analyzer-charts.png)

## Getting Started

Clone the repository:

```bash
git clone https://github.com/Dinkarpai/AI-incident-analyser.git
cd AI-incident-analyser
```

### Option 1: Docker Compose

Requires Docker Desktop or Docker Engine with Docker Compose v2. From the project root:

```bash
docker compose up --build
```

The image installs the pinned Python dependencies and trains the models using the included sample dataset. Compose starts the FastAPI service, waits for its health check, and then starts the Streamlit service.

```text
Browser (localhost:8501) → Streamlit → FastAPI (api:8000) → ML models
```

- Streamlit interface: http://localhost:8501
- API documentation: http://localhost:8000/docs
- Check service status: `docker compose ps`
- Stop and remove containers: `docker compose down` (from a second terminal).

Both published ports are bound to localhost for local testing. The frontend uses the Compose service name `api` for backend requests. Stop any existing local Uvicorn or Streamlit processes using the same ports before starting Compose.

### Option 2: Run with Python

Create and activate a Python 3.12 virtual environment on macOS/Linux:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

Train the models:

```bash
python model/train.py
```

Start the FastAPI backend:

```bash
python -m uvicorn app.main:app --reload
```

Open a separate terminal in the same repository, activate the virtual environment, and start the Streamlit frontend:

```bash
source venv/bin/activate
streamlit run frontend/streamlit_app.py
```

- Streamlit interface: http://localhost:8501
- API documentation: http://127.0.0.1:8000/docs

## API Endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| GET | `/` | API health message |
| POST | `/predict` | Analyze a single incident |
| POST | `/upload-csv` | Analyze a CSV containing a `log_text` column |

## Project Structure

```text
AI-incident-analyser/
├── app/                 # API, predictions and preprocessing
├── frontend/            # Streamlit interface
├── model/               # Model training and artifacts
├── data/raw/            # Incident dataset
├── Dockerfile           # Python environment and model training
├── compose.yaml         # API, frontend and startup health check
├── .dockerignore        # Excluded build files
├── requirements.txt     # Python dependencies
└── README.md
```

## Limitations and Future Development

This is a personal, locally run prototype, not a production incident-management system. Predictions require human review. Future improvements include validation with additional datasets, stronger upload safeguards, authentication, automated tests and production deployment hardening.

## Author

**Dinkar Pai** — IT Support & Operations | Cloud Computing | Applied AI

[Portfolio](https://dinkarpai.vercel.app) · [LinkedIn](https://www.linkedin.com/in/dinkarnpai/) · [GitHub](https://github.com/Dinkarpai)
