#!/bin/bash

PUSHGATEWAY_URL="http://localhost:9091"
AUTH="admin:admin"

echo "📤 Pushing custom metrics to Pushgateway..."

for i in {1..20}; do
    REQUEST_COUNT=$((RANDOM % 1000 + 100))
    RESPONSE_TIME="0.$((RANDOM % 999))"
    ERROR_RATE="0.0$((RANDOM % 99))"
    ACTIVE_USERS=$((RANDOM % 500 + 50))
    MEM1=$((RANDOM * 1000 + 50000000))
    MEM2=$((RANDOM * 2000 + 100000000))
    MEM3=$((RANDOM * 3000 + 200000000))
    
cat << METRICS | curl -s --data-binary @- -u "$AUTH" "$PUSHGATEWAY_URL/metrics/job/dummy_app/instance/server_$((i % 3 + 1))"
# TYPE http_requests_total counter
http_requests_total{method="GET",endpoint="/api/users"} $REQUEST_COUNT
http_requests_total{method="POST",endpoint="/api/orders"} $((REQUEST_COUNT / 2))
http_requests_total{method="GET",endpoint="/api/products"} $((REQUEST_COUNT * 2))
# TYPE http_response_time_seconds gauge
http_response_time_seconds{method="GET",endpoint="/api/users"} $RESPONSE_TIME
# TYPE error_rate gauge
error_rate{service="api"} $ERROR_RATE
# TYPE active_users gauge
active_users{region="us-east"} $ACTIVE_USERS
active_users{region="eu-west"} $((ACTIVE_USERS / 2))
active_users{region="ap-south"} $((ACTIVE_USERS / 3))
# TYPE app_memory_bytes gauge
app_memory_bytes{app="frontend"} $MEM1
app_memory_bytes{app="backend"} $MEM2
app_memory_bytes{app="database"} $MEM3
METRICS

    echo "  Pushed metrics batch $i/20"
    sleep 2
done

echo "✅ Done pushing metrics!"
