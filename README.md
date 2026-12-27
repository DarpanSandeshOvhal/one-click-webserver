<!-- Animated Wave Header -->
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:7B42BC,100:FF9900&height=180&section=header&text=One-Click%20Web%20Server&fontSize=42&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=Terraform%20%2B%20AWS%20EC2%20User%20Data%20(ap-south-1)&descAlignY=58&descSize=18" width="100%"/>
</div>

<!-- Typing SVG Animation -->
<div align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&pause=1000&color=7B42BC&center=true&vCenter=true&width=650&lines=Zero+Manual+SSH+Required+%E2%9A%A1;Custom+VPC+%7C+Public+Subnet+%7C+IGW+%7C+SG+%F0%9F%8C%90;Ubuntu+24.04+%2B+Apache2+Auto-Deployed+on+Boot+%F0%9F%9A%80;100%25+Infrastructure+as+Code+with+Terraform+%F0%9F%9B%A0%EF%B8%8F" alt="Typing SVG" />
</div>

<!-- Tech Badges -->
<div align="center">
  <img src="https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/AWS-ap--south--1-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white" />
  <img src="https://img.shields.io/badge/Ubuntu-24.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" />
  <img src="https://img.shields.io/badge/Apache2-D22128?style=for-the-badge&logo=apache&logoColor=white" />
  <img src="https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" />
</div>

---

## ⚡ Overview

An Infrastructure as Code (IaC) mini-project that provisions an AWS EC2 web server inside a custom VPC in **`ap-south-1` (Mumbai)** using Terraform and automates **Apache (`apache2`)** setup on boot via EC2 User Data—**zero manual SSH required**.

## 🏗️ Architecture

```text
Internet ──► Internet Gateway (IGW) ──► Public Route Table (0.0.0.0/0)
                                               │
                                               ▼
                                  Custom VPC (10.0.0.0/16)
                                  └── Public Subnet (10.0.1.0/24 | ap-south-1b)
                                      └── Security Group (Inbound: 22, 80 | Outbound: All)
                                          └── EC2 t3.micro (Ubuntu 24.04 LTS)
                                              └── user_data.sh ──► Apache2 ──► index.html