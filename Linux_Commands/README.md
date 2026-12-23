# Shell Task 1 – Linux File and Directory Management

## Project Overview

This project demonstrates fundamental Linux shell commands, file and directory management, file concatenation, bulk file creation, file renaming, and timestamp-based file sorting using AWS EC2.

The implementation includes reusable Bash shell scripts to automate both assigned tasks.

## Technologies Used

- AWS EC2
- Amazon Linux 2023
- Bash Shell
- Linux Commands
- GitHub

## Task 1: File and Directory Management

### 1. Create a Directory

```bash
mkdir my_folder
cd my_folder
pwd
```

### 2. Create Two Text Files

```bash
echo "Hello, Welcome to GUVI DevOps." > my_file.txt

echo "I am learning Linux Shell Commands." > another_file.txt
```

### 3. Concatenate File Contents

```bash
cat another_file.txt >> my_file.txt
```

### 4. Display Updated Content

```bash
cat my_file.txt
```

Expected output:

```text
Hello, Welcome to GUVI DevOps.
I am learning Linux Shell Commands.
```

### 5. List All Files and Directories

```bash
ls -la
```

## Task 2: Bulk File Creation and Renaming

### 1. Create a Separate Directory

```bash
mkdir bulk_files
cd bulk_files
```

### 2. Create 20 Text Files

```bash
for i in {01..20}
do
    touch "file_$i.txt"
    sleep 1
done
```

The sleep command provides a time interval between file creations.

### 3. Verify the File Count

```bash
ls -1 *.txt | wc -l
```

Expected output: 20 files.

### 4. Rename the First Five Files to .yml

```bash
for i in {01..05}
do
    mv "file_$i.txt" "file_$i.yml"
done
```

### 5. Verify File Extensions and Counts

```bash
ls -1 *.yml | wc -l
ls -1 *.txt | wc -l
ls -1 | wc -l
```

| File Type | Count |
|---|---:|
| YML files | 5 |
| TXT files | 15 |
| Total files | 20 |

### 6. Display the Latest Five Created Files

```bash
ls -1t --time=birth | head -n 5
```

Expected output:

```text
file_20.txt
file_19.txt
file_18.txt
file_17.txt
file_16.txt
```

The birth-time option sorts files by creation time when supported by the filesystem.

## Shell Script Automation

Two reusable Bash scripts are included:

| Script | Description |
|---|---|
| task1.sh | Automates directory creation, text file creation, concatenation and listing |
| task2.sh | Automates bulk file creation, renaming, counting and sorting |

### Execution Permissions

```bash
chmod +x task1.sh task2.sh
```

### Execute the Scripts

```bash
./task1.sh
./task2.sh
```

## Project Structure

```text
Shell_Task1/
├── README.md
├── task1.sh
├── task2.sh
├── my_folder/
│   ├── my_file.txt
│   └── another_file.txt
├── bulk_files/
│   ├── file_01.yml to file_05.yml
│   └── file_06.txt to file_20.txt
└── Screenshots/
```

## Commands Used

| Command | Description |
|---|---|
| mkdir | Creates directories |
| cd | Changes the working directory |
| pwd | Displays the current directory |
| echo | Prints or writes text |
| cat | Displays and concatenates file contents |
| touch | Creates empty files |
| mv | Moves or renames files |
| ls | Lists files and directories |
| wc | Counts lines |
| head | Displays the first specified number of lines |
| sleep | Introduces a time delay |
| chmod | Modifies file permissions |
| for | Repeats commands using a loop |

## Implementation and Output Screenshots

All implementation and verification screenshots are available in the [Screenshots](./Screenshots/) directory.

The screenshots demonstrate:

- AWS EC2 shell environment
- Directory and text file creation
- File concatenation
- File listing
- Creation of 20 text files
- Renaming the first five files
- Latest five created files
- Shell script creation and execution

## Learning Outcomes

- Understanding Linux file and directory management
- Working with input and output redirection
- Concatenating text files
- Automating repetitive tasks using Bash loops
- Renaming multiple files
- Sorting files based on timestamps
- Managing shell script execution permissions
- Documenting practical implementations using GitHub
