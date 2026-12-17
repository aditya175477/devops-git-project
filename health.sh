#!/bin/bash
mkdir -p logs
{
  echo "Health check: $(date)"
  uptime
  free -h
  df -h /
} | tee -a logs/health.log
