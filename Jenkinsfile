pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 15, unit: 'MINUTES')
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate') {
            steps {
                sh '''
                    bash -n scripts/scan-staged.sh
                    bash -n scripts/scan-history.sh
                    bash -n hooks/pre-commit
                '''
            }
        }

        stage('Source Security') {
            steps {
                sh 'bash scripts/scan-staged.sh'
            }
        }

        stage('Git History Security') {
            steps {
                sh 'bash scripts/scan-history.sh'
            }
        }

        stage('Release Eligibility') {
            steps {
                echo 'PASS: Configured secret security gates passed.'
            }
        }
    }

    post {
        success {
            echo 'SecretVault Guard CI passed.'
        }

        failure {
            echo 'Release blocked by security verification.'
        }
    }
}
