## 1. Task Overview

This task demonstrates the implementation of secure file storage,
S3 upload activity monitoring, and a highly available web server
architecture using Amazon Web Services (AWS).

The project is divided into two parts:

- Part 1: Private S3 bucket with CloudTrail and CloudWatch monitoring.
- Part 2: Two EC2 web servers with an Application Load Balancer.

## 2. AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon S3 | Secure object storage |
| AWS CloudTrail | Record S3 upload API events |
| Amazon CloudWatch | Monitor and query upload logs |
| Amazon EC2 | Host web servers |
| Application Load Balancer | Distribute incoming HTTP traffic |
| Amazon VPC | Provide network infrastructure |
| Security Groups | Control inbound and outbound traffic |
| AWS IAM | Provide permissions for AWS services |

### Part 1: S3 Upload Monitoring

```mermaid
flowchart TD
    A[User] --> B[Private S3 Bucket]
    B -->|PutObject Events| C[AWS CloudTrail]
    C --> D[CloudWatch Logs]
    C --> E[S3 Log Storage Bucket]
    D --> F[CloudWatch Logs Insights]
```

### Part 2: EC2 Load Balancing

```mermaid
flowchart TD
    A[User / Browser] -->|HTTP Port 80| B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[WebServer-1]
    C --> E[WebServer-2]
    D --> F[ap-southeast-2a]
    E --> G[ap-southeast-2b]
```

## 4. Part 1: Private S3 Bucket and Monitoring

### Step 1: Create a Private S3 Bucket

An Amazon S3 bucket was created to securely store sample files.

Configuration:

- Bucket name: `usha-private-s3-task`
- AWS Region: Asia Pacific (Sydney)
- Region code: `ap-southeast-2`
- Public access: Blocked

### Step 2: Create Sample Files

Two sample text files were created using Git Bash.

```bash
mkdir -p s3-files scripts screenshots

cd s3-files

echo "Hello AWS! This is my private S3 bucket assignment." > sample1.txt

echo "AWS S3 and CloudWatch file upload demonstration." > sample2.txt

ls -l
```

### Step 3: Configure AWS CloudTrail

A CloudTrail trail was created to monitor S3 object upload events.

| Configuration | Value |
|---|---|
| Trail name | s3-upload-trail |
| Multi-region trail | Yes |
| Resource type | S3 |
| Log selector template | Custom |
| Selector name | S3-Upload-Events |
| Log file validation | Enabled |
| CloudWatch integration | Enabled |

Advanced event selectors:

| Field | Operator | Value |
|---|---|---|
| readOnly | Equals | false |
| eventName | Equals | PutObject |
| resources.ARN | Starts with | arn:aws:s3:::usha-private-s3-task/ |

These selectors restrict the monitored S3 data events to
PutObject operations in the specified bucket.

### Step 4: Configure CloudWatch Logs

CloudTrail was integrated with Amazon CloudWatch Logs.

- Log group: `/aws/cloudtrail/s3-upload-logs`
- IAM role: `CloudTrailCloudWatchRole`

### Step 5: Upload Files to S3

The following files were uploaded successfully:

| File | Size | Status |
|---|---|---|
| sample1.txt | 52 bytes | Succeeded |
| sample2.txt | 49 bytes | Succeeded |

Total files uploaded: 2

Total upload size: 101 bytes

### Step 6: Verify Upload Events in CloudWatch

The following CloudWatch Logs Insights query was used
with the configured log group:

```sql
fields @timestamp, eventName,
       requestParameters.bucketName,
       requestParameters.key
| filter eventName = "PutObject"
| filter requestParameters.bucketName = "usha-private-s3-task"
| sort @timestamp desc
| limit 20
```

The query returned two matching PutObject events,
confirming that both file uploads were recorded.

| Event | Bucket | Object |
|---|---|---|
| PutObject | usha-private-s3-task | sample1.txt |
| PutObject | usha-private-s3-task | sample2.txt |

## 5. Part 2: EC2 and Application Load Balancer

### Step 1: Launch Two EC2 Instances

Two Amazon EC2 instances were launched in different
Availability Zones within the same VPC.

