AWS EC2 Web Servers and EBS Snapshot Management

1. Task Overview
This task demonstrates the deployment of Linux and Windows web servers using Amazon EC2, along with the creation, attachment, backup and restoration of Amazon EBS volumes.

2. Objectives
- Launch Linux and Windows EC2 instances and configure web servers.
- Create and attach a separate 5 GiB EBS volume to each instance.
- Create snapshots of the additional EBS volumes.
- Create new EBS volumes from the snapshots.
- Document the implementation and output screenshots.

3. Technologies Used
Technology	Purpose
Amazon EC2	Virtual servers
Amazon EBS	Persistent block storage
EBS Snapshots	Point-in-time volume backups
Amazon Linux 2023	Linux operating system
Microsoft Windows Server	Windows operating system
Apache HTTP Server	Linux web server configuration
Microsoft IIS	Windows web server configuration


4. AWS Configuration
Parameter	Configuration
Region	Asia Pacific (Sydney), ap-southeast-2
Availability Zone	ap-southeast-2a
Instance type	t3.micro
Additional EBS volume type	gp3
Additional volume size	5 GiB per instance
HTTP port	80
SSH port	22, restricted to administrator IP
RDP port	3389, restricted to administrator IP

5. Implementation Steps
Step 1: Launch Linux and Windows EC2 Instances
1. Open the AWS Management Console and navigate to EC2 > Instances > Launch instances.
2. Select Amazon Linux 2023 for the Linux instance and a Windows Server AMI for the Windows instance.
3. Select t3.micro and the appropriate key pairs.
4. Configure security groups to allow HTTP on port 80 and restrict SSH or RDP to the administrator's public IP address.
5. Launch both instances and verify that their status checks pass.

Step 2: Configure the Linux Web Server
The following Amazon Linux 2023 user-data script is a reproducible configuration for the Linux web server. It can also be run from an authorized Linux shell.
#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd
echo '<h1>Welcome to Linux EC2 Web Server</h1>' > /var/www/html/index.html
Open http://<Linux-Public-IP> in a browser.

Observed output: Welcome to Linux EC2 Web Server

Step 6: Configure the Windows Web Server
The following PowerShell user-data script is a reproducible configuration for IIS on Windows Server.
<powershell>
Install-WindowsFeature -Name Web-Server -IncludeManagementTools
Set-Content -Path 'C:\inetpub\wwwroot\index.html' -Value '<h1>Welcome to Windows EC2 Web Server</h1>'
Set-Content -Path 'C:\inetpub\wwwroot\iisstart.htm' -Value '<h1>Welcome to Windows EC2 Web Server</h1>'
Start-Service W3SVC
</powershell>
Open http://<Windows-Public-IP> in a browser.

Observed output: Welcome to Windows EC2 Web Server

The scripts above are reference configurations consistent with the observed output; the exact commands originally executed were not independently verified.
Step 7: Create and Attach the Linux EBS Volume
1. Navigate to EC2 > Elastic Block Store > Volumes > Create volume.
2. Select General Purpose SSD (gp3), size 5 GiB, and Availability Zone ap-southeast-2a.
3. Use the Name tag Linux-EBS-5GB.
4. Create the volume and wait for the Available state.
5. Select the volume and choose Actions > Attach volume.
6. Select the Linux EC2 instance and attach the volume.
7. Verify the volume is attached to the intended instance.

Step 8: Create and Attach the Windows EBS Volume
1. Create another gp3 volume of 5 GiB in ap-southeast-2a.
2. Use the Name tag Windows-EBS-5GB.
3. Select Actions > Attach volume and choose the Windows EC2 instance.
4. Verify successful attachment.


Step 9: Create EBS Snapshots
For each additional 5 GiB volume:
1. Navigate to EC2 > Volumes and select the volume.
2. Choose Actions > Create snapshot.
3. Enter a description identifying the Linux or Windows backup.
4. Create the snapshot and navigate to EC2 > Snapshots.
5. Wait until the snapshot status is Completed and progress is 100%.
Suggested names: Linux-EBS-Snapshot and Windows-EBS-Snapshot.

Step 10: Restore EBS Volumes from Snapshots
1. Navigate to EC2 > Snapshots and select the Linux snapshot.
2. Choose Actions > Create volume from snapshot.
3. Select gp3, size 5 GiB, and ap-southeast-2a.
4. Create the volume and verify the Available state and source snapshot ID.
5. Repeat the procedure for the Windows snapshot.
Suggested names: Linux-EBS-Restored-5GB and Windows-EBS-Restored-5GB.


Results
Task	Result
Linux and Windows EC2 deployment	Completed
Linux and Windows web server output	Verified in browser
Separate 5 GiB EBS volumes	Created
EBS volume attachment	Completed for both instances
EBS snapshots	Created
New volumes from snapshots	Created; Available state verified
Filesystem mounting and restored file integrity	Not verified
The Windows snapshot displayed a full snapshot size of 0 B despite having a 5 GiB source volume. This is consistent with an empty or unwritten data volume. The project demonstrates snapshot-based volume provisioning, not verified recovery of application files.

