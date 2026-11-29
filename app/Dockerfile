#light weight python
FROM python:3.13-slim

#/app as the working directory inside the container
WORKDIR /app

#copy the application into the image
COPY logsum.py /app/logsum.py

#create a user
RUN useradd --create-home appuser \
    && mkdir -p /out \
    && chown appuser:appuser /out

#run the application
USER appuser

#executable
ENTRYPOINT ["python", "/app/logsum.py"]
