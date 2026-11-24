FROM ubuntu:24.04

ARG STRATA_REF=v0.2.20

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV XDG_CONFIG_HOME=/state/config
ENV XDG_DATA_HOME=/state/data

RUN apt-get update && apt-get install -y --no-install-recommends \
    tini \
    ca-certificates \
    git \
    build-essential \
    cmake \
    ninja-build \
    python3 \
    python3-venv \
    python3-pip \
    libgomp1 \
    libatomic1 \
    libnuma1 \
    zlib1g \
    libdrm2 \
    libdrm-amdgpu1 \
    libelf1t64 \
    libtinfo6 \
    libpci3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

RUN git clone --depth 1 --branch "${STRATA_REF}" https://github.com/Niko1221/Strata.git strata

WORKDIR /opt/strata

RUN chmod +x setup.sh

EXPOSE 8080

ENTRYPOINT ["/usr/bin/tini", "--", "./setup.sh"]
