#!/bin/sh

filedir="$1" 
searchstr="$2"

if [ $# -ne 2 ]
then 
	echo  "Error 2 arguments required"
	exit 1
fi
	
if [ ! -d "$filedir" ]
then 
	echo "Error $filedir is not a directory"
	exit 1
fi

num_files=$(find "$filedir" -type f | wc -l)

num_matches=$(grep -r "$searchstr" "$filedir" 2>/dev/null | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_matches"

exit 0
