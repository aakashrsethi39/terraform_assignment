# Terraform AWS Infrastructure Assignment

## 📌 Overview

This project demonstrates how to provision AWS infrastructure using **Terraform** while following Infrastructure as Code (IaC) best practices.

The infrastructure includes:

* Amazon EC2 Instance
* Amazon S3 Bucket
* DynamoDB Table (Terraform State Locking)
* Remote State Management using S3 Backend

---

## 🛠️ Technologies Used

* Terraform
* AWS
* Amazon EC2
* Amazon S3
* Amazon DynamoDB
* Git & GitHub

---

## 📂 Project Structure

```text
.
├── backend.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

---

## 🚀 Prerequisites

Before running this project, ensure you have:

* Terraform installed
* AWS CLI installed
* AWS account
* IAM User with programmatic access
* AWS credentials configured

Verify installation:

```bash
terraform -version
aws --version
```

Configure AWS credentials:

```bash
aws configure
```

---

## ⚙️ Initialize Terraform

```bash
terraform init
```

---

## 📋 Validate Configuration

```bash
terraform validate
```

---

## 📄 Preview Infrastructure

```bash
terraform plan
```

---

## 🚀 Deploy Infrastructure

```bash
terraform apply
```

when prompted.

---

## 🗑️ Destroy Infrastructure

```bash
terraform destroy
```

---

## 🔒 Remote State

Terraform state is stored remotely using:

* Amazon S3 Bucket
* DynamoDB Table for State Locking

This prevents state corruption and enables collaborative infrastructure management.

---

## 📌 Best Practices Followed

* Infrastructure as Code (IaC)
* Remote State Management
* State Locking
* Version Controlled Infrastructure
* Provider Version Locking
* Git Ignore for Terraform Generated Files

---

## 📷 Screenshots
```
* Successful `terraform apply`
```
<img width="1153" height="648" alt="image" src="https://github.com/user-attachments/assets/03169f23-40b4-49a2-8681-81d19302ab10" />

```
* AWS EC2 Instance
```
<img width="1129" height="577" alt="image" src="https://github.com/user-attachments/assets/2747e07a-2431-4887-a8d6-ac6d36179465" />

```
* S3 Bucket
```
<img width="1195" height="611" alt="image" src="https://github.com/user-attachments/assets/930de5ae-cbdc-4208-bf3e-bcde42415244" />

```
* DynamoDB Table
```
<img width="1144" height="585" alt="image" src="https://github.com/user-attachments/assets/5cc0b994-cb1b-4622-81e9-e7f2898cc93d" />

```
* Security Group
```
<img width="1183" height="598" alt="image" src="https://github.com/user-attachments/assets/2743f6a8-b203-4d47-8b79-82b1f47b67af" />

```
* Terraform Destroy
```
<img width="940" height="592" alt="image" src="https://github.com/user-attachments/assets/38b95479-06db-483d-97d2-b37dd4a1169c" />

```
* Delete State File
```
<img width="940" height="68" alt="image" src="https://github.com/user-attachments/assets/dd00d160-70fa-43da-8c97-d5b4d1fd25b6" />

```
* Remove Lock from Dynamo Table
```
<img width="713" height="71" alt="image" src="https://github.com/user-attachments/assets/79424c47-9d6b-417f-b3df-3539bbb9d757" />

```
* VPC
```
<img width="1157" height="595" alt="image" src="https://github.com/user-attachments/assets/a45c84f5-49da-4866-bdfa-50e1dbb7df34" />

```
* S3 Backend migrate
```
<img width="940" height="529" alt="image" src="https://github.com/user-attachments/assets/504baa9d-2c18-49f1-9491-f755f3bbb745" />

```
* To check the lock is being applied or not
```
<img width="940" height="360" alt="image" src="https://github.com/user-attachments/assets/c4ad602e-61c9-4bf4-bd06-9e18f1655a47" />

---

## 👨‍💻 Author

**Aakash Sethi**
