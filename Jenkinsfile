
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
                echo "Application: ${env.APP_NAME}"
                echo "Environment: ${params.environment}"
                echo "Region: ${env.AWS_REGION}"
                echo "Version: ${params.VERSION}"

                echo 'Building the application...'
                sh 'ls -la'
            }
        }

        stage('Test') {
            when {
                expression {
                    params.RUN_TESTS
                }
            }
            steps {
                echo 'Running automated tests...'
            }
        }

        stage('Manual Approval') {
            when {
                expression {
                    params.environment == 'prod'
                }
            }
            steps {
                timeout(time: 1, unit: 'MINUTES') {
                    input message: 'Approve production deployment?',
                          ok: 'Approve'
                }
            }
        }

        stage('Deploy') {
            steps {
                echo "Deploying application to ${params.environment}"
            }
        }
    }

    post {
        always {
            echo 'Pipeline execution completed'
        }

        success {
            echo 'Pipeline finished successfully!'
        }

        failure {
            echo 'Pipeline failed - check the logs'
        }

        aborted {
            echo 'Pipeline was aborted'
        }

        unstable {
            echo 'Pipeline is unstable'
        }

        cleanup {
            echo 'Performing cleanup activities'
        }
    }
}
