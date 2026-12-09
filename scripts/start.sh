#!/bin/bash
set -e
systemctl daemon-reload
systemctl enable helpdesk
systemctl restart helpdesk
systemctl reload nginx || systemctl restart nginx
