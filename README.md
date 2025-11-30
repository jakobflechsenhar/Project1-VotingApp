#--------------------------------------------------------#
# Project 1 Overview
#--------------------------------------------------------#

----------------------------------------------------------
## Ironhack Project 1 – AWS Microservices Voting App (Terraform + Ansible + Docker)

This project automates the deployment of a microservices-based (Docker) voting application on AWS, fully managed with Terraform (infrastructure) and Ansible (configuration + deployment).

----------------------------------------------------------

----------------------------------------------------------
## Application Overview
A distributed “Cats vs Dogs” voting app composed of multiple Dockerized microservices. The voting happens on a web page, and the results are displayed on a separate web page.

-----------------------------------------------------------------------------------------------------------
|    Service     |    Language    |                 Role                 |        Key Dependencies        |
|----------------|----------------|--------------------------------------|--------------------------------|
| **Vote App**   | Python (Flask) | Frontend where users cast votes      | Connects to Redis              |
| **Result App** | Node.js        | Displays live results                | Connects to PostgreSQL         |
| **Worker**     | .NET           | Moves votes from Redis to PostgreSQL | Connects to Redis + PostgreSQL |
| **Redis**      | (Docker Image) | In-memory queue for vote messages    | Used by Vote + Worker          |
| **PostgreSQL** | (Docker Image) | Persistent data storage              | Used by Worker + Result        |
-----------------------------------------------------------------------------------------------------------

----------------------------------------------------------
## Infrastructure Overview
All components are deployed within a custom AWS VPC using Terraform across private and public subnets and with only stricly necessary access permissions.

----------------------------------------------------------------------------------------------------------------
|         Instance          | Subnet  |    Services    |                   Access & Purpose                    |
|---------------------------|---------|----------------|-------------------------------------------------------|
| **Instance A (Frontend)** | Public  | Vote + Result  | Internet (HTTP/HTTPS); remote login (SSH)             |
| **Instance B (Backend)**  | Private | Redis + Worker | Accessible only from Instance A and C (outbound open) |
| **Instance C (Database)** | Private | PostgreSQL     | Accessible only from Instance A and B (outbound open) |
----------------------------------------------------------------------------------------------------------------

----------------------------------------------------------
## Networking & Security

Public subnet allows inbound HTTP/HTTPS traffic through the internet gateway that is attached to the VPC, as well as SSH access for remote login/control.
Private subnets restrict direct internet access to only the NAT gateway sitting in the public subnet, isolating backend and database layers from inbound access.

----------------------------------------------------------

----------------------------------------------------------
## Repository Structure
```
├── terraform/
│   ├── Bootstrap/              # Creates S3 + DynamoDB for remote state + locking
│   └── Main_Infrastructure/    # Defines all AWS resources in separate files (VPC, subnets, EC2s, SGs, etc.)
│
└── Deployment/
    ├── Forked_Code_Repository/ # Forked and slightly modified Dockerized code
    └── Ansible/                # Configuration management + deployment automation
        ├── ansible.cfg         # General Ansible environment configurations
        ├── inventory_file      # Defines target EC2 instances
        ├── playbook.yml        # Main playbook defining high-level deployment steps
        └── roles/              # Task-specific roles (e.g. install Docker, pull images, run containers)
```
----------------------------------------------------------

----------------------------------------------------------
## Deployment Flow
#### 1. Bootstrap Remote Backend
Run Terraform in terraform/Bootstrap/ to create the S3 bucket and DynamoDB table for remote state management.
#### 2. Provision Infrastructure
Run Terraform in terraform/Main_Infrastructure/ to create the VPC, networking layers, and EC2 instances.
#### 3. Configure & Deploy
Use Ansible to: install and configure Docker on target instances; pull the required Docker images from your forked repo; deploy and start all services automatically

----------------------------------------------------------
