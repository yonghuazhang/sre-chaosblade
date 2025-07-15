FROM jfrog.gopayinc.com.cn/registry/sre/ubuntu/ubuntu_java17_go:v0.0.2 AS builder
LABEL maintainer="yonghzhang"

ARG BLADE_VERSION=1.7.6

ENV CC /usr/local/musl/bin/musl-gcc
ENV GOOS linux
ENV BLADE_BUILD_PATH /tmp/chaosblade
ENV GOPROXY=https://jfrog.gopayinc.com.cn/artifactory/goproxy,direct

# Print go version
RUN ${CC} --version
RUN go version

# Build blade
COPY . ${BLADE_BUILD_PATH}
WORKDIR ${BLADE_BUILD_PATH}
RUN make clean && \
  go mod vendor && \
  env GO111MODULE=on GO15VENDOREXPERIMENT=1 make && \
     mv -f ${BLADE_BUILD_PATH}/target/chaosblade-${BLADE_VERSION} /usr/local/chaosblade

# Stage2
FROM jfrog.gopayinc.com.cn/registry/sre/ubuntu/ubuntu_chaos:v0.0.1

ENV CHAOSBLADE_HOME /usr/local/chaosblade
COPY --from=builder ${CHAOSBLADE_HOME} ${CHAOSBLADE_HOME}

WORKDIR ${CHAOSBLADE_HOME}
ENV PATH ${CHAOSBLADE_HOME}:${PATH}

CMD ["blade"]
