#!/bin/bash

echo "🔥 Generating CPU load..."
# Generate CPU load for 60 seconds in background
timeout 60 yes > /dev/null &
timeout 60 yes > /dev/null &

echo "💾 Generating memory usage..."
# Allocate some memory
stress_mem() {
    dd if=/dev/zero of=/dev/null bs=1M count=100 2>/dev/null
}
for i in {1..5}; do stress_mem & done

echo "📊 Load generation started! Check Grafana dashboards."
echo "   This will run for about 60 seconds."
