# 🚀 Secure CI/CD Pipeline on AWS

This project demonstrates how to build a **Secure Continuous Integration and Continuous Deployment (CI/CD) pipeline** for a simple web application using **GitHub Actions** and **AWS EC2**.  
It includes automated builds, testing, security scanning, deployment, and monitoring.

---

## 🧩 Project Overview

**Technology Stack:**
- **Language:** Node.js (Express)
- **CI/CD Tool:** GitHub Actions
- **Hosting:** AWS EC2 (Ubuntu)
- **Process:** Build → Test → Security Scan → Deploy → Monitor
- **Monitoring:** AWS CloudWatch
- **Security Tools:** npm audit, GitHub Secrets

---

## ⚙️ Pipeline Flow

1. **Source Control** → Code hosted in GitHub with version control.  
2. **Build Automation** → GitHub Actions installs dependencies automatically.  
3. **Automated Testing** → Jest runs unit tests for every commit.  
4. **Continuous Integration (CI)** → Every push/PR triggers build and test.  
5. **Continuous Deployment (CD)** → Auto-deploy to AWS EC2 after tests pass.  
6. **Security Scan** → `npm audit` checks dependencies for vulnerabilities.  
7. **Monitoring** → CloudWatch monitors CPU, memory, and logs.

---

## 📁 Project Structure

