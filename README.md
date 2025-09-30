# 🚀 GCP Terraform FastAPI Deployment

## 🎯 Purpose
This project demonstrates how to provision cloud infrastructure on **Google Cloud Platform (GCP)** using **Terraform**, and deploy a **containerized FastAPI application** inside a Compute Engine VM.  
It automates infrastructure + application deployment end-to-end, showcasing skills in **IaC, Docker, and cloud automation**.

---

## 📦 Scope
- **Infrastructure as Code (IaC)** with Terraform:
  - Creates a custom VPC, subnet, firewall rules, and a Compute Engine VM instance.
- **Configuration Automation**:
  - VM bootstraps itself with **Docker** and runs the FastAPI app automatically.
- **Containerization**:
  - The FastAPI app is packaged with **Gunicorn + Uvicorn workers** for production readiness.
- **Deployment Flexibility**:
  - Can run either **locally with Docker** or **in GCP with Terraform**.
- **Docker Hub**: 
  - Demonstrates container registry usage for easy distribution.  

---

## 👨‍💻 What This Shows About Me as a DevOps Engineer
- **Cloud Infrastructure Expertise** → Ability to design and deploy resources in GCP using Terraform.  
- **Automation Mindset** → Infrastructure + application are provisioned in a fully automated way (no manual setup).  
- **Containerization Best Practices** → FastAPI is productionized with Docker, Gunicorn, and Uvicorn.  
- **Scalability Thinking** → Project is structured so it can be extended to CI/CD pipelines, GKE, or multi-cloud setups.  
- **End-to-End Ownership** → Demonstrates skills across cloud, IaC, containerization, and app deployment.  

---

## ⚡ Run Locally with Docker

### 1. Clone the repository
```bash
git clone https://github.com/joeldsouza28/gcp-terraform-app.git
cd gcp-terraform-app
```


### 2. Clone the repository
```bash
docker build -t fastapi-app .
```


### 3. Run the container
```bash
docker run -d --name fastapi_app -p 8000:8000 fastapi-app
```

### 4. Access the app
Open your browser at:
```
http://localhost:8000
```

### 5. Push Image to Docker Hub
```
# Log in to Docker Hub
docker login

# Tag the image (replace <username> with your Docker Hub username)
docker tag fastapi-app <username>/gcp-fastapi-app:latest

# Push to Docker Hub
docker push <username>/fastapi-app:latest
```

Once pushed, your image can be pulled from anywhere:
```
docker pull <username>/gcp-fastapi-app:latest
docker run -d -p 80:8000 <username>/gcp-fastapi-app:latest
```



## ☁️ Deploy on GCP with Terraform


### 1. Move into Terraform directory
```bash
cd terraform
```

### 2. Authenticate with GCP
```bash
gcloud auth application-default login
```

### 3. Initialize Terraform

```
terraform init
```

### 4. Review the plan

```
terraform plan
```

### 5. Review the plan

```
terraform apply -auto-approve
```

### 6. Access your FastAPI app
Once applied, Terraform outputs the VM external IP.
Open in browser:
```
http://<EXTERNAL_IP>
```


## 📂 Project Structure
```
gcp-terraform-app/
│── fastapi-app/         # FastAPI application source code
│── terraform/           # Terraform IaC for GCP
│   ├── main.tf          # GCP resources definition
│   ├── variables.tf     # Input variables
│── Dockerfile           # FastAPI container definition
```

## ✅ Next Steps (Future Enhancements)

Automate deployments with CI/CD pipelines (GitHub Actions → GCP).

Extend to Kubernetes (GKE) for production scaling.