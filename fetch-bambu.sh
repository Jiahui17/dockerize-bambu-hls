set -e
BAMBU_DIR=$(realpath ./PandA-bambu)
TARGET_COMMIT=c2ba6936ca2ed63137095fea0b630a1c66e20e63
if [ ! -d $BAMBU_DIR ]; then
  git clone --depth 1 git@github.com:ferrandi/PandA-bambu.git $BAMBU_DIR
fi
cd $BAMBU_DIR

git fetch "c2ba6936ca2ed63137095fea0b630a1c66e20e63"
git checkout "c2ba6936ca2ed63137095fea0b630a1c66e20e63"
git submodule init
git submodule update
