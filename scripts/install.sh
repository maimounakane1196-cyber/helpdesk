#!/bin/bash
set -e
chown -R ec2-user:ec2-user /opt/helpdesk
if [ ! -d /opt/helpdesk/venv ]; then
  sudo -u ec2-user python3 -m venv /opt/helpdesk/venv
fi
sudo -u ec2-user /opt/helpdesk/venv/bin/pip install -r /opt/helpdesk/requirements.txt
