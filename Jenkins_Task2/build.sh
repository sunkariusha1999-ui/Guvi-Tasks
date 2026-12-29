#!/bin/bash
set -e

echo "Welcome to Jenkins Task-2"
echo "GitHub and Jenkins Integration"
echo "Build Number: ${BUILD_NUMBER:-Local}"

echo "Server Hostname:"
hostname

echo "Build Execution Time:"
date

echo "Build completed successfully!"