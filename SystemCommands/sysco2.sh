# vara=$(wc -l < ./filea.txt)
# echo vara $vara
# if [["$vara" -gt 16]]; then
#     echo Yes
# else  
#     echo No  
# fi
############################
# read -r val
# if [[ "$val" =~ ^-?[0-9]+$ ]]; then
# 	if [ "$val" -ge 0 ]; then
# 		echo "PNUM"
# 	elif [ "$val" -lt 0 ]; then
# 		echo "NNUM"
# 	fi
# else
# 	echo "STRING"
# fi
##########################
# min="$1"
# max="$1"
# for i in "$@";
# do
# 	if [ $i -gt $max ]; then
# 		max=$i
# 	fi
# 	if [ $i -lt $min ]; then
# 		min=$i
# 	fi
# done
# echo "minimum: $min; maximum: $max;"
############################
# for ((i=1; i<="$2"; i++));
# do
# 	echo "$1*$i=$(($1*$i))"
# done
#############################
# for i in {1..9}
# do 
# 	if [ $i -lt 3 ] || [ $i -gt 7 ]; then
# 		echo $i is out of range
# 	fi
# 	if [ $i -ge 3 ] && [ $i -le 7 ]; then
# 		echo $i is in the range
# 	fi
# done
######################################
# let a1=$1+1; echo a1: $a1
# let "a2 = $1 + 2"; echo a2: $a2
# b=$[ $a2 + 3 ]; echo b: $b
# expr $b + 4;
# expr "$b + 5";
# c=$( expr $b + 6); echo c: $c
# d1=$(( $c + 7 )); echo d1: $d1
# (( d1++ )); echo d2: $d1
###############################
# echo "this is path  $PATH"
# i=0
# IFS=: 	# Internal field seperater. Here, seperates the $PATH with ":"
# for n in $PATH;
# do 
# 	echo $i $n
# 	(( i++ ))
# done
###############################
# a=5.1
# b=2.4
# c=4
# d=$(bc -l << EOF 	# EOF 
# scale=5
# ( $a + $b) ^ $c
# EOF
# )
# echo $d
################################
# echo What do u do in free time?
# read vara
# case $vara in 
# 	[mM]ovies)
# 		echo woooho cinemaaa
# 		;;
# 	read)
# 		echo if only we could read all in the world T_T
# 		;;
# 	*)
# 		echo tell me more
# 		;;
# esac
################################
# i=10
# while [ $i -le 10 ]
# n=10
# do
# 	echo 1while-0if: i=$i, n=$n
# 	while [ $n -ge 6 ]
# 	do
# 		echo 2while-0if: i=$i, n=$n
# 		if [ $n -ge 7 ] && [ $n -le 9 ]; then
# 			echo 2while-1if: i=$i, n=$n brother continue
# 			(( n-- ))
# 			continue
# 		fi
# 		if [ $n = 6 ] && [ $i = 7 ]; then
# 			echo 2while-2if breaks the loop above this loop. i=$i, n=$n
# 			break 2
# 		fi
# 		(( n-- ))
# 	done
# 	(( i-- ))
# done
#################################
# while [ -n "$1" ] 		# Return true if string length of $1 is non-zero
# do
# 	echo arugument is $1			
# 	shift
# done
################################
# # This did not work for some reason W7-L2
# #!/bin/bash		
# echo leaving old shell
# exec xterm
# echo entered new shell
###############################
# cmd1="date"; cmd2="+%d-%B-%Y";
# eval $cmd1 $cmd2		# 16-December-2026
################################
# #!/bin/bash
# usage1()
# {
# 	echo $0 str1 str2
# }
# swap1()
# {
# 	echo $2 $1
# }
# if [ $# -lt 2 ]; then
# 	usage1
# 	exit 1
# fi
# swap1 $1 $2
# # We can use these fnxns in another file(abc.sh) also like this:
# source archive.sh
# swap1 ekam dwi
# #################################
# while getopts "ab:c:" vara;
# do
# 	case "${vara}" in 
# 		a)
# 			echo hello
# 			;;
# 		b)	
# 			barg=${OPTARG}
# 			echo how are u $barg?
# 			;;
# 		c)
# 			carg=${OPTARG}
# 			echo imfine $carg
# 			;;
# 		*)
# 			echo u tryin to say somethin
# 			;;
# 	esac
# done
###################################
# select i in {A..B}{1..5}
# do
# 	case $i in 
# 		A1 | A2 | A3)
# 			echo small
# 			;;
# 		A4 | A5 | B1)
# 			echo correct
# 			break
# 			;;
# 		B2 | B3 | B4 | B5)
# 			echo big
# 			;;
# 	esac
# done
# # input: 8  ; output: big
###############################
# crontab -e # (This requires permission). Write the command in terminal, then 
# # 32 * * * * cd mysysco/sysco/folder1 && ./archive.sh in the page that opens
# # (min, hour, date, day, month) . 
# echo "--------------------" >> mylog.txt
# echo Logging started >> mylog.txt
# date >> mylog.txt
# echo Logging finished >> mylog.txt
# echo ------------------------ >> mylog.txt
#################################
# # # sed - stream editor
# sed -e "" temp.txt # "" is for command. Blank means temp.txt is printed as is.
# sed -n -e "" temp.txt # suppress the automatic printing of temp.txt
# sed -n -e "5p" temp.txt # print nothing except 5th line
# sed -n -e '5!p' temp.txt # print everything except 5th line. USE ONLY SINGLE QUOTES to pass the command directly to sed instead of being treated as escape character by the shell. ! is escape character?
# sed -n -e '$p' temp.txt # print the last line only
# sed -n -e '$!p' temp.txt # print everything except the last line
# sed -n -e '=; 5,8p' temp.txt # print line numbers and print lines 5-8
# sed -n -e '5,8{=;p}' temp.txt # print only lines and line numbers from 5-8
# sed -n -e '2~3p' temp.txt # print every third line from 2
# sed -n -e '2~3!p' temp.txt # print everything except above
# sed -n -e '/in place/p' temp.txt # print lines that contain "in place"
# sed -n -e '/in place/!p' temp.txt # print lines that don't contain "in place"
# sed -n -e '/adobe/,+2p' temp.txt # print the next 2 lines from first "adobe"
# sed -e '/microsoft/d' temp.txt # delete lines that contain "microsoft", only for terminal, not in acutal file.
# sed -e '1,5d' temp.txt # delete lines from 1-5, not in actal file
# sed -e '$d' temp.txt # delete last line, but not in actual file
# sed -e '3,$d' temp.txt # delete from 3 to last line.
# sed -e '3,$!d' temp.txt # delete everything except above
# sed -e 's/microsoft/MICROSOFT/g' temp.txt # Replace microsoft with MICROSOFT
# sed -e '1s/linux/LINUX/g' temp.txt # Replace "linux" from 1st line
# sed -e '2,$s/in place/in lieu/g' temp.txt # Replace from 2nd to last line
# sed -E -e '2,6s/^L[[:digit:]]+/mx/g' temp.txt # Extended Replace L{2..6} with mx
# sed -E -e '2,6s/^L[[:digit:]]//g' temp.txt # Same as above but replace with NULL
# sed -E -e '2,/place/s/^L[[:digit:]]/mx/g' temp.txt # From 2nd line to whichever line has the first "place"
# sed -E -e '2~3!s/^L[[:digit:]]/mx/g' # Everything except (every 3rd line from 2nd line)
# sed -E -e '/text/,/video/s/^L[[:digit:]]+/mx/g' temp.txt # From the line having "text" to the line having "video"
# sed -e '4i yo' -e '8a yen' temp.txt #insert yo at 4th and yen at the 9th line
# sed -e '/microsoft/i yo' -e '/gimp/a yen' temp.txt # after "microsoft" and before "gimp" line
# sed -e '/microsoft/c yo' temp.txt # Replace "microsoft" line with yo
##############################################
# x=$1
# for (( i=2; i<$x; i++ ));
# do
# 	if (( $x % $i == 0 )); then
# 		echo False
# 		exit 1
# 	fi
# done
# echo True
###########################################
# numarr=(1 2 5 9)
# sum=0
# for i in "${numarr[@]}";
# do
# 	(( sum += "$i" ))
# done
# echo $sum
######################################
# read -a num
# case "$num" in
# 	1 | 8) echo "SUNDAY";;
# 	2) echo MONDAY;;
# 	3) echo TUESDAY;;
# 	4) echo WEDNESDAY;;
# 	5) echo THURSDAY;;
# 	6) echo FRIDAY;;
# 	*) echo SATURDAY;;
# esac
#####################################
# # AWK
# #!/usr/bin/gawk -f
# BEGIN{
#     print "The BEGIN Line";
# }
# {
#     print "the default line";
# }
# END{
#     print "The END Line";
# }
####################################
# #!/usr/bin/awk -f
# BEGIN{
#     print "The BEGIN Line";
# }
# {
#     print $0 ": serial no. of the current line/record=" FNR "; no. of fields/words in the line="NF";"
# }
# END{
#     print "The END Line"
# }
######################################
# #!/usr/bin/awk -f
# BEGIN{
#     print "The BEGIN Line";
# }
# /[[:alpha:]]/{  #     if the record contains alpha. also, [[:alnum:]]
#         print "---alpha--"$0
# }
# $1 ~ /[[:digit:]]/{     # only if the first field is alpha
#         print "---digit--"$0
# }
# END{
#     print "The END Line"
# }
########################################
# # We can do all this directly from the terminal like this:
# cat filea.txt | awk -F":" '{print "ahoy" $0}'
#########################################
# #!/usr/bin/awk -f
# BEGIN {
#         print "Fee Payment Report"
# }
# {
#         if ($1 ~ /[[:alpha:]]{2}[[:digit:]]{2}[[:alpha:]][[:digit:]]{3}/) {
#                 roll=$1
#                 paid=$2
#                 studf[roll]=paid

#         }
# }
# END {
#         sum=0
#         count=0
#         cutoff=21500
#         for (i in studf) {
#                 sum+=studf[i]
#                 count++
#                 if (studf[i] < cutoff) {
#                         print i " paid only " studf[i]
#                 }
#         }
#         avg=sum/count
#         print "total = "sum
#         print "avg = " avg
# }
################################








