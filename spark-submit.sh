#!/bin/bash

# Try to auto-detect Spark home
if [ -z "$SPARK_HOME" ]; then
  # Check common installation locations
  if [ -f "/usr/local/bin/spark-submit" ]; then
    export SPARK_HOME="/usr/local"
  elif [ -f "/opt/spark/bin/spark-submit" ]; then
    export SPARK_HOME="/opt/spark"
  elif [ -f "$HOME/spark/bin/spark-submit" ]; then
    export SPARK_HOME="$HOME/spark"
  else
    echo "Spark not found. Please install Spark or set SPARK_HOME manually"
    exit 1
  fi
fi

# Verify Spark installation
if [ ! -f "$SPARK_HOME/bin/spark-submit" ]; then
  echo "Error: spark-submit not found at $SPARK_HOME/bin/spark-submit"
  echo "Spark might be installed in a different location"
  echo "Found these possible spark-submit locations:"
  find /usr /opt ~ -name spark-submit 2>/dev/null || echo "None found"
  exit 1
fi

# Rest of your script remains the same...
EKS_ENDPOINT="28691A0230A3F40995B3BD127DDCFDD2.gr7.us-east-1.eks.amazonaws.com"
DOCKER_IMAGE="891376921217.dkr.ecr.us-east-1.amazonaws.com/spark-s3-job"

"$SPARK_HOME/bin/spark-submit" \
  --master "k8s://https://$EKS_ENDPOINT" \
  # ... rest of your original command ...