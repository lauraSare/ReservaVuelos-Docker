pipeline {
    agent any
    tools { nodejs 'Node24' }
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Escaneo de secretos') {
            steps {
                bat 'docker run --rm -v "%WORKSPACE%:/repo" zricethezav/gitleaks:latest git --redact --no-banner -v /repo'
            }
        }
        stage('Instalar dependencias') {
            steps {
                dir('backend') { bat 'npm ci' }
            }
        }
        stage('Escaneo de dependencias') {
            steps {
                catchError(buildResult: 'SUCCESS', stageResult: 'UNSTABLE') {
                    dir('backend') { bat 'npm audit --omit=dev --audit-level=high' }
                }
                catchError(buildResult: 'SUCCESS', stageResult: 'UNSTABLE') {
                    dir('frontend') { bat 'npm audit --omit=dev --audit-level=high' }
                }
            }
        }
        stage('Pruebas') {
            steps {
                dir('backend') { bat 'npm test' }
            }
        }
        stage('Analisis SonarQube') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'
                    withSonarQubeEnv('SonarQube') {
                        bat "\"${scannerHome}\\bin\\sonar-scanner.bat\""
                    }
                }
            }
        }
    }
    post {
        success {
            slackSend(color: 'good', message: "Build exitoso: ${env.JOB_NAME} #${env.BUILD_NUMBER} (${env.BUILD_URL})")
        }
        failure {
            slackSend(color: 'danger', message: "Build fallido: ${env.JOB_NAME} #${env.BUILD_NUMBER} (${env.BUILD_URL})")
        }
    }
}