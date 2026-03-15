// ============================================================
// job2tp5v2 - Jenkins Pipeline Script (inline, 3 stages)
// Paste this directly into the "Pipeline Script" section of the job
// ============================================================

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

        stage('Publish Image') {
            steps {
                script {
                    docker.withRegistry('', registryCredential) {
                        dockerImage.push()
                        dockerImage.push("latest")
                    }
                }
            }
        }

    }
}
