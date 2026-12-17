pipeline {
    agent any

    environment {
        IMAGE_NAME = 'gokulnath8877/pipeline-16'
        VERSION    = '1.0'
        DOCKERHUB  = credentials('dockerhub-creds')
    }

    stages {
        stage('Build') {
            steps { sh 'sh scripts/build.sh' }
        }
        stage('Push') {
            steps { sh 'sh scripts/push.sh' }
        }
    }
}