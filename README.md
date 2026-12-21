# 🚀 AWS EKS DevOps CI/CD Pipeline

### Terraform • Jenkins • Kubernetes • AWS

![Terraform](https://img.shields.io/badge/Terraform-v1.5+-blue?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-EKS-orange?logo=amazonaws)
![Jenkins](https://img.shields.io/badge/Jenkins-Pipeline-red?logo=jenkins)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Deployment-blue?logo=kubernetes)
![CI/CD](https://img.shields.io/badge/CI/CD-Automated-green)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

---

## 📌 Overview

This project demonstrates a complete **end-to-end DevOps pipeline** for automating infrastructure provisioning and application deployment on AWS.

It uses:

* **Terraform** for Infrastructure as Code
* **Jenkins Declarative Pipeline** for CI/CD
* **Amazon EKS** for Kubernetes orchestration
* **kubectl** for application deployment

---

## 🎯 Key Features

* 🔹 Automated infrastructure provisioning
* 🔹 CI/CD pipeline using Jenkins
* 🔹 Kubernetes deployment on AWS EKS
* 🔹 Fully reproducible infrastructure
* 🔹 End-to-end automation from code → deployment
* 🔹 Separate destroy pipeline for safe infrastructure teardown

---

## 🏗️ Architecture

GitHub Repository
↓
Jenkins Declarative Pipeline
↓
Terraform (IaC)
↓
Amazon EKS Cluster
↓
Managed Node Group (EC2)
↓
Kubernetes Deployment (nginx)

---

## 📁 Project Structure

```text
eks-terraform-jenkins-cicd/
│── access.tf
│── data.tf
│── eks.tf
│── iam.tf
│── outputs.tf
│── provider.tf
│── variables.tf
│── Jenkinsfile
│── Jenkinsfile.destroy
│── README.md
│
└── manifests/
    └── nginx.yaml
```

---

## 🛠️ Tech Stack

* ☁️ AWS (EKS, IAM, EC2, VPC)
* 🏗️ Terraform
* ⚙️ Jenkins (Declarative Pipeline)
* ☸️ Kubernetes
* 🔧 kubectl
* 🔗 Git & GitHub
* ☁️ AWS CLI

---

## 🚀 CI/CD Pipeline

This project uses **two Jenkins Declarative Pipelines**:

### 🔹 Deploy Pipeline (`Jenkinsfile`)

1. Checkout Code
2. Terraform Init
3. Terraform Validate
4. Terraform Plan
5. Terraform Apply
6. Update kubeconfig
7. Verify Nodes
8. Deploy Application
9. Verify Deployment

---

### 🔹 Destroy Pipeline (`Jenkinsfile.destroy`)

1. Checkout Code
2. Use existing Terraform workspace
3. Terraform Init
4. Manual approval step
5. Terraform Destroy

---

## 🚀 How It Works

1. Code pushed to GitHub
2. Jenkins triggers deploy pipeline
3. Terraform provisions AWS infrastructure
4. EKS cluster and node group are created
5. kubeconfig is updated
6. Kubernetes resources are deployed
7. Application becomes accessible

---

## 📸 Screenshots

### 🔹 Jenkins Pipeline Execution

![Pipeline Stage View](screenshots/jenkins-pipeline-stage-view.png)
![Pipeline Success](screenshots/jenkins-success.png)

### 🔹 EKS Cluster Provisioning

![Cluster Created](screenshots/Cluster-created.png)

### 🔹 Kubernetes Nodes

![Nodes](screenshots/Nodes-created.png)

### 🔹 Application Deployment

![Service Output](screenshots/jenkins-success-2.png)

---

## ⚠️ Important Notes

### Jenkins AWS Credentials Issue

Jenkins runs jobs using the **jenkins user**, not ubuntu.

Fix:

```bash
sudo mkdir -p /var/lib/jenkins/.aws
sudo chown -R jenkins:jenkins /var/lib/jenkins/.aws
sudo -iu jenkins
aws configure
```

---

### kubeconfig Issue

```bash
aws eks update-kubeconfig --region ap-south-1 --name cluster
```

---

## 🧹 Cleanup

Infrastructure is destroyed using the **Jenkins destroy pipeline**.

### Steps:

1. Open Jenkins
2. Run job: `eks-terraform-jenkins-cicd-destroy`
3. Approve the destroy step
4. Terraform deletes all managed infrastructure

### Resources removed:

* EKS cluster
* Node group
* IAM roles created by Terraform
* All Terraform-managed AWS resources

---

## 🔄 Infrastructure Lifecycle Management

This project implements a complete infrastructure lifecycle:

* Provisioning using Terraform
* Deployment using Kubernetes
* Teardown using Jenkins destroy pipeline

This simulates a **real-world production DevOps workflow**.

---

## ⏱️ Build Time

* First run: 10–20 minutes
* Next runs: 1–2 minutes

---

## 🎯 Outcome

* Fully automated EKS provisioning
* CI/CD pipeline implemented
* Kubernetes deployment automated
* Safe infrastructure teardown
* Real-world DevOps workflow

---

## 💼 Resume Description

Built an end-to-end DevOps CI/CD pipeline using Terraform, Jenkins Declarative Pipeline, and AWS EKS to automate infrastructure provisioning, Kubernetes deployment, and infrastructure lifecycle management.

---

## 🙌 Author

**Chandan Gadewar**

🔗 LinkedIn: https://www.linkedin.com/in/chandan-gadewar-066194258/
