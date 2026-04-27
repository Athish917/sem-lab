#!/bin/bash

echo "Enter first number:"
read num1

echo "Enter operator (+, -, *, /):"
read op

echo "Enter second number:"
read num2

if [ "$op" = "+" ]; then
    result=$(echo "$num1 + $num2" | bc)

elif [ "$op" = "-" ]; then
    result=$(echo "$num1 - $num2" | bc)

elif [ "$op" = "*" ]; then
    result=$(echo "$num1 * $num2" | bc)

elif [ "$op" = "/" ]; then
    result=$(echo "scale=2; $num1 / $num2" | bc)

else
    echo "Invalid operator"
    exit 1
fi

echo "Result = $result"