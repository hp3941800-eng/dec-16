set -e
echo "Branch: $BRANCH_NAME"
docker build -t $IMAGE_NAME:$VERSION.$BUILD_NUMBER .
