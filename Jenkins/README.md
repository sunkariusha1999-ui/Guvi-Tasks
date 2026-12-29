Jenkins Projects and User Management on AWS EC2

1.Task overview
This assignment demonstrates Jenkins installation on Amazon EC2, configuration of build execution, creation of Freestyle and Declarative Pipeline projects, and management of Jenkins user accounts. Both projects completed successfully, and the developer account login was confirmed.

2. Objectives
- Launch an EC2 Linux instance and install Jenkins with Java.
- Configure network access and complete the Jenkins setup wizard.
- Create and run Freestyle and Pipeline projects.
- Create administrator and developer user accounts and verify authentication.

  
3. Technologies and environment
Component	Configuration
Cloud platform	Amazon Web Services (AWS)
Compute	Amazon EC2
Region	Asia Pacific (Sydney), ap-southeast-2
Operating system	Amazon Linux 2023, x86-64
Instance type	t3.micro
Root storage	20 GiB (lab configuration)
Java	Amazon Corretto 21
Jenkins	2.580.3, observed during the lab
Web interface	TCP 8080
Administration	SSH / EC2 Instance Connect (TCP 22)
Automation	Shell scripting and Declarative Pipeline

The Jenkins controller and built-in executor run on the same EC2 instance for this small learning lab. For production, use isolated build agents, HTTPS and stricter authorization.
5. Launch the EC2 instance
1. In EC2, select Launch instances and choose Amazon Linux 2023 (64-bit x86).
2. Name the instance Jenkins-Server, select the instance type and an RSA key pair.
3. Enable a public IPv4 address in a public subnet with internet routing.
4. Configure the root EBS volume and a dedicated security group.
5. Paste the installation script from [install-jenkins.sh](scripts/install-jenkins.sh) into Advanced details > User data.
6. Launch the instance and wait for it to become ready.
Security group
Type	Port	Source
SSH	22	Administrator's current public IPv4 /32
SSH	22	Regional EC2 Instance Connect managed prefix list
Custom TCP	8080	Administrator's current public IPv4 /32
The regional EC2 Instance Connect prefix list is com.amazonaws.ap-southeast-2.ec2-instance-connect. Public IP addresses and resource IDs are intentionally omitted. Do not open administrative ports or Jenkins to the entire internet.

6. Install and configure Jenkins
The included installation script is a reproducible reference for Amazon Linux 2023. It installs Java 21, configures the signed Jenkins LTS RPM repository, installs Jenkins, and enables its systemd service. It does not pin the Jenkins version; a later installation may use a newer release.

After cloud-init finishes, connect with EC2 Instance Connect and verify:
java -version
sudo systemctl status jenkins --no-pager
sudo ss -lntp | grep 8080
curl -I http://localhost:8080
Observed results: Jenkins was active and enabled, port 8080 was listening, and an unauthenticated local request returned HTTP 403. The response established that the HTTP service was reachable locally.


Initial setup
1. Access the Jenkins setup page at http://EC2_PUBLIC_IP:8080/ (lab endpoint; use HTTPS or a secure tunnel for credentials whenever possible).
2. Retrieve the initial administrator password privately from /var/lib/jenkins/secrets/initialAdminPassword.
3. Unlock Jenkins and install suggested plugins.
4. Create the first administrator account (jenkinsadmin).
5. Complete the instance configuration and open the dashboard.
Never publish the initial password, administrator/developer passwords, API tokens or private keys.


7. Freestyle project
Project: Jenkins_Explore_Project
1. Go to New Item, enter the project name and choose Freestyle project.
2. Set Source Code Management to None and leave automated triggers disabled.
3. Under Build Steps, select Execute shell.
4. Paste the commands from [freestyle-build.sh](scripts/freestyle-build.sh).
5. Save and select Build Now.
6. Open Build #1 and review Console Output.
The shell commands print a welcome message, build number, hostname, executing user, operating system and execution time.

Actual result: Build #1 — Finished: SUCCESS.

8. Declarative Pipeline project

Project: Jenkins_Pipeline_Project
1. Create a new item with type Pipeline.
2. In the Pipeline configuration, choose Pipeline script.
3. Paste the contents of the included Jenkinsfile.
4. Save the project, run Build Now, and inspect Console Output.

Stage	Demonstration	Result
Build	Prints build messages and runs hostname	Success
Test	Prints simulated test messages	Success
Deploy	Prints simulated deployment messages	Success

9. Jenkins user management
Jenkins' own user database was used to manage local accounts.
Username	Purpose	Result
jenkinsadmin	Initial administrator account	Created
developer	Demonstration developer account	Created; login confirmed

To create a user:
1. Open Manage Jenkins > Users (not the Security configuration page).
2. Select Create User.
3. Enter a username, unique password, display name and email address.
4. Save and confirm the user appears in the users list.
5. Use a separate private browser session to verify the developer can sign in

11. Final results
Requirement	Outcome
Launch Jenkins on AWS EC2	Completed
Jenkins service and HTTP access	Verified
Freestyle project creation and execution	SUCCESS
Pipeline project creation and execution	SUCCESS
Administrator and developer creation	Completed
Developer login	Confirmed by user
Restricted developer role	Not configured

- Amazon EC2 documentation
