<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:7B42BC,50:4B32C3,100:FF9900&height=200&section=header&text=One-Click%20Web%20Server&fontSize=44&fontColor=ffffff&animation=twinkling&fontAlignY=38&desc=Terraform%20%2B%20AWS%20EC2%20User%20Data%20%7C%20ap-south-1&descAlignY=60&descSize=18" width="100%"/>
</div>

<div align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=700&size=21&duration=2800&pause=800&color=FF9900&center=true&vCenter=true&width=680&lines=Zero+Manual+SSH+Required+%E2%9A%A1;Custom+VPC+%E2%80%A2+Subnet+%E2%80%A2+IGW+%E2%80%A2+Route+Table+%F0%9F%8C%90;Ubuntu+24.04+%2B+Apache2+Auto-Deployed+on+Boot+%F0%9F%9A%80;100%25+Infrastructure+as+Code+with+Terraform+%F0%9F%9B%A0%EF%B8%8F" alt="Typing Animation" />
</div>

<div align="center">
  <img src="https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/AWS-ap--south--1-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white" />
  <img src="https://img.shields.io/badge/Ubuntu-24.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" />
  <img src="https://img.shields.io/badge/Apache2-D22128?style=for-the-badge&logo=apache&logoColor=white" />
  <img src="https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" />
</div>

<div align="center">
  <img src="https://user-images.githubusercontent.com/73097560/115834477-dbab4500-a447-11eb-908a-139a6edaec5c.gif" width="100%" />
</div>

## ⚡ Overview
An Infrastructure as Code (IaC) mini-project that provisions an AWS EC2 web server inside a custom VPC in **`ap-south-1` (Mumbai)** using **Terraform** and automates **Apache (`apache2`)** setup on boot via EC2 User Data — **zero manual SSH required**.

## 🏗️ Architecture Flow
* **Internet** ──► **Internet Gateway (`web-server_igw`)** ──► **Public Route Table (`0.0.0.0/0`)**
* **Custom VPC:** `10.0.0.0/16`
* **Public Subnet:** `10.0.1.0/24` (`ap-south-1b`)
* **Security Group:** Inbound **SSH (`22`)** & **HTTP (`80`)** | Outbound **All (`-1`)**
* **EC2 Instance:** `t3.micro` (Ubuntu 24.04 LTS) running `user_data.sh` ──► **Apache2** ──► **`index.html`**

## 📁 Project Structure
* `main.tf` — VPC, Subnet, IGW, Route Table, Security Group, Key Pair, EC2
* `provider.tf` — AWS provider configuration (`ap-south-1`)
* `variable.tf` — Input variables (region, environment, instance name)
* `output.tf` — Prints EC2 details and live HTTP `website_url`
* `user_data.sh` — Boot script to install/start Apache and create `index.html`
* `.gitignore` — Excludes `.terraform/` and `*.tfstate` files

## ✅ Prerequisites
* **Terraform** installed
* **AWS CLI** configured (`aws configure`) for `ap-south-1`
* **Git Bash** (if running on Windows)
* Local SSH key pair generated on your machine (`ssh-keygen -t ed25519` — Terraform reads `~/.ssh/id_ed25519.pub`)

## 🚀 How to Deploy
1. **Enter folder:** `cd one-click-webserver`
2. **Initialize:** `terraform init`
3. **Validate & Plan:** `terraform validate && terraform plan`
4. **Apply:** `terraform apply --auto-approve`
5. **Verify:** Wait ~30–60 seconds, then open the `website_url` from your terminal output in a browser.

## 🔄 Updating `user_data.sh`
EC2 `user_data` only runs once on **first boot**. Make sure `aws_instance` includes `user_data_replace_on_change = true`, then re-run `terraform apply --auto-approve`.

## 🛠️ Optional: SSH Troubleshooting
* Connect: `ssh -i ~/.ssh/id_ed25519 ubuntu@<EC2_PUBLIC_IP>`
* Apache status: `sudo systemctl status apache2`
* Boot script logs: `sudo cat /var/log/cloud-init-output.log`

## 🧹 Cleanup
Always destroy your resources when finished to avoid AWS charges:
* `terraform destroy --auto-approve`

<div align="center">
  <img src="https://user-images.githubusercontent.com/73097560/115834477-dbab4500-a447-11eb-908a-139a6edaec5c.gif" width="100%" />
</div>

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:7B42BC,50:4B32C3,100:FF9900&height=110&section=footer" width="100%"/>
</div>