#!/bin/bash

# Define the input file
input_file="email_list.txt"

# Use grep to filter and display email addresses ending with "@gmail.com"
grep '@gmail\.com$' "$input_file"