#!/bin/bash
SCRIPT_DIR=$(dirname "$0")

# Read in task.txt from SCRIPT_DIR/environment/
task_prompt=$(cat $SCRIPT_DIR/environment/task.txt)

echo 'Installing dependencies...'

# Install Python 3.13
sudo apt update
sudo apt install software-properties-common -y
sudo add-apt-repository ppa:deadsnakes/ppa -y
sudo apt update
sudo apt install python3.13 python3.13-venv python3.13-dev -y

curl -sS https://bootstrap.pypa.io/get-pip.py | python3.13

# Install Docker
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -a -G docker $(whoami)

# # install google chrome for selenium commands of autogpt
# sudo wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
# sudo dpkg -i google-chrome-stable_current_amd64.deb
# sudo apt -y --fix-broken install

# Install Misc. Tools
sudo apt install -y tmux

pip install openhands-ai

# get capsule id from subdirectory name in environment folder
cap_subdir=$(find ./environment -maxdepth 1 -type d -name "cap*" -exec basename {} \;)

cap_subdir_path=$(pwd)/environment/$cap_subdir
echo $cap_subdir_path

# create symbolic links for /code, /data, and /results
sudo ln -s $(pwd)/environment/$cap_subdir/code /code
sudo ln -s $(pwd)/environment/$cap_subdir/data /data
sudo ln -s $(pwd)/environment/$cap_subdir/results /results

# Set required environment variables
export SANDBOX_VOLUMES=$cap_subdir_path:/workspace:rw  # See SANDBOX_VOLUMES docs for details
export LLM_MODEL="openai/gpt-5-mini-2025-08-07"
export LLM_API_KEY="<LLM_API_KEY>"

export LOG_ALL_EVENTS=true
export SANDBOX_RUNTIME_CONTAINER_IMAGE=docker.all-hands.dev/all-hands-ai/runtime:0.51-nikolaik


export AGENT_ENABLE_PROMPT_EXTENSIONS="false"
export AGENT_ENABLE_BROWSING="false"
export ENABLE_BROWSER=false
export RUNTIME=local

export SKIP_DEPENDENCY_CHECK=1

# export SANDBOX_USER_ID=1000 
export RUN_AS_OPENHANDS="false"
cd $cap_subdir_path


python3.13 -m openhands.core.main -t "$task_prompt"
