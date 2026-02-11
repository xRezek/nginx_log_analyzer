# Nginx Log Analyzer

## Introduction
This script analyzes Nginx access logs and generates a report showing:
 * the top 5 IP addresses by number of requests
 * the top 5 most requested paths
 * the top 5 most frequent HTTP status codes
 * the top 5 user agents

 **Requirements:**
 - awk
 - sort
 - uniq
 - head
 - Nginx access log in default format

Example piece of logs:
```
138.68.248.85 - - [04/Oct/2024:00:03:22 +0000] "GET /v1-health HTTP/1.1" 200 51 "-" "DigitalOcean Uptime Probe 0.22.0 (https://digitalocean.com)"
45.76.135.253 - - [04/Oct/2024:00:03:23 +0000] "GET /v1-health HTTP/1.1" 200 51 "-" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 (StatusCake)"
```

> Note: Values are for example only. Your log may differ.


## How It Works

The script parses the log file and extracts:
1. Extract fields from log (IP, path, status code, user agent)
2. Count occurrences using awk, sort, and uniq
3. Sort results and select top 5 for each category
4. Display the final report


## Installation guide

 ### Step 1 
 **Clone repository** 

 ```
 git clone https://github.com/xRezek/nginx_log_analyzer.git
 cd nginx_log_analyzer
 ```

 ### Step 2
 **Make the script executable**
 ```
 chmod +x nginx_log_analyzer.sh
 ```

 ### Step 3
 **Run the script**
 ```
 ./nginx_log_analyzer.sh <path_to_nginx_log_file>
 ```

 #### Example output
 ```
Top 5 IP addresses with the most requests:
178.128.94.113 - 1087 requests
142.93.136.176 - 1087 requests
138.68.248.85 - 1087 requests
159.89.185.30 - 1086 requests
86.134.118.70 - 277 requests

Top 5 most requested paths:
/v1-health - 4560 requests
/ - 270 requests
/v1-me - 232 requests
/v1-list-workspaces - 127 requests
/v1-list-timezone-teams - 75 requests

Top 5 response status codes:
200 - 5740 requests
404 - 937 requests
304 - 621 requests
400 - 192 requests
"-" - 31 requests

Top 5 user agents:
DigitalOcean Uptime Probe 0.22.0 (https://digitalocean.com) - 4347 requests
Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 - 513 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 - 332 requests
Custom-AsyncHttpClient - 294 requests
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36 - 282 requests
 ```

>Note: counts may vary depending on your log file

This project is based on the Nginx Log Analyzer challenge from [roadmap.sh](https://roadmap.sh/projects/nginx-log-analyser) and demonstrates log parsing and aggregation with standard Unix tools.
