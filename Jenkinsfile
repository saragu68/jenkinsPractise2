pipeline {
    agent any

    parameters {
        choice(
            name: 'environment',
            choices: ['dev', 'sit', 'prod'],
            description: 'Select environment'
        )

        string(
            name: 'VERSION',
            defaultValue: '1.0',
            description: 'Application version'
        )

         booleanParam(
            name: 'RUN_TESTS',
            defaultValue: true,
            description: 'Run automated tests?'
        )
    }

    environment {
        APP_NAME = 'roboshop'
        AWS_REGION = 'us-east-1'
        API_TOKEN = credentials('practice-token')
    }

    

    stages {


        stage('verify credentials')
    {
        steps {
            sh'''
            set +x
            if [ -n "$env.API_TOKEN" ]; then
            echo "creds loaded"
            else 
            echo "!!! NNoooo creds found"
            exit 1
          fi 
         '''
        }
    }
        stage('Build') {
            steps {
                echo "Application:${env.APP_NAME}"
                echo "Environment:${params.environment}"
                echo "Region: ${env.AWS_REGION}"
                 echo "Version: ${params.VERSION}"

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
