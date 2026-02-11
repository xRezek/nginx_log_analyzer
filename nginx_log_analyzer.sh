#!/usr/bin/env bash

file=${1}

print_help() {
  cat <<EOF
Usage: $0 <path_to_nginx_log_file>

This script analyzes Nginx access logs and displays:
- Top 5 IP addresses by number of requests
- Top 5 most requested paths
- Top 5 HTTP status codes
- Top 5 user agents

Options:
  -h, --help    Show this help message and exit
EOF
}

main(){

  if [[ "$file" == "-h" || "$file" == "--help" ]]; then
    print_help
    exit 0
  fi

  # Check file
  if [[ -z "$file" ]]; then
    echo "Error: No log file provided."
    print_help
    exit 1
  fi

  if [[ ! -f "$file" ]]; then
    echo "Error: File not found or not readable: $file"
    exit 1
  fi

  echo "Top 5 IP addresses with the most requests:"

  awk '{print $1}' "$file" \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -5 \
  | awk '{printf "%s - %d requests\n", $2, $1}'

  echo ""

  echo "Top 5 most requested paths:"
  awk '{print $7}' "$file" \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -5 \
  | awk '{printf "%s - %d requests\n", $2, $1}'

  echo ""

  echo "Top 5 response status codes:"
  awk '{print $9}' "$file" \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -5 \
  | awk '{printf "%s - %d requests\n", $2, $1}'

  echo ""

  echo "Top 5 user agents:"
  awk -F\" '{print $6}' $file \
  | sort \
  | uniq -c \
  | sort -nr \
  | head -5 \
  | awk '{ r=""; for(i=2;i<=NF;i++) r=r $i " "; printf "%s - %s requests\n", r, $1}' 

}

main