pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build em container isolado') {
            steps {
                sh 'docker compose -f docker/compose.build.yml run --rm build'
            }
        }

        stage('Testes em outro container') {
            steps {
                sh 'docker compose -f docker/compose.test.yml run --rm test'
            }
            post {
                always {
                    junit allowEmptyResults: true, testResults: 'target/surefire-reports/*.xml'
                }
            }
        }
    }

    post {
        always {
            sh 'docker compose -f docker/compose.build.yml down --remove-orphans || true'
            sh 'docker compose -f docker/compose.test.yml down --remove-orphans || true'
        }
        success {
            echo 'Build e testes concluídos em containers diferentes.'
        }
        failure {
            echo 'Pipeline interrompido. Consulte a etapa que falhou no Console Output.'
        }
    }
}

