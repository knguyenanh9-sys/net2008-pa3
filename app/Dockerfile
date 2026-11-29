FROM python:3.13
WORKDIR /app
RUN useradd --system --create-home --shell /usr/sbin/nologin appuser
RUN mkdir -p /out
RUN chown -R appuser:appuser /app /out
COPY logsum.py /app/logsum.py
USER appuser
ENTRYPOINT ["python", "/app/logsum.py"]
