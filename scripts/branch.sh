if [ "$BRANCH_NAME" = "main" ]; then
    echo ">>> MAIN branch: production build"
    docker tag $IMAGE_NAME:main-$VERSION.$BUILD_NUMBER $IMAGE_NAME:latest

elif [ "$BRANCH_NAME" = "dev" ]; then
    echo ">>> DEV branch: testing build"
    docker tag $IMAGE_NAME:dev-$VERSION.$BUILD_NUMBER $IMAGE_NAME:dev-latest

else
    echo ">>> OTHER branch ($BRANCH_NAME): feature build"
fi