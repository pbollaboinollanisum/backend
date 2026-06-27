FROM python:3.13-slim

WORKDIR /app

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
# Copy project files
COPY pyproject.toml .
COPY README.md .

# Install dependencies
RUN uv venv && uv pip install -r pyproject.toml

# Copy application code
COPY app ./app
COPY alembic.ini .
COPY alembic ./alembic

ENV PATH="/app/.venv/bin:$PATH"
ENV PYTHONPATH=/app

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
