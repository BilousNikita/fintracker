FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    FINTRACKER_DB=/data/fintracker.db

WORKDIR /app

# Install the package with the optional web UI (Flask is its only dependency)
COPY pyproject.toml README.md LICENSE ./
COPY fintracker ./fintracker
RUN pip install --no-cache-dir ".[web]"

# Run as an unprivileged user; the database lives in a volume
RUN useradd --create-home --uid 1000 app \
    && mkdir /data && chown app:app /data
USER app
VOLUME ["/data"]

EXPOSE 5000
ENTRYPOINT ["fintracker"]
CMD ["--help"]
