pipeline {
    agent any

    environment {
        TF_IN_AUTOMATION = '1'
        AWS_DEFAULT_REGION = 'ap-south-1'
    }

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

        stage('Workspace Info') {
            steps {
                sh '''
                    echo "Workspace:"
                    pwd
                    ls -la
                    echo "Contents of manifests:"
                    ls -la manifests
                '''
            }
        }

        stage('Verify Tools') {
            steps {
                sh '''
                    terraform version
                    aws --version
                    kubectl version --client
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -no-color'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate -no-color'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -no-color'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -auto-approve -no-color'
            }
        }

        stage('Update Kubeconfig') {
            steps {
                sh 'aws eks update-kubeconfig --region ap-south-1 --name cluster'
            }
        }

        stage('Check Nodes') {
            steps {
                sh 'kubectl get nodes'
            }
        }

        stage('Deploy Nginx') {
            steps {
                sh 'kubectl apply -f manifests/nginx.yaml'
            }
        }

        stage('Verify Resources') {
            steps {
                sh '''
                    kubectl get pods -o wide
                    kubectl get svc -o wide
                '''
            }
        }
    }

    post {
        always {
            echo 'Build finished.'
        }
        success {
            echo 'EKS cluster provisioned and nginx deployed successfully.'
        }
        failure {
            echo 'Pipeline failed. Please check the console output.'
        }
    }
}