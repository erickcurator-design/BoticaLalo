FROM eclipse-temurin:11-jdk

ENV GLASSFISH_VERSION=6.2.5
ENV GLASSFISH_HOME=/opt/glassfish6

RUN apt-get update && apt-get install -y unzip wget && \
    wget https://download.eclipse.org/ee4j/glassfish/glassfish-${GLASSFISH_VERSION}.zip -O /tmp/glassfish.zip && \
    unzip /tmp/glassfish.zip -d /opt && \
    rm /tmp/glassfish.zip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

COPY lalos.war ${GLASSFISH_HOME}/glassfish/domains/domain1/autodeploy/ROOT.war

EXPOSE 8080

CMD ${GLASSFISH_HOME}/bin/asadmin start-domain -v
