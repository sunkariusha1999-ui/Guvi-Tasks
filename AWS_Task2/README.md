## Task Overview

Create a custom AWS VPC with an Internet Gateway, public and private subnets containing 256 IPv4 addresses each, configure route tables, and launch a Linux EC2 instance in the public subnet.

## Technologies Used

- AWS VPC
- AWS EC2
- Amazon Linux 2023
- Internet Gateway
- Route Tables and Security Groups
- EC2 Instance Connect

## Network Configuration

- VPC: `10.0.0.0/16`
- Public Subnet: `10.0.1.0/24`
- Private Subnet: `10.0.2.0/24`
- Public Route: `0.0.0.0/0` → Internet Gateway
- Private Route: Local VPC traffic only
- EC2 Instance Type: `t3.micro`

Each subnet contains 256 total IPv4 addresses, with 251 assignable addresses after AWS reservations.

## Execution Commands

```bash
whoami
hostname
cat /etc/os-release
hostname -I
ip route
ping -c 4 8.8.8.8
getent hosts google.com
curl -I https://www.google.com
```

## Output

The Linux EC2 instance was successfully launched in the custom public subnet and accessed using browser-based EC2 Instance Connect. Internet connectivity was verified with 0% packet loss, successful DNS resolution and an HTTP/2 200 response. Direct SSH from the local laptop remained unresolved.

## Conclusion

Successfully created a custom AWS VPC with an Internet Gateway, public and private subnets, and separate route tables. Deployed an Amazon Linux EC2 instance in the public subnet and verified internet connectivity.
