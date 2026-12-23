## TASK Overview

This project demonstrates shell scripting, HTTP status code monitoring, conditional statements, and text processing using Bash on AWS EC2.

The assignment consists of two tasks:

- Monitoring the HTTP response of the GUVI website and displaying a success or failure message.
- Performing conditional text replacement using the Linux sed command.

## Technologies Used

- AWS EC2
- Amazon Linux 2023
- Bash Shell
- curl
- sed
- Linux Commands
- GitHub

## Task 1: HTTP Status Code Monitoring

### Objective

Create a shell script to retrieve the HTTP status code of guvi.in and display a success or failure message based on the response.

### Check the HTTP Status Code

```bash
curl -L -s -o /dev/null -w "%{http_code}\n" https://guvi.in
```

### Shell Script – http_status.sh

```bash
#!/bin/bash

URL="${1:-https://guvi.in}"

echo "Checking website: $URL"

HTTP_CODE=$(curl -L -s -o /dev/null -w "%{http_code}" \
    --connect-timeout 10 --max-time 30 "$URL")

CURL_STATUS=$?

echo "HTTP Status Code: $HTTP_CODE"

if [ "$CURL_STATUS" -ne 0 ]; then
    echo "Failure: Unable to connect to the website."

elif [[ "$HTTP_CODE" == 2[0-9][0-9] ]]; then
    echo "Success: Website is accessible."

else
    echo "Failure: Website returned HTTP status $HTTP_CODE."
fi
```

### HTTP Status Code Classification

| Status Code | Description |
|---|---|
| 2xx | Successful response |
| 3xx | Redirection |
| 4xx | Client error |
| 5xx | Server error |
| 000 | No HTTP response received |

### Provide Execution Permission

```bash
chmod +x http_status.sh
```

### Test the Success Condition

```bash
./http_status.sh
```

Expected output when the website returns HTTP 200:

```text
Checking website: https://guvi.in
HTTP Status Code: 200
Success: Website is accessible.
```

### Test the Failure Condition

```bash
./http_status.sh https://httpbin.org/status/404
```

Expected output:

```text
Checking website: https://httpbin.org/status/404
HTTP Status Code: 404
Failure: Website returned HTTP status 404.
```

Actual HTTP responses may vary depending on network connectivity and website availability.

## Task 2: Conditional Text Replacement

### Objective

Replace all occurrences of the word "give" with "learning" from the fifth line until the end of a file, only in lines containing the word "welcome".

### Input File – input.txt

```text
welcome to GUVI, we give knowledge.
We give importance to education.
welcome students, we give support.
We give opportunities to everyone.
welcome to DevOps, we give training.
We give practical assignments.
welcome learners, we give skills.
welcome everyone, we give and give support.
We give career guidance.
welcome to Linux, we give experience.
```

### Display Input with Line Numbers

```bash
cat -n input.txt
```

### Perform Conditional Replacement

```bash
sed '5,$ { /\bwelcome\b/ s/\bgive\b/learning/g; }' input.txt
```

### Command Explanation

| Syntax | Description |
|---|---|
| sed | Stream editor for text processing |
| 5,$ | Selects lines from the fifth line to the end |
| /\bwelcome\b/ | Matches lines containing the whole word welcome |
| s | Performs substitution |
| \bgive\b | Matches the whole word give |
| learning | Replacement word |
| g | Replaces all occurrences in eligible lines |

### Shell Script – text_replace.sh

```bash
#!/bin/bash

cd "$(dirname "$0")" || exit 1

INPUT_FILE="input.txt"
OUTPUT_FILE="output.txt"

if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file does not exist."
    exit 1
fi

echo "Original file content:"
cat -n "$INPUT_FILE"

echo
echo "Performing conditional text replacement..."

if sed '5,$ { /\bwelcome\b/ s/\bgive\b/learning/g; }' \
    "$INPUT_FILE" > "$OUTPUT_FILE"; then

    echo
    echo "Modified file content:"
    cat -n "$OUTPUT_FILE"

    echo
    echo "Success: Text replacement completed."
    echo "Output saved in $OUTPUT_FILE"
else
    echo "Failure: Text replacement failed."
    exit 1
fi
```

### Execute the Script

```bash
chmod +x text_replace.sh
./text_replace.sh
```

### Expected Output File – output.txt

```text
welcome to GUVI, we give knowledge.
We give importance to education.
welcome students, we give support.
We give opportunities to everyone.
welcome to DevOps, we learning training.
We give practical assignments.
welcome learners, we learning skills.
welcome everyone, we learning and learning support.
We give career guidance.
welcome to Linux, we learning experience.
```

### Verify the Replacement

```bash
diff -u input.txt output.txt
```

### Result Analysis

| Lines | Result | Reason |
|---|---|---|
| 1–4 | Unchanged | Before the fifth line |
| 5 | Modified | Contains welcome and give |
| 6 | Unchanged | Does not contain welcome |
| 7 | Modified | Contains welcome and give |
| 8 | Modified | Both occurrences of give are replaced |
| 9 | Unchanged | Does not contain welcome |
| 10 | Modified | Contains welcome and give |

The replacement is case-sensitive and matches whole words. The original input file is preserved, and the modified content is stored in output.txt.

## Project Structure

```text
Shell_Task2/
├── README.md
├── http_status.sh
├── text_replace.sh
├── input.txt
├── output.txt
└── Screenshots/
```

## Commands Used

| Command | Purpose |
|---|---|
| curl | Sends HTTP requests |
| sed | Performs text processing |
| echo | Displays messages |
| cat | Displays file contents |
| chmod | Modifies file permissions |
| diff | Compares file contents |
| if / elif / else | Implements conditional logic |
| ls | Lists project files |
| nano | Creates and edits files |

## Implementation and Output Screenshots

All implementation and verification screenshots are available in the [Screenshots](./Screenshots/) directory.

The screenshots demonstrate:

- AWS EC2 environment verification
- HTTP status code retrieval
- HTTP status shell script
- HTTP success condition
- HTTP failure condition
- Original input file
- Conditional sed command execution
- Text replacement shell script
- Modified output
- File comparison
- Final project files

## Learning Outcomes

- Understanding HTTP status codes
- Monitoring website responses using curl
- Implementing Bash conditional statements
- Handling network connection failures
- Performing conditional text replacement using sed
- Working with line ranges and regular expressions
- Using whole-word pattern matching
- Comparing original and modified files
- Automating Linux operations using shell scripts
- Documenting DevOps assignments using GitHub
**Platform:** AWS EC2 – Amazon Linux 2023

**Status:** Implementation Completed
