
#!/bin/bash

set -e

echo "===================================="
echo " Installing Ansible and AWS SDK"
echo "===================================="

# Update package repositories
sudo apt update

# Install Python dependencies
sudo apt install -y python3-full python3-venv python3-pip

# Create virtual environment
VENV_PATH="/opt/ansible-venv"

if [ ! -d "$VENV_PATH" ]; then
    sudo python3 -m venv "$VENV_PATH"
fi

# Upgrade pip
sudo "$VENV_PATH/bin/pip" install --upgrade pip

# Install Ansible and AWS SDK
sudo "$VENV_PATH/bin/pip" install ansible boto3 botocore

# Verify installation
echo ""
echo "===================================="
echo " Installation Verification"
echo "===================================="

"$VENV_PATH/bin/ansible" --version

"$VENV_PATH/bin/python" -c \
"import ansible, boto3, botocore; print('Ansible:', ansible.__version__); print('Boto3:', boto3.__version__); print('Botocore:', botocore.__version__)"

echo ""
echo "Installation completed successfully!"
echo "Activate environment using:"
echo "source /opt/ansible-venv/bin/activate"

source /opt/ansible-venv/bin/activate
