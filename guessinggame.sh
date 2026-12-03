#!/usr/bin/env bash

count_files() {
  ls -1 | wc -l
}

play_game() {
  local target
  local guess=-1

  target=$(count_files)

  echo "How many files are in the current directory?"

  while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Enter your guess: " guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
      echo "Please enter a valid number."
    elif [[ "$guess" -lt "$target" ]]; then
      echo "Your guess is too low. Try again."
    elif [[ "$guess" -gt "$target" ]]; then
      echo "Your guess is too high. Try again."
    else
      echo "Congratulations! You guessed the correct number of files ($target)."
    fi
  done
}

play_game
