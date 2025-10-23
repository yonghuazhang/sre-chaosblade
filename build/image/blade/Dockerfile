FROM jfrog.gopayinc.com.cn/registry/sre/ubuntu/ubuntu_chaos:v0.0.1
LABEL maintainer="yonghzhang"
#WORKDIR ${CHAOSBLADE_HOME}
COPY target/chaosblade-*/lib/sandbox /opt/sandbox
RUN apt-get update
RUN apt-get install -y openjdk-17-jdk
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV PATH=$JAVA_HOME/bin:$PATH

WORKDIR /opt/sandbox
#ENV PATH ${CHAOSBLADE_HOME}:${PATH}
CMD ["sh", "-c", "tail -f /dev/null"]
