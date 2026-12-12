
pipeline {
    agent any

    parameters {
        string(
            name: 'GREETING',
            defaultValue: 'Hello Jenkins!',
            description: 'Enter a greeting message'
        )

        choice(
            name: 'BRANCH',
            choices: ['main', 'develop', 'test'],
            description: 'Select a branch'
        )

        booleanParam(
            name: 'DEPLOY',
            defaultValue: false,
            description: 'Enable or disable deployment'
        )
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Cloning TimeRiddle repository...'

                git branch: "${params.BRANCH}",
                    url: 'https://github.com/PeterPorzuczek/TimeRiddle.git'
            }
        }

        stage('Build') {
            steps {
                echo 'Building application...'
                bat 'echo Build successful!'
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                bat 'echo Tests passed!'
            }
        }

        stage('Example') {
            steps {
                echo "GREETING: ${params.GREETING}"
                echo "BRANCH: ${params.BRANCH}"
                echo "DEPLOY: ${params.DEPLOY}"
            }
        }

        stage('Deploy') {
            when {
                expression {
                    return params.DEPLOY == true
                }
            }
            steps {
                echo 'Deploying application...'
                bat 'echo Deployment successful!'
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
        always {
            echo 'Pipeline finished.'
        }
    }
}
