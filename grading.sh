#!/bin/bash

EXPECT_OUTPUT=$1
STUDENT_OUTPUT=$2

while read WUSTL_KEY;
do
	git clone https://github.com/CSE2307SP26/$WUSTL_KEY.git
	cd $WUSTL_KEY
	git checkout cipher
	if git log --
	then
		javac Cipher.java
		java Cipher > STUDENT_OUTPUT
	fi
	
	if [ -f "STUDENT_OUTPUT"]
		if [ "STUDENT_OUTPUT" == "EXPECT_OUTPUT"];then
			echo "$WUSTL_KEY:1"
		else
			echo "$WUSTL_KEY:0"
	else
		echo "$WUSTL_KEY:0"
		fi
	fi
cd..
done



