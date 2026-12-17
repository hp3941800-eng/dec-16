set -e
BRANCH=$(echo $BRANCH_NAME | tr '/' '-')
echo "$DOCKERHUB_PSW" | docker login -u "$DOCKERHUB_USR" --password-stdin
docker push $IMAGE_NAME:$BRANCH-$VERSION.$BUILD_NUMBER

if [ "$BRANCH_NAME" = "main" ]; then
    docker push $IMAGE_NAME:latest
elif [ "$BRANCH_NAME" = "dev" ]; then
    docker push $IMAGE_NAME:dev-latest
fi

docker logout