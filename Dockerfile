FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    openjdk-8-jdk \
    wget \
    curl \
    vim \
    netcat \
    && rm -rf /var/lib/apt/lists/*

ENV HADOOP_VERSION=3.3.6
ENV HADOOP_HOME=/opt/hadoop
ENV HADOOP_CONF_DIR=${HADOOP_HOME}/etc/hadoop

RUN wget https://archive.apache.org/dist/hadoop/common/hadoop-${HADOOP_VERSION}/hadoop-${HADOOP_VERSION}.tar.gz \
    && tar -xzf hadoop-${HADOOP_VERSION}.tar.gz -C /opt \
    && mv /opt/hadoop-${HADOOP_VERSION} ${HADOOP_HOME} \
    && rm hadoop-${HADOOP_VERSION}.tar.gz

ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV PATH=$PATH:${HADOOP_HOME}/bin:${HADOOP_HOME}/sbin

RUN echo "<?xml version=\"1.0\"?><configuration><property><name>fs.defaultFS</name><value>hdfs://192.168.34.2:8020</value></property></configuration>" > ${HADOOP_CONF_DIR}/core-site.xml && \
    echo "<?xml version=\"1.0\"?><configuration><property><name>yarn.resourcemanager.address</name><value>192.168.34.2:8032</value></property></configuration>" > ${HADOOP_CONF_DIR}/yarn-site.xml

COPY run_tasks.sh /usr/local/bin/run_tasks.sh
RUN chmod +x /usr/local/bin/run_tasks.sh

ENTRYPOINT ["/usr/local/bin/run_tasks.sh"]