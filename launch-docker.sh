
BAMBU_DIR=$(realpath "PandA-bambu")

docker run -it -u $(id -u):$(id -g) \
  -w "/home/ubuntu/bambu" \
  -v "$BAMBU_DIR:/home/ubuntu/bambu" \
  -v "./_build-bambu.sh:/home/ubuntu/bambu/build-bambu.sh" \
  bambu-image /bin/bash
