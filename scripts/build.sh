set -e
BRANCH=$(echo $BRANCH_NAME | tr '/' '-')
echo "Branch: $BRANCH"
docker build -t $IMAGE_NAME:$BRANCH-$VERSION.$BUILD_NUMBER .

if [ "$BRANCH_NAME" = "main" ]; then
    docker tag $IMAGE_NAME:$BRANCH-$VERSION.$BUILD_NUMBER $IMAGE_NAME:latest
elif [ "$BRANCH_NAME" = "dev" ]; then
    docker tag $IMAGE_NAME:$BRANCH-$VERSION.$BUILD_NUMBER $IMAGE_NAME:dev-latest
fi