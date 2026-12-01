#!/usr/bin/env bash

printf 'Enter the principal amount: '
IFS= read -r principal || exit 1

printf 'Enter the annual interest rate (%%): '
IFS= read -r rate || exit 1

printf 'Enter the time period in years: '
IFS= read -r years || exit 1

number='^([0-9]+([.][0-9]+)?|[.][0-9]+)$'
if ! [[ $principal =~ $number && $rate =~ $number && $years =~ $number ]]; then
    printf 'Enter a non-negative number for each input. Use a dot for decimals.\n' >&2
    exit 1
fi

LC_ALL=C awk -v principal="$principal" -v rate="$rate" -v years="$years" \
    'BEGIN { printf "Simple interest: %.2f\n", principal * rate * years / 100 }'
