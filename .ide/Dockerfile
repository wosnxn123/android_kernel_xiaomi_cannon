FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git curl wget rsync unzip zip xz-utils tar \
    build-essential bc bison flex make ccache \
    libssl-dev libelf-dev libncurses-dev \
    python3 python-is-python3 \
    device-tree-compiler \
    ca-certificates file perl \
    && rm -rf /var/lib/apt/lists/*
