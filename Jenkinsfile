pipeline{
    agent any
      triggers {
        githubPush()            // start when GitHub sends a push event
    }
    
    environment {
        IMAGE_NAME='gokulnath8877/pipeline-16'
        DOCKERHUB=credentials('dockerhub-creds')
    }
    stages {
        stage('Checkout'){
            steps {
                checkout scm
            }
        }
       stage('Build images'){
        steps{
            sh 'docker build -t $IMAGE_NAME:$BUILD_NUMBER -t $IMAGE_NAME:latest .'
        }
       }
       stage('Login'){
        steps{
            sh 'echo "$DOCKERHUB_PSW" | docker login -u "$DOCKERHUB_USR" --password-stdin'
        }
       }
       stage('Push'){
        steps{
            sh 'docker push $IMAGE_NAME:$BUILD_NUMBER'
            sh 'docker push $IMAGE_NAME:latest'
        }
       }
    }
    post{
        always {sh 'docker logout'}
        success {echo 'Images pushed sucessfully'}
        failure {echo 'Build failed , check the console output'}
    }
}