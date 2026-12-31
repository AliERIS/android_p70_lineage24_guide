FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bc \
    bison \
    build-essential \
    ca-certificates \
    ccache \
    cpio \
    curl \
    erofs-utils \
    file \
    flex \
    fontconfig \
    g++-multilib \
    gcc-multilib \
    git \
    git-lfs \
    gnupg \
    gperf \
    imagemagick \
    kmod \
    lib32ncurses5-dev \
    lib32readline-dev \
    lib32z1-dev \
    libdw-dev \
    libelf-dev \
    libgnutls28-dev \
    libncurses5 \
    libncurses5-dev \
    libsdl1.2-dev \
    libssl-dev \
    libxml2 \
    libxml2-utils \
    lz4 \
    lzop \
    openjdk-11-jdk \
    patch \
    pngcrush \
    protobuf-compiler \
    python-is-python3 \
    python2 \
    python3 \
    python3-protobuf \
    rsync \
    schedtool \
    squashfs-tools \
    unzip \
    wget \
    xsltproc \
    xxd \
    zip \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

ENV USE_CCACHE=1
ENV CCACHE_DIR=/ccache
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

WORKDIR /los24