| Configuration | WebServer-1 | WebServer-2 |
|---|---|---|
| Operating system | Amazon Linux 2023 | Amazon Linux 2023 |
| Instance type | t3.micro | t3.micro |
| Availability Zone | ap-southeast-2a | ap-southeast-2b |
| Storage | 8 GiB | 8 GiB |
| Web server port | 80 | 80 |
| Security group | webserver-sg | webserver-sg |

### Step 2: Configure Web Servers

The following Apache installation scripts can be used
to reproduce the web server configuration.

#### WebServer-1

```bash
#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd
echo "<h1>Welcome to Server 1</h1>" > /var/www/html/index.html
```

#### WebServer-2

```bash
#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd
echo "<h1>Welcome to Server 2</h1>" > /var/www/html/index.html
```

Each server displays a different webpage to demonstrate
traffic distribution through the load balancer.

### Step 3: Configure Security Groups

Two security groups were configured.

#### Application Load Balancer Security Group

Name: `alb-sg`

Inbound rules:

| Type | Protocol | Port | Source |
|---|---|---|---|
| HTTP | TCP | 80 | 0.0.0.0/0 |

The load balancer must also allow outbound HTTP traffic
to the EC2 instances on port 80.

#### EC2 Security Group

Name: `webserver-sg`

Inbound rules:

| Type | Protocol | Port | Source |
|---|---|---|---|
| SSH | TCP | 22 | My IP |
| HTTP | TCP | 80 | alb-sg |

Both EC2 instances share the same security group.

HTTP access to the instances is restricted to traffic
from the Application Load Balancer security group.

### Step 4: Create Target Group

| Configuration | Value |
|---|---|
| Target group name | webserver-tg |
| Target type | Instance |
| Protocol | HTTP |
| Port | 80 |
| Registered targets | 2 |

Both EC2 instances were registered with the target group.

### Step 5: Create Application Load Balancer

| Configuration | Value |
|---|---|
| Load balancer name | webserver-alb |
| Load balancer type | Application |
| Scheme | Internet-facing |
| IP address type | IPv4 |
| Listener | HTTP:80 |
| Security group | alb-sg |
| Target group | webserver-tg |
| Availability Zone 1 | ap-southeast-2a |
| Availability Zone 2 | ap-southeast-2b |
| Target group stickiness | Off |

### Step 6: Verify Target Health

Both EC2 instances successfully passed the load balancer
health checks.

| Instance | Port | Health status |
|---|---|---|
| WebServer-1 | 80 | Healthy |
| WebServer-2 | 80 | Healthy |

- Total targets: 2
- Healthy targets: 2
- Unhealthy targets: 0

![Healthy Targets](screenshots/17-healthy-targets.png)

### Step 7: Test Load Balancing

The Application Load Balancer DNS URL was opened in
a web browser.

```text
http://webserver-alb-377880465.ap-southeast-2.elb.amazonaws.com
```

Multiple browser requests returned different webpage
outputs from the two EC2 instances.

#### WebServer-1 Output

Welcome to Server 1

![Server 1 Output](screenshots/18-webserver1-output.png)

#### WebServer-2 Output

Welcome to Server 2

![Server 2 Output](screenshots/19-webserver2-output.png)

Both outputs were successfully verified using the same
load balancer DNS URL.

The endpoint uses HTTP for this demonstration.
HTTPS is recommended for production environments.

The endpoint may become unavailable after resource cleanup.


## 7. Results

- Successfully created a private Amazon S3 bucket.
- Successfully uploaded two sample text files.
- Configured CloudTrail to capture S3 PutObject events.
- Verified both upload events using CloudWatch Logs Insights.
- Deployed two EC2 instances in different Availability Zones.
- Configured security groups for controlled network access.
- Created a target group and registered both EC2 instances.
- Successfully configured an Application Load Balancer.
- Verified that both EC2 targets were healthy.
- Confirmed traffic distribution between both web servers.

## 8. Learning Outcomes

Through this practical assignment, I gained hands-on
experience in:

- Secure cloud storage using Amazon S3.
- AWS API activity monitoring using CloudTrail.
- Log analysis using CloudWatch Logs Insights.
- EC2 instance provisioning and configuration.
- Apache web server deployment.
- VPC networking and security groups.
- Application Load Balancer configuration.
- Target group registration and health checks.
- Multi-Availability Zone architecture.
- Git and GitHub project documentation.


-
