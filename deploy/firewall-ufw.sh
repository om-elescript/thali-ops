#!/usr/bin/env bash
# Default deny, allow SSH first, then HTTP/HTTPS
sudo ufw default deny incoming
sudo ufw allow 22/tcp
sudo ufw allow 80,443/tcp
sudo ufw enable