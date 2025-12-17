pipeline {
    agent any

    environment {
        IMAGE_NAME = "modassir213/wordpress-site"
        DOCKERHUB_CRED = "dockerhub-creds"
    }

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'main',
                url: 'https://github.com/Modassir213/wordpress-docker.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                docker build -t $IMAGE_NAME:latest .
                docker tag $IMAGE_NAME:latest $IMAGE_NAME:staging
                '''
            }
        }

        stage('Push Image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: DOCKERHUB_CRED,
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {
                    sh '''
                    echo $PASS | docker login -u $USER --password-stdin
                    docker push $IMAGE_NAME:latest
                    docker push $IMAGE_NAME:staging
                    '''
                }
            }
        }

        stage('Deploy DEV') {
            steps {
                sh '''
                cd deploy
                ./dev-deploy.sh
                '''
            }
        }

        stage('Deploy STAGING') {
            steps {
                sh '''
                cd deploy
                ./staging-deploy.sh
                '''
            }
        }
    }
}
