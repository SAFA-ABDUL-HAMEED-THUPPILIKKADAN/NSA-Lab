#!/bin/bash

if [ $# -eq 1 ]
then
    username="$1"
else
    echo "Enter username:"
    read username
fi

count=$(who | grep -c "$username")

if [ $count -gt 0 ]
then
    echo "User '$username' is logged in ($count session(s))"
else
    echo "User '$username' is not logged in"
fi
