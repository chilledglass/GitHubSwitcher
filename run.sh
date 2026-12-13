#!/bin/bash

configured="/tmp/gitswitcherconfig.dat"

if [ ! -f "$configured" ]; then
    printf "file doesnt exist!\n"
    
    printf "What will your first profile be called?\n"
    read -r firstProfile
    printf "What is its username?\n"
    read -r firstProfileName
    printf "What is its email?\n"
    read -r firstProfileEmail

    printf "\nWhat will your second profile be called?\n"
    read -r secondProfile
    printf "What is its username?\n"
    read -r secondProfileName
    printf "What is its email?\n"
    read -r secondProfileEmail

    printf "\nIs this data correct?\n"
    printf "First Profile: $firstProfile%s\nUsername: $firstProfileName%s\nEmail: $firstProfileEmail%s\n"
    printf "%s\nSecond Profile: $secondProfile%s\nUsername: $secondProfileName%s\nEmail: $secondProfileEmail%s\n"
    printf "Y/n?\n"
    read -r confirm

    if [ "$confirm" == "Y" ] || [ "$confirm" == "y" ] || [ "$confirm" == "" ]; then
        touch /tmp/gitswitcherconfig.dat
    elif [ "$confirm" == "N" ] || [ "$confirm" == "n" ]; then
        printf "Please run the script again\n"
    else
        printf "Invalid option!\n"
        exit
    fi
fi

if [ -f "$configured" ]; then
    printf "\nCurrent username:\n"
    git config user.name
    printf "Current email:\n"
    git config user.email
    printf "Please choose a profile:\n"
    printf "$firstProfile or $secondProfile?%s\n"

    read -r choice

    if [ "$choice" == "Personal" ] || [ "$choice" == "personal" ]; then 
        printf "Switching to Personal profile\n"
        git config --global user.name "$firstProfileName"
        git config --global user.email "$firstProfileEmail"
    elif [ "$choice" == "College" ] || [ "$choice" == "college" ]; then
        printf "Switching to College profile\n"
        git config --global user.name "$secondProfileName"
        git config --global user.email "$secondProfileEmail"
    elif [ "$choice" == "" ]; then
        exit
    else
        printf "Invalid option!"
    fi
fi