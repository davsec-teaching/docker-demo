# Usethe Ubuntu base image
FROM ubuntu:25.04

# Set the working directory
WORKDIR /app

ENV DEBIAN_FRONTEND=noninteractive
# Install required dependencies: OpenJDK, Maven, Git
RUN apt-get update && apt-get install -y \
    openjdk-21-jdk \
    maven \
    git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set JAVA_HOME environment variable
ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH="$JAVA_HOME/bin:$PATH"

# Clone the Java application repository
RUN git clone https://github.com/davsec-teaching/junit_demo.git . 

# Build the application using Maven
RUN mvn clean package

RUN mvn clean test surefire-report:report
# Define the command to run the application
CMD ["bash"]
