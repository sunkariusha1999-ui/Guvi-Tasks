# GUVI – Linux File Permissions Task

## Objective

Create a text file at `/home/demo.txt` and modify its permissions according to the specified requirements.

## Technologies Used

- AWS EC2
- Amazon Linux
- Bash Shell
- Git and GitHub

## Required Permissions

| User | Permission | Numeric Value |
|---|---|---|
| Owner | Read, Write, Execute | 7 |
| Group | Read, Write | 6 |
| Others | Read | 4 |

## Commands Used

```bash
sudo touch /home/demo.txt
sudo chown ec2-user:ec2-user /home/demo.txt
echo "GUVI Linux File Permission Task" > /home/demo.txt
cat /home/demo.txt
ls -l /home/demo.txt
chmod 764 /home/demo.txt
ls -l /home/demo.txt
stat -c '%a %A %U %G %n' /home/demo.txt
```

## Result

- File path: `/home/demo.txt`
- Numeric permission: `764`
- Symbolic permission: `-rwxrw-r--`

## Conclusion

The text file was created successfully, and its permissions were modified using the chmod command. The owner has read, write and execute permissions, the group has read and write permissions, and other users have read-only permission.
