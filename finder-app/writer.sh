#!/bin/sh 

writefile="$1"
writestr="$2"

if [ $# -ne 2 ]
then 
	echo "Error: 2 arguments required"
	exit 1 
fi 

dirpath=$(dirname "$writefile")

mkdir -p "$dirpath"

echo "$writestr" > "$writefile"

if [ $? -ne 0 ]
then 
	echo "Error file not created"
	exit 1 
fi 

exit 0
