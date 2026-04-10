pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'jcpp-app:latest'
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/classmate58/jcpp.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    if (fileExists('Dockerfile')) {
                        sh "docker build -t ${env.DOCKER_IMAGE} ."
                    } else {
                        error "Dockerfile not found in repo"
                    }
                }
            }
        }

        stage('Run Container') {
            steps {
                sh "docker run --rm ${env.DOCKER_IMAGE}"
            }
        }
    }

    post {
        success {
            echo 'C++ Pipeline Success ✅'
        }
        failure {
            echo 'C++ Pipeline Failed ❌'
        }
    }
}
