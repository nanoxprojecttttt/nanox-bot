# نسخه‌ی ساده: کد داخل app.zip است و هنگام ساخت باز می‌شود.
FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1 \
    DATA_DIR=/app/data PORT=10000 TZ=Asia/Tehran
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg libraqm0 libfribidi0 libharfbuzz0b tzdata \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY app.zip /tmp/app.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/app.zip').extractall('/app')" && rm /tmp/app.zip \
    && pip install -r requirements.txt && mkdir -p /app/data
EXPOSE 10000
CMD ["python", "-m", "bot.main"]
