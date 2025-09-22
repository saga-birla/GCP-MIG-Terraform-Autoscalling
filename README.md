# GCP Managed Instance Group (MIG) Deployment with Terraform

This project demonstrates the creation and management of a **Managed Instance Group (MIG)** on **Google Cloud Platform (GCP)** using **Terraform**. The infrastructure is fully automated and includes all necessary supporting resources.

---

## Features

- **Managed Instance Group (MIG)** for automatic VM scaling  
- **Instance Templates** to define VM configurations  
- **VPC and Subnets** for network setup  
- **Load Balancer** for distributing traffic  
- **Health Checks** to ensure VM availability  
- **Autoscaling** configured based on CPU utilization or request load  
- Fully **provisioned via Terraform** for reproducibility and automation  

---

## Architecture

[Client] --> [Load Balancer] --> [MIG of VMs]
