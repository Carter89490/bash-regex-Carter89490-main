#!/bin/bash
# Define the input file
input_file="email_list.txt"
# Use sed to extract and display domain names
DOMAINS=$(sed -n 's/^[^@]*@\([a-zA-Z0-9][a-zA-Z0-9.-]*\.[a-zA-Z]\{2,\}\)$/\1/p' "$input_file" \
  | sed '/_/d' \
  | sort \
  | uniq)
# Sort the domain list and display only unique domain names
echo "$DOMAINS"