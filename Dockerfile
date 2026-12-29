FROM python:3.12-slim
WORKDIR /app
COPY scripts/hello.py .
CMD ["python", "hello.py"]
