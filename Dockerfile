FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY requirements-lock.txt ./
RUN python -m pip install --no-cache-dir -r requirements-lock.txt
COPY backend ./backend
COPY migrations ./migrations
COPY pytest.ini ./pytest.ini
RUN useradd --system --uid 10001 --home /app opspilot && chown -R opspilot:opspilot /app
USER opspilot
EXPOSE 8000
CMD ["waitress-serve", "--listen=0.0.0.0:8000", "--call", "backend.app:create_app"]
