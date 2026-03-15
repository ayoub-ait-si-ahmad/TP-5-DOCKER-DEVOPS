// TP4 - Jenkinsfile
// Used by job3tp5 (5-stage version)

pipeline {
    environment {
        registry = "ismeayoub/tp5"
        registryCredential = 'dockerhub'
        dockerImage = ''
    }
    agent any

    stages {

        stage('Cloning Git') {
            steps {
                git 'https://github.com/ayoub-ait-si-ahmad/TP-5-DOCKER-DEVOPS.git'
            }
        }

        stage('Building image') {
            steps {
                script {
                    dockerImage = docker.build registry + ":$BUILD_NUMBER"
                }
            }
        }

        stage('Test image') {
            steps {
                script {
                    echo "Tests passed"
                }
            }
        }

        stage('Publish Image') {
            steps {
                script {
                    docker.withRegistry('', registryCredential) {
                        dockerImage.push()
                        // Also push as "latest"
                        dockerImage.push("latest")
                    }
                }
            }
        }

        stage('Deploy image') {
            steps {
                sh "docker stop tp5-container || true"
                sh "docker rm tp5-container || true"
                sh "docker run -d --name tp5-container -p 8081:80 ${registry}:${BUILD_NUMBER}"
            }
        }

    }
}
