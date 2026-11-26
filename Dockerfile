FROM python:3.10-slim

RUN useradd -m -u 1000 user

WORKDIR /app

COPY --chown=user:user . .

# Install dependencies sebagai root agar gunicorn terdaftar di PATH global (/usr/local/bin)
RUN pip install --no-cache-dir --upgrade pip && \
    (pip install --no-cache-dir -r requirements.txt || pip install flask gunicorn)

# Beralih ke user non-root setelah instalasi selesai
USER user

ENV PATH="/home/user/.local/bin:${PATH}"



CMD gunicorn app:app --bind 0.0.0.0:$PORT --workers 2 --threads 4 --timeout 120
