# DevOps Internship Assignment

## Objective

Deploy a distributed worker system on AWS using Terraform and private networking.

## Architecture

Internet User
    |
    v
[ API Gateway EC2 ]
    |
    v
-------------------------
Private AWS Network
-------------------------
    |
[ iii Engine EC2 ]
    |
[ Python Worker EC2 ]
    |
[ TypeScript Worker EC2 ]

## Components

- API Gateway:
  Public-facing API service

- iii Engine:
  Coordinates communication between workers

- Python Worker:
  Handles math operation

- TypeScript Worker:
  Calls Python worker through RPC

## Infrastructure

- AWS EC2
- AWS VPC
- Public and Private Subnets
- Security Groups
- Terraform

## Request Flow

1. User sends HTTP request to API Gateway
2. API Gateway forwards request to iii Engine
3. iii Engine routes request to TypeScript Worker
4. TypeScript Worker calls Python Worker through RPC
5. Python Worker processes request
6. Response returns back through the chain


## Architecture Diagram
                Internet
                    |
            [ API Gateway EC2 ]
                    |
              [ iii Engine ]
                 /      \
                /        \
 [ TypeScript Worker ] [ Python Worker ]




1. Provision AWS infrastructure using Terraform
2. Create VPC and subnets
3. Launch EC2 instances
4. Configure security groups
5. Deploy iii workers on separate EC2 instances
6. Configure API Gateway service
7. Test communication between workers
8. Expose inference API publicly



## Production Improvements

- Add monitoring and logging
- Use load balancers
- Use auto scaling
- Restrict SSH access
- Add HTTPS and domain configuration
- Use containerization with Docker
- Add CI/CD pipelines


## If Model Was 100x Larger

- Use GPU instances
- Use distributed inference
- Add model caching
- Use Kubernetes for orchestration
- Store models in object storage
- Add autoscaling workers

## Infrastructure Components

| Component | Purpose |
|-----------|---------|
| VPC | Private cloud network |
| Public Subnet | Hosts API Gateway |
| Private Subnet | Hosts internal workers |
| API Gateway EC2 | Receives public requests |
| iii Engine EC2 | Coordinates worker communication |
| Python Worker EC2 | Performs calculations |
| TypeScript Worker EC2 | Calls Python worker through RPC |
| Security Groups | Firewall protection |


## Deployment Steps

### 1. Configure AWS CLI

```bash
aws configure
```

### 2. Initialize Terraform

```bash
cd terraform
terraform init
```

### 3. Preview Infrastructure

```bash
terraform plan
```

### 4. Create Infrastructure

```bash
terraform apply
```

### 5. SSH Into API Server

```bash
ssh -i key.pem ubuntu@<PUBLIC_IP>
```

### 6. Deploy Workers

- Deploy iii engine
- Deploy Python worker
- Deploy TypeScript worker
- Deploy API gateway

### 7. Test API

```bash
curl http://<PUBLIC_IP>/health
```


## API Example

### Health Endpoint

```bash
curl http://<PUBLIC_IP>/health
```

### Sample Response

```json
{
  "status": "ok"
}
```

### Add Numbers Endpoint

```bash
curl -X POST http://<PUBLIC_IP>/add \
-H "Content-Type: application/json" \
-d '{"a":5,"b":7}'
```

### Sample Response

```json
{
  "result": 12
}
```


## Security Design

- Only API Gateway EC2 is publicly accessible
- Worker instances remain inside private subnet
- Internal communication happens within VPC
- Security groups restrict unnecessary public access
- SSH access is intended only for administration


## Current Status

AWS account activation and IAM propagation delays affected final cloud deployment testing during implementation. 

However, the project infrastructure, Terraform configuration, architecture planning, deployment workflow, worker separation, and API design were completed successfully.

The repository demonstrates:
- Infrastructure-as-Code using Terraform
- Distributed worker architecture
- Public/private subnet design
- Security group configuration
- Deployment automation planning