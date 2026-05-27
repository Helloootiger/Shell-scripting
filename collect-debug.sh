#!/bin/bash

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUTPUT_DIR="artifact/incident-$TIMESTAMP"

mkdir -p "$OUTPUT_DIR"

echo "Collecting Cluster Diagnostics..."

kubectl get nodes >> "$OUTPUT_DIR/nodes_status.txt"
kubectl get pods -A >> "$OUTPUT_DIR/pods_status.txt"
kubectl get events -A >> "$OUTPUT_DIR/events.txt"


for ns in $(kubectl get ns --no-headers | awk '{print $1}')
do
    kubectl get pods -n $ns --no-headers | awk '{print $1}' | while read pod
    do
        kubectl logs -n $ns $pod > "$OUTPUT_DIR/${ns}_${pod}.log" 2>/dev/null
    done
done

echo "Diagnostics collection completed. Output saved to $OUTPUT_DIR"