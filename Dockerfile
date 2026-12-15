# OTP 1.5 runs on Java 8. The digest pins the content of the tag.
FROM eclipse-temurin:8-jre-noble@sha256:9fc0cef2c1bdd270a38acac353352829e908c4b23d6296da9989b07235646dd4

# The Ubuntu base lags the package repository of Ubuntu: take every fixed package.
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_OPTS="-Xms2G -Xmx8G -XX:+UseG1GC"
ENV ROUTER="default"
ENV ROUTER_ALT=""

WORKDIR /opt/otp

# Download OTP
RUN wget https://repo1.maven.org/maven2/org/opentripplanner/otp/1.5.0/otp-1.5.0-shaded.jar -O otp.jar

# Copy entrypoint script
COPY entrypoint.sh /opt/otp/
RUN chmod +x entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["./entrypoint.sh"]
