FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    MPLBACKEND=Agg

WORKDIR /app

COPY requirements.txt .
RUN python -m pip install -r requirements.txt

COPY app/ app/
COPY frontend/ frontend/
COPY model/ model/
COPY data/ data/

RUN useradd --create-home --uid 10001 appuser \
    && mkdir -p uploads \
    && chown -R appuser:appuser /app

USER appuser

# Train with the included sample data, so no external model files are needed.
RUN python model/train.py

EXPOSE 8000 8501

CMD ["python", "-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
