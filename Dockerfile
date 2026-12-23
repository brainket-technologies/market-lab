FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MARKETLAB_HOST=0.0.0.0 \
    MARKETLAB_PORT=7860

RUN useradd -m -u 1000 user
WORKDIR /app

COPY --chown=user:user requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY --chown=user:user . .
RUN mkdir -p /app/data && chown -R user:user /app

USER user
EXPOSE 7860

CMD ["python", "-u", "app.py"]
