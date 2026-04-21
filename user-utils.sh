#!/bin/bash

read -p "enter your user name : " input

output=`cat /etc/passwd | awk -F ':' '{print $1}' | grep $input`

if [[ $output == $input ]];
then
	echo "valid user"
else 
	echo "invalid user"
	exit 1
fi

