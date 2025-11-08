#!/usr/bin/env bash
set -euo pipefail

# for Amazon Linux / Ubuntu approach:
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb -O /tmp/amazon-cloudwatch-agent.deb
sudo dpkg -i /tmp/amazon-cloudwatch-agent.deb || true

# minimal JSON config (customize path and metrics)
cat > /tmp/cw-config.json <<JSON
{
  "agent": { "metrics_collection_interval": 60, "run_as_user": "root" },
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          { "file_path": "/home/ubuntu/app/app.log", "log_group_name": "hello-app-logs", "log_stream_name": "{instance_id}" }
        ]
      }
    }
  }
}
JSON

sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
  -a fetch-config -m ec2 -c file:/tmp/cw-config.json -s
