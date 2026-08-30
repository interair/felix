# Cloud Agent base image for Apache Felix (vintage OSGi codebase).
#
# The Felix framework module compiles with `-target jsr14` / `-source 1.3-1.5`,
# targets that only exist in JDK 7 and earlier. JDK 8+ rejects them, so a JDK 7
# is required to build. A modern JDK (8) is used to *run* the produced felix.jar.
# Maven 3.6.3 is used because it still launches on JDK 7 (3.8.x needs JDK 8).
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        ant \
        openjdk-8-jdk \
    && rm -rf /var/lib/apt/lists/*

# JDK 7 – needed to compile Felix's jsr14/1.3/1.5 bytecode targets.
RUN curl -fsSL -o /tmp/zulu7.tar.gz \
        https://cdn.azul.com/zulu/bin/zulu7.56.0.11-ca-jdk7.0.352-linux_x64.tar.gz \
    && mkdir -p /opt/jdk7 \
    && tar -xzf /tmp/zulu7.tar.gz -C /opt/jdk7 --strip-components=1 \
    && rm -f /tmp/zulu7.tar.gz

# Maven 3.6.3 – last line that still runs on JDK 7 (apt's 3.8.x requires JDK 8).
RUN curl -fsSL -o /tmp/maven.tar.gz \
        https://archive.apache.org/dist/maven/maven-3/3.6.3/binaries/apache-maven-3.6.3-bin.tar.gz \
    && tar -xzf /tmp/maven.tar.gz -C /opt \
    && rm -f /tmp/maven.tar.gz

# JAVA_HOME points at JDK 8 for running Felix; JDK7_HOME is used for compilation.
ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64 \
    JDK7_HOME=/opt/jdk7 \
    M2_HOME=/opt/apache-maven-3.6.3
ENV PATH=$M2_HOME/bin:$JAVA_HOME/bin:$PATH
