#!/bin/bash

echo "Personal or College?"

read -r choice

if [ "$choice" == "Personal" ] || [ "$choice" == "personal" ]; then 
    echo "Switching to Personal profile"
    git config --global user.name "personal"
    git config --global user.email "personal@example.com"
elif [ "$choice" == "College" ] || [ "$choice" == "college" ]; then
    echo "Switching to College profile"
    git config --global user.name "college"
    git config --global user.email "college@example.com"
else
    echo "Invalid choice"
fi