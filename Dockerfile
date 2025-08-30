# Base image
FROM python:3.12.11-alpine3.22

# Install system dependencies for building packages
RUN apk add --no-cache gcc musl-dev libffi-dev

# Install Poetry
ENV POETRY_VERSION=1.8.3
RUN pip install --no-cache-dir "poetry==$POETRY_VERSION"

# Set working directory
WORKDIR /workspace

# Copy only pyproject.toml/poetry.lock first (for caching)
COPY pyproject.toml poetry.lock* ./

# Install project dependencies
RUN poetry install --no-root || true

# # Add FastAPI and Uvicorn explicitly (if not in pyproject yet)
# RUN poetry add "fastapi[standard]" "uvicorn"

# # Ensure Poetry’s venv is inside container (not host)
# ENV POETRY_VIRTUALENVS_IN_PROJECT=true
# ENV PATH="/workspace/.venv/bin:$PATH"
