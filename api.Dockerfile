FROM python:3.12-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PYTHONPATH=/app/apps/api
COPY source.tar.gz /tmp/source.tar.gz
RUN tar -xzf /tmp/source.tar.gz -C /app && rm /tmp/source.tar.gz
RUN pip install --no-cache-dir . pytest pytest-cov
RUN APP_ENV=test DATABASE_URL=sqlite:// CHEAPSHARK_ENABLED=false pytest -q
RUN useradd --uid 10001 --create-home app && chown -R app:app /app
USER app
EXPOSE 8000
CMD ["sh", "-c", "uvicorn dealwatch.main:app --host 0.0.0.0 --port ${PORT:-8000} --no-proxy-headers"]
