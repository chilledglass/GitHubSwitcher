#!/bin/bash

clear
configured="$HOME/.gitswitcherconfig.dat"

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
    printf "Y/n? (Type 'e' to exit)\n"
    read -r confirm

    if [ "$confirm" == "Y" ] || [ "$confirm" == "y" ] || [ "$confirm" == "" ]; then
        declare -p firstProfile firstProfileName firstProfileEmail secondProfile secondProfileName secondProfileEmail > "$configured"
        printf "Saved config!\n"
    elif [ "$confirm" == "N" ] || [ "$confirm" == "n" ]; then
        printf "Please run the script again\n"
        rm -f "$configured"
        exec bash "$0"
        exit
    elif [ "$confirm" == "E" ] || [ "$confirm" == "e" ]; then
        printf "Exiting..."
        rm -f "$configured"
        exit
    else
        printf "Invalid option!\n"
        rm -f "$configured"
        exit
    fi
fi

if [ -f "$configured" ]; then
    source "$configured"
    printf "\nCurrent username:\n"
    git config user.name
    printf "Current email:\n"
    git config user.email
    printf "\nTo edit config type 'edit'\n"
    printf "\nPlease choose a profile:\n"
    printf "$firstProfile or $secondProfile?%s\n"

    read -r choice
    clear

    if [ "$choice" == "$firstProfile" ]; then 
        printf "Switched to %s profile!\n" "$firstProfile"
        git config --global user.name "$firstProfileName"
        git config --global user.email "$firstProfileEmail"
        printf "Closing in 3 seconds... CTRL+C to cancel"
        sleep 3
        exit
    elif [ "$choice" == "$secondProfile" ]; then
        printf "Switched to %s profile!\n" "$secondProfile"
        git config --global user.name "$secondProfileName"
        git config --global user.email "$secondProfileEmail"
        printf "Closing in 3 seconds... CTRL+C to cancel"
        sleep 3
        exit
    elif [ "$choice" == "edit" ] || [ "$choice" == "Edit" ] || [ "$choice" == "E" ] || [ "$choice" == "e" ]; then
        rm -f "$configured"
        exec bash "$0"
    elif [ "$choice" == "" ]; then
        exit
    else
        printf "Invalid option!"
    fi
fi