#!/bin/bash
# deploy_python_app.sh
# Script to deploy a Python web app on Amazon Linux EC2 with Gunicorn

echo "=== Updating System Packages ==="
sudo yum update -y

echo "=== Installing Python 3 and pip ==="
sudo yum install python3 -y
sudo yum install python3-pip -y

echo "=== Checking Git Installation ==="
git -v || echo "Git not found. Installing..."
sudo yum install git -y

echo "=== Cloning Python Application Repository ==="
sudo git clone <url>
ls
cd pythonapp/

echo "=== Creating Virtual Environment ==="
python3 -m venv myenv
sudo python3 -m venv myenv

echo "=== Activating Virtual Environment ==="
sudo bash myenv/bin/activate

echo "=== Installing Python Dependencies ==="
sudo pip install -r requirements.txt

echo "=== Running the App Locally (Test) ==="
python3 app.py

echo "=== Deploying App with Gunicorn (Production Server) ==="
sudo gunicorn --bind 0.0.0.0:5000 app:app --daemon

echo "=== Testing with curl ==="
curl localhost

echo "=== Script Completed ==="
echo "Now open http://<your-ec2-public-ip>:5000 in your browser to verify the app"
