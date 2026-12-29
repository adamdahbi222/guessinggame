#!/usr/bin/env bash
# Guess how many files are in the current directory

function count_files {
    ls -p | grep -v / | wc -l
}

files=$(count_files)

echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a positive whole number."
    elif (( 10#$guess < files ))
    then
        echo "Your guess is too low. Try again."
    elif (( 10#$guess > files ))
    then
        echo "Your guess is too high. Try again."
    else
        break
    fi
done

echo "Congratulations! You guessed it: there are $files files."
