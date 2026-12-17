set -e
BRANCH=$(echo $BRANCH_NAME | tr '/' '-')
echo "Branch: $BRANCH"
docker build -t $IMAGE_NAME:$BRANCH-$VERSION.$BUILD_NUMBER .