FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY app/analyze.py /app/analyze.py
COPY data/access.log /app/access.log

RUN chmod +x /app/analyze.py

CMD ["/bin/bash"]