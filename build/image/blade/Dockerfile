FROM jfrog.gopayinc.com.cn/registry/sre/ubuntu/ubuntu_chaos:v0.0.1
LABEL maintainer="yonghzhang"

ARG BLADE_VERSION=0.0.1

ENV CHAOSBLADE_HOME /opt/chaosblade
WORKDIR ${CHAOSBLADE_HOME}

COPY target/chaosblade-${BLADE_VERSION} ${CHAOSBLADE_HOME}
ENV PATH ${CHAOSBLADE_HOME}:${PATH}
CMD ["sh", "-c", "tail -f /dev/null"]
