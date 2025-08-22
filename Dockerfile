FROM bitnami/spark:3.5.1
USER root

RUN mkdir -p /tmp/.ivy2 && chmod 777 /tmp/.ivy2

ENV HOME=/tmp
ENV SPARK_JARS_IVY=/tmp/.ivy2

COPY jars/SparkS3CSVFilter-assembly-0.1.jar /opt/bitnami/spark/app/
