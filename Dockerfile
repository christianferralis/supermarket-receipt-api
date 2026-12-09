FROM python:3.13-slim
WORKDIR /app
COPY --from=ghcr.io/astral-sh/uv:0.13.6 /uv /uvx /bin/
COPY pyproject.toml uv.lock .
RUN uv sync --locked --no-dev --no-install-project
COPY src src
RUN uv sync --locked --no-dev
ENV PATH="/app/.venv/bin:$PATH"
ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION
CMD ["uvicorn", "supermarket_receipt_api.main:app", "--host", "0.0.0.0", "--port", "8000"]