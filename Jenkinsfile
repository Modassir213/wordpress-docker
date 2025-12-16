pipeline {
    agent any

    environment {
        IMAGE_NAME = "modassirkhan/wordpress-site"
        DOCKERHUB_CRED = "dockerhub-creds"
    }

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/your-org/wordpress-docker.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh """
                docker build -t $IMAGE_NAME:latest .
                """
            }
        }

        stage('Push Image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: DOCKERHUB_CRED,
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {
                    sh """
                    echo $PASS | docker login -u $USER --password-stdin
                    docker push $IMAGE_NAME:latest
                    """
                }
            }
        }

        stage('Deploy DEV') {
            steps {
                sh """
                cd deploy
                ./dev-deploy.sh
                """
            }
        }
    }
}
