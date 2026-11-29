#!/usr/bin/env bash

# Simple Interest Calculator
# Computes simple interest and total amount from user input:
# Principal (P), Rate of Interest (R), and Time Period (T in years).

read -r -p "Enter the principal amount: " principal
read -r -p "Enter the rate of interest (% per year): " rate
read -r -p "Enter the time period (in years): " time

# Validate that inputs are positive numbers (integers or decimals)
number_regex='^[0-9]+(\.[0-9]+)?$'
if ! [[ "$principal" =~ $number_regex && "$rate" =~ $number_regex && "$time" =~ $number_regex ]]; then
  echo "Error: Please enter valid non-negative numbers for principal, rate, and time." >&2
  exit 1
fi

# Calculate simple interest: SI = (P * R * T) / 100
simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total_amount=$(awk -v p="$principal" -v si="$simple_interest" 'BEGIN { printf "%.2f", p + si }')

echo "Simple Interest: $simple_interest"
echo "Total Amount (Principal + Interest): $total_amount"
