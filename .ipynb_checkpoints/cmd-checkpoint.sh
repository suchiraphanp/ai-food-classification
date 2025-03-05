#!/bin/bash

while getopts "U:P:f:" flag
do
  case "${flag}" in
    U) EMAIL=${OPTARG};;
    P) PASS=${OPTARG};;
    f) FILE=${OPTARG};;
  esac
done

# Set default values if variables are empty
if [[ -z $PASS ]]; then
  PASS=""
fi

if [[ -z $FILE ]]; then
  FILE="$HOME/.ssh/id_ed25519"
fi

# Ensure the SSH directory exists
mkdir -p ~/.ssh

cd ~/.ssh || exit
pwd

# Generate SSH key
ssh-keygen -t ed25519 -C "$EMAIL" -N "$PASS" -f "$FILE"

# Start SSH agent and add key
eval "$(ssh-agent -s)"
ssh-add "$FILE"
ssh-add -l
cat "$FILE.pub"
