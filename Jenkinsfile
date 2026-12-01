pipeline {
    agent any

    environment {
        APP_NAME = 'roboshop'
        ENVIRONMENT = 'dev'
        AWS_REGION = 'us-east-1'
    }

    stages {
        stage('Build') {
            steps {
                echo "${APP_NAME}"
                echo "${ENVIRONMENT}"
                echo "${'us-east-1'}"
                echo 'Building the application...'
                sh 'ls -la'
                // Replace with your build command, e.g.:
                // sh 'mvn clean package' or 'npm install'
            }
        }

        stage('Test') {
            steps {
                echo 'Running automated tests...'
                // Replace with your test command, e.g.:
                // sh 'mvn test' or 'pytest' or 'npm test'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying application...'
                // Replace with your deployment step, e.g.:
                // sh './deploy.sh'
            }
        }
    }

    post {
        success {
            echo 'Pipeline finished successfully!'
        }
        failure {
            echo 'Pipeline failed—check the stage logs above.'
        }
    }
}
