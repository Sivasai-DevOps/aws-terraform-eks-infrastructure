pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -input=false'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                  terraform plan \
                    -input=false \
                    -var-file=environments/dev/terraform.tfvars \
                    -out=tfplan
                '''
            }
        }

        stage('Approval') {
            steps {
                input message: 'Approve AWS infrastructure provisioning?',
                      ok: 'Approve'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -input=false tfplan'
            }
        }
    }

    post {
        success {
            echo 'AWS infrastructure provisioning completed!'
        }

        failure {
            echo 'Terraform pipeline failed. Check the console logs.'
        }

        always {
            echo 'Terraform pipeline execution finished.'
        }
    }
}
