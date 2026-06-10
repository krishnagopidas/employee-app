pipeline {
    agent any

    stages {

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t employee-app:${BUILD_NUMBER} .'
            }
        }

        stage('Docker Run') {
            steps {
                sh '''
                docker rm -f employee-app || true
                docker run -d --name employee-app employee-app:${BUILD_NUMBER}
                '''
            }
        }
    }
}
