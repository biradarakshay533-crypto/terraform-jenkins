pipeline {
    agent any
    pipeline {
    agent any
    environment {
        TF_VAR_env_name     = 'qa'
        TF_VAR_build_number = "${env.BUILD_NUMBER}"
    }
    stages {
    stages {
        stage('Init') {
            steps {
                sh 'terraform init -no-color'
            }
        }
        stage('Validate') {
            steps {
                sh 'terraform validate -no-color'
            }
        }
        stage('Plan') {
            steps {
                sh 'terraform plan -no-color'
            }
        }
        stage('Apply') {
            steps {
                sh 'terraform apply -auto-approve -no-color'
                sh 'cat build-info.txt'
            }
        }
        stage('Destroy') {
            steps {
                sh 'terraform destroy -auto-approve -no-color'
            }
        }
    }
}
