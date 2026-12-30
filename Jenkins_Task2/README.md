Jenkins Task 2 — GitHub Integration & Email Notifications

Task Overview
This assignment demonstrates continuous integration (CI) using Jenkins hosted on AWS EC2. A Bash script is maintained in GitHub, and a Jenkins Freestyle project is configured to detect repository changes, execute the script and trigger email notifications containing build information.

Objectives
- Create and version-control a simple shell script using Git and GitHub.
- Configure a Jenkins Freestyle project on an AWS EC2 Linux instance.
- Connect Jenkins to the GitHub repository and monitor its main branch.
- Configure automatic build triggering using Poll SCM.
- Execute the script and trigger build email notifications through Gmail SMTP.

Technology Stack
AWS EC2 (Amazon Linux)	Jenkins server hosting
Jenkins	Continuous integration and build automation
Git & GitHub	Version control and source code hosting
Bash / Shell	Build script execution
Email Extension Plugin	Build email notifications
Gmail SMTP	Email transport

Implementation
1. AWS EC2 and Jenkins
An existing Amazon Linux EC2 instance in the Sydney (ap-southeast-2) region was used to host Jenkins. The instance and Jenkins service were verified as running.
sudo systemctl status jenkins --no-pager
The Jenkins application listens on port 8080. Administrative access should use a secure tunnel or HTTPS rather than submitting credentials over public HTTP.
2. Create and Push the Shell Script
The build.sh file was created inside the existing Jenkins_Task2 folder. It prints a welcome message, build number, server hostname, execution time and completion message.

Run the script locally from the assignment folder:
cd ~/Guvi-Tasks/Jenkins_Task2
bash build.sh
Commit and push the script:
git add build.sh
git commit -m "Added Jenkins Task-2 shell script"
git push origin main
3. Create a Jenkins Freestyle Project
1. Open the Jenkins dashboard and select New Item.
2. Enter the project name Jenkins_GitHub_Automation.
3. Select Freestyle project and continue to configuration.
4. Under Source Code Management, select Git.
5. Configure the repository and branch using the values below.
Setting	Value
Project name	Jenkins_GitHub_Automation
Project type	Freestyle
Repository URL	https://github.com/sunkariusha1999-ui/Guvi-Tasks.git
Branch specifier	*/main
Git credentials	Not required for this public repository
4. Configure Automatic Build Triggering
Under Triggers, enable Poll SCM and enter:
* * * * *
This schedule checks the configured repository for changes every minute. When Jenkins detects a new revision, it can schedule a build automatically. Poll SCM is used instead of a GitHub webhook in this configuration.
5. Configure the Build Step
Under Build Steps, select Execute shell and enter:
bash Jenkins_Task2/build.sh
Jenkins checks out the repository into its workspace, so the script path is relative to the repository root.
6. Configure Gmail Email Notifications
The Email Extension Plugin and Mailer Plugin were installed in Jenkins.

Navigate to Manage Jenkins → System → Extended E-mail Notification and configure Gmail SMTP:
Setting	Value
SMTP server	smtp.gmail.com
SMTP port	587
Encryption	TLS (STARTTLS)
Use SSL	Disabled
Authentication	Gmail username and Google App Password stored in Jenkins Credentials
The sender and recipient are configured using valid email addresses. Passwords and actual email addresses are intentionally omitted from the public documentation.

7. Configure Post-build Email Action
In Jenkins_GitHub_Automation → Configure → Post-build Actions, add Editable Email Notification.
- Set the recipient list to the intended email address.
- Configure the email subject and content to include the build number and build status.
- Use the Always email trigger and the Recipient List recipient provider.
- Enable build log attachment if required for the assignment.
- Save the configuration.
- 
Example notification subject:
Jenkins Build #${BUILD_NUMBER} - ${BUILD_STATUS} - ${PROJECT_NAME}
Build Output and Email Trigger
Jenkins successfully checked out the main branch and executed Jenkins_Task2/build.sh. The console output for build #5 showed the following relevant lines (personal identifiers omitted):
+ bash Jenkins_Task2/build.sh
Welcome to Jenkins Task-2
GitHub and Jenkins Integration
Build Number: 5
Server Hostname: [EC2 hostname]
Build Execution Time: [execution timestamp]
Build completed successfully!
Email was triggered for: Always
Sending email for trigger: Always
Sending email to: [configured recipient]
Finished: SUCCESS
The console output verifies that the Jenkins build completed successfully and that the post-build email notification was triggered.



Results
EC2-hosted Jenkins	Running and verified
Shell script	Created, committed and pushed to GitHub
Jenkins Git integration	Verified repository checkout
Poll SCM	Configured for one-minute polling
Script execution	Successful (build #5)
Jenkins email notification	Always trigger executed






Course: GUVI DevOps
Assignment: Jenkins Task 2
