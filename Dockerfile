# The Dockerfile for building the latest Dynamatic
# 
# Usage:
#
# 1. Creating a docker image:
# 
# ```bash 
# $ docker build -t bambu-image . --build-arg UID=$(id -u) --build-arg GID=$(id -g)
# ```
#
# 2. Running the docker image: 
#
# ```bash 
# $ docker run -it -u $(id -u):$(id -g) -v "$(pwd):/home/ubuntu/bambu" -w "/home/ubuntu/bambu" bambu-image /bin/bash
# ```
# 
# Remarks:
#   1. We run the container under the same UID and GID as your user is so that
#   any files created by the container in the host file system will be owned by
#   you. Take for instance this command, that creates a file called test.txt in
#   the current directory on the host
#
#   2. We mount the current directory inside the container: since the memory
#   state of the container is volatile, this guarantees that the changes we did
#   outside does not get lost.


# [START Installing the dependency]
FROM ubuntu:18.04 as base

ARG UID=1000
ARG GID=1000
ARG UNAME=ubuntu

ENV DEBIAN_FRONTEND=noninteractive
RUN \
  apt-get -y update && \
  apt-get -y upgrade

# Dependencies of Dynamatic
RUN \
  apt-get -y update && \
  apt-get -y upgrade && \
  apt-get install -y \
  --option APT::Immediate-Configure=false \
  sudo vim clang lld ccache cmake wget \
  ninja-build python3 graphviz git curl \
  gzip libreadline-dev \
  libboost-all-dev pkg-config python3-venv

# Dependencies of Bambu HLS
RUN \
  apt-get install -y autoconf autoconf-archive automake libtool g++ gcc-4.8 \
  g++-4.8 gcc-5 g++-5 gcc-6 g++-6 gcc-7 g++-7 gcc-8 g++-8 gcc-4.8-plugin-dev \
  gcc-5-plugin-dev gcc-6-plugin-dev gcc-7-plugin-dev  gcc-8-plugin-dev \
  gcc-4.8-multilib gcc-5-multilib gcc-6-multilib gcc-7-multilib gcc-8-multilib \
  g++-4.8-multilib g++-5-multilib g++-6-multilib g++-7-multilib g++-8-multilib \
  gfortran-4.8 gfortran-4.8-multilib gfortran-5 gfortran-5-multilib gfortran-6 \
  gfortran-6-multilib gfortran-7 gfortran-7-multilib gfortran-8 \
  gfortran-8-multilib clang-4.0 libclang-4.0-dev libclang-6.0-dev clang-6.0 \
  libclang-6.0-dev clang-7 libclang-7-dev libbdd-dev libboost-all-dev \
  libmpc-dev libmpfr-dev libxml2-dev liblzma-dev libmpfi-dev zlib1g-dev \
  libicu-dev bison doxygen flex graphviz iverilog verilator make \
  libsuitesparse-dev libglpk-dev
# [END Installing the dependency]

RUN groupadd -g $GID -o $UNAME
RUN useradd -m -u $UID -g $GID -o -s /bin/bash $UNAME

# The user does not need a password to run sudo
RUN echo "ubuntu ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER ubuntu
