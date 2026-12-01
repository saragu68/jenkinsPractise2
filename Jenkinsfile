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
    }

    stages {

       stage('Verify Credentials') {
    steps {
        withCredentials([
            string(
                credentialsId: 'practice-token',
                variable: 'API_TOKEN'
            )
        ]) {
            sh '''
                set +x
                if [ -n "$API_TOKEN" ]; then
                    echo "Credentials loaded successfully"
                else
                    echo "Credentials missing"
                    exit 1
                fi
            '''
        }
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

    stage('Manual Approval') {
    when {
        expression {
            params.environment == 'prod'
        }
    }

    steps {
        input message: 'Approve production deployment?',
              ok: 'Approve'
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
