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

Create and activate a virtual environment on macOS/Linux:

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
├── requirements.txt     # Python dependencies
└── README.md
```

## Limitations and Future Development

This is a personal, locally run prototype, not a production incident-management system. Predictions require human review. Future improvements include containerized deployment, validation with additional datasets, stronger upload safeguards, authentication and automated tests.

## Author

**Dinkar Pai** — IT Support & Operations | Cloud Computing | Applied AI

[Portfolio](https://dinkarpai.vercel.app) · [LinkedIn](https://www.linkedin.com/in/dinkarnpai/) · [GitHub](https://github.com/Dinkarpai)
