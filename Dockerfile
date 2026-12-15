FROM python:3.12-slim
WORKDIR /app
COPY assistant_server.py /app/
RUN useradd --uid 10001 --no-create-home assistant
USER 10001
ENV PORT=8080 PYTHONUNBUFFERED=1
EXPOSE 8080
CMD ["python", "assistant_server.py"]
