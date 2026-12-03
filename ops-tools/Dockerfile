# ---- build stage ----
FROM python:3.13-slim AS build
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN pip install --no-cache-dir uv && uv sync --frozen --no-dev --no-install-project
COPY thali_check.py ./

# ---- runtime stage ----
FROM python:3.13-slim
RUN useradd --uid 10001 thali
WORKDIR /app
COPY --from=build /app /app
USER thali
EXPOSE 8000
CMD ["python3", "thali_check.py"]