#!/bin/bash

echo "Starting Health Check..."

echo ""

echo "[1] Checking Cluster Nodes Status..."
kubectl get nodes

echo ""
echo "[2] Checking Pods Issues..."
kubectl get pods --all-namespaces | grep -E "CrashLoopBackOff|Error|ImagePullBackOff|Pending|Failed|Unknown"

echo ""
echo "[3] Checking Restart Counts..."
kubectl get pods -A | awk '$5 > 3'

echo ""
echo "[4] Checking Disk Usage..."
df -h | awk '$5+0 > 80 {print "WARNING: " $0}'

echo ""
echo "[5] Checking Memory Usage..."
free -h

echo ""
echo "[6] Checking Failed Events..."
kubectl get events -A --sort-by=.lastTimestamp | tail -20

echo ""
echo "Health Check Completed."

