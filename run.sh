#!/bin/bash

# Spring Boot Webhook Application Runner
# This script runs the JAR file with the correct Java path

echo "Starting Spring Boot Webhook Application..."
echo "=========================================="

# Use the Homebrew Java installation
JAVA_HOME="/opt/homebrew/Cellar/openjdk/24.0.2/libexec/openjdk.jdk/Contents/Home"
JAVA_BIN="$JAVA_HOME/bin/java"
JAR_FILE="target/webhookapp-0.0.1-SNAPSHOT.jar"

# Check if JAR file exists
if [ ! -f "$JAR_FILE" ]; then
    echo "Error: JAR file not found. Please build the project first with: mvn clean package"
    exit 1
fi

# Run the application
echo "Running: $JAVA_BIN -jar $JAR_FILE"
echo "=========================================="
$JAVA_BIN -jar $JAR_FILE
