FROM eclipse-temurin:17-jdk-noble

COPY --from=ghcr.io/astral-sh/uv:0.12 /uv /uvx /bin/

WORKDIR /app

COPY Pyspark/ ./Pyspark/

COPY pyproject.toml uv.lock .python-version ./
RUN uv sync --frozen --no-install-project

COPY README.md ./
COPY src ./src
RUN uv sync --frozen

CMD ["uv", "run", "--no-sync", "pytest", "Pyspark"]