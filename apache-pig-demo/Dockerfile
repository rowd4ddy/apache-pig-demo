# =============================================================
# Dockerfile — Apache Pig 0.17.0 on Java 11
# Built from the official Eclipse Temurin JDK 11 image and the
# real Apache Pig release from archive.apache.org.
# =============================================================
FROM eclipse-temurin:11-jdk

ENV PIG_VERSION=0.17.0
ENV PIG_HOME=/opt/pig
ENV PATH=$PATH:$PIG_HOME/bin

# Download and install Apache Pig from the official Apache archive
RUN apt-get update && apt-get install -y --no-install-recommends wget \
    && wget -q https://archive.apache.org/dist/pig/pig-${PIG_VERSION}/pig-${PIG_VERSION}.tar.gz \
    && tar -xzf pig-${PIG_VERSION}.tar.gz \
    && mv pig-${PIG_VERSION} ${PIG_HOME} \
    && rm pig-${PIG_VERSION}.tar.gz \
    && apt-get purge -y wget && apt-get autoremove -y && rm -rf /var/lib/apt/lists/*

WORKDIR /project

CMD ["bash"]
