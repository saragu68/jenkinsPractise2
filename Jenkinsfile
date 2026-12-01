pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building application'
                sh 'hostname'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing application'
                sh 'whoami'
                sh 'pwd'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying application'
                sh 'df -h'
            }
        }
    }
}