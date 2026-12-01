#!/bin/bash
SECRET_NUMBER=$(shuf -i 1-1000 -n 1)
NUMBER_OF_GUESSES=0
echo "Enter your username:"
read -r USERNAME
