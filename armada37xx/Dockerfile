# This Dockerfile generates the docker image that gets used by Gitlab CI
# To build it for arm64 and amd64 (YYYYMMDD.HHMM is the current date and time in UTC):
#   docker buildx create --use
#   docker buildx build --platform linux/amd64,linux/arm64/v8 \
#       -t registry.gitlab.com/buildroot.org/buildroot/base:YYYYMMDD.HHMM \
#       --push support/docker

# We use a specific tag for the base image *and* the corresponding date
# for the repository., so do not forget to update the apt-sources.list
# file that is shipped next to this Dockerfile.
#FROM debian:bookworm-20250203
#
# for Nerces v1.12.0
FROM elixir:1.19.1-otp-28

LABEL maintainer="Buildroot mailing list <buildroot@buildroot.org>" \
      vendor="Buildroot" \
description="Container with everything needed to run Buildroot"

# Architecture to build for
ARG TARGETPLATFORM

# We need tar >= 1.35
ARG TAR_VERSION="1.35"

ARG USERNAME=br-user
ARG PASSWORD=br-user

# Setup environment
ENV DEBIAN_FRONTEND=noninteractive


RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bc \
        build-essential \
        ca-certificates \
        cmake \
        cpio \
        curl \
        cvs \
        file \
        g++ \
        git \
        libncurses5-dev \
        locales \
        openssh-server \
        python3 \
        python3-magic \
        python3-nose2 \
        python3-pexpect \
        python3-pytest \
        rsync \
        shellcheck \
        subversion \
        unzip \
        libssl-dev \
        wget \
        sudo \
        less \
        && \
    apt-get -y autoremove && \
    apt-get -y clean

#
# Build host-tar
RUN curl -sfL https://ftpmirror.gnu.org/tar/tar-${TAR_VERSION}.tar.xz | \
    tar -Jx -C /tmp && \
    cd /tmp/tar-${TAR_VERSION} && \
    FORCE_UNSAFE_CONFIGURE=1 ./configure \
        --disable-year2038 && \
    make && \
    make install && \
    rm -rf /tmp/tar-${TAR_VERSION}

# To be able to generate a toolchain with locales, enable one UTF-8 locale
RUN sed -i 's/# \(en_US.UTF-8\)/\1/' /etc/locale.gen && \
    /usr/sbin/locale-gen

RUN useradd -u 1000 -ms /bin/bash br-user && \
    chown -R br-user:br-user /home/br-user && \
    /bin/echo $USERNAME:$PASSWORD | chpasswd && \
    /bin/echo "$USERNAME   ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER br-user
WORKDIR /home/br-user
RUN mix local.hex --force && mix local.rebar --force && mix archive.install hex nerves_bootstrap

ENV HOME=/home/br-user
ENV LC_ALL=en_US.UTF-8

