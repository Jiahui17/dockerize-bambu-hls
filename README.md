# Docker Environment for the Bambu HLS Tool

This repo sets up a Docker environment (based on Ubuntu 18) for the Bambu HLS
tool. Specifically:

- To allow any modications to the source code to retain after we powered off
  the container, we amount Bambu inside the container instead of cloning it
  inside.
- Some utility scripts are also mounted (`_build-bambu.sh`).


## Usage:

Run the following two scripts to set up the environment:
```sh
# Builds the docker environment
bash build-docker.sh 
# This script clones Bambu from GitHub, checks out a specific commit, and
clones all the submodule.
bash fetch-bambu.sh 
```

Launch the Docker container:
```sh
bash launch-docker.sh
```

Build Bambu with the environment in the container:
```
bash build-bambu.sh
```
