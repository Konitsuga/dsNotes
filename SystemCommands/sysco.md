# Commands
1. home directory = [cd ~], [cd]
2. parent directory = [cd ..]
3. present working directory = [pwd]
4) previous directory = [cd -]
5) list = [ls]
- list all = [ls -a]
- list long form = [ls -l]
- current time stamp = [date]
- specific calendar month = [cal Aug 1947]
- calendar in different orientation = [ncal]
- memory = [free]
- memory in human readable = [free -h]
- cp file1 file2 = creates file2(or overwrites) and copies file1 into it
- mv file2 file2a = rename(or overwrite) file2 into file2a
- mv file2 "file two" = rename(or overwrite) file2 into 'file two'
- rm file1 = removes file1
- rm -i file1 [prompt for remov  al of file1]
- alias rm="rm -i" [change the command rm to (rm -i)]
- alias [list of all aliases]
- unalias command1 [removes command mapped to command1]
- whoami [the name of the current user]
- file file1 [type of the file]
- touch file1 [updates the file to the latest  timestamp]
- less file1 [read file1 page by page]
- cat file1 [print the content of file1 in terminal screen]
- head -n 5 file1 [print the first 5 lines of file1]
- tail file1 [print the last 10  lines of file1]
- ls -ld directory1 [list long form of directory1]
- wc file1 [no.of lines, words, bytes in file1]
- which command1 [locates the command1 in the system]
- whatis command1 [describes command1 in a line, i.e. the first line of man page of that command]
- apropos who [searches for word who across the man page]
- man command1 [concise manual page for command1]
- info [index of  different commands]
- info command1 [indepth info about command1]
- stat file1 [information about file1 including filesize]
- du -h file1 [size of file1 in human readable]
- cat meminfo [prints info about the memory in terminal when in /proc directory]
- cat partitions [prints the partitions? in hardisk when in /proc directory]
- cat version [prints the linux version]
- df -h [better than cat version]
- uname -a [linux kernel version and architecture]
- lsb_release -a [linux version and codename] 
- ln file1 file3 [hardlink from file1 to file3]
- ln -s file2 file4 [softlink from file2 to file4]
- /sys/bus/usb/devices [usb devices connected to the system]
- free [memory usage/availability]
   
---
- command1; command2; [Each command will be executed one after other]
- command1 && command2 [command2 executes after command1 is successful]
- command1 || command2 [command2 will be executed iff command1 fails]
- command1 > file1 [overwrites(or creates) file1 by command1.]
- cat > file1 [overwrites( or creates) file1. Come out using [ctrl + D].]
- cat >> file1 [appends (or creates) file1]
- cat file1 [prints file1 in the terminal]
- date blah > file1 
- hwinfo [info of the hardware]
- ls -1 directory1 [print the names of the file/directory line by line]
- diff file1 file2 [difference bw file1 and file2 line by  line]
- apt-cache search word1 [searches word1 in all the packages' title and description]
- apt-cache pkgnames [lists all the packages that system knows about]
- apt-cache pkgnames | sort [displays packages in sorted order]
- apt-cache pkgnames nm [displays packages starting with "nm"]
- apt-cache show nmap [details of the nmap package]
- md5sum file1 [128bit code that is unique for the file, to ensure that file content in unchanged.]
- sha1sum file1 [>128bit code]
- sha256sum file1 [256bit code]

# File Types
- -- = Regular File # only single hyphen(-)
- d = Regular Directory
- l = Symbolic Link
- c = Character File (the terminal)
- b = Block file (the Hardisk)
- s = Socket File (for two way communication bw two devices on a network)
- p = Named Pipe [read only data, unsendable data]

# File Descriptors
|code| name| feature|
|--|--|--|
|0| stdin|standard input (from keyboard)|
|1| stdout| standard output (inside system)|
|2|stderr| standard error (on the screen)|
---
- cat > file1 [write in file1 using input from keyboard]
- cat blah 2> file1 [write the error directly in file1]
- date blah > file1 2> file2 [write the date in file1, write the error in file2.]
- ls ./ blah > file1 2>&1 [list the content names inside the current directory into file1 and also write the error becuase of the "blah" in the same file1. "2>>" instead of "2>&" does not work.]
- command1 | command2 [command1 as an input of command2]
- ls directory1 | less [read the contentnames of directory1]
- command1 | tee -a file1 [append in file 1 and also print on the screen]
- command > file1 >2 /dev/null [send the error to the blackhole]

# Permission String
-
    - read r
    - write w
    - executable x
$$$$
-
    - First three characters = Owner Permissions
    - The next three characters = Group Permissions
    - The last three characters = Other Permissions
$$$$
-
    - 7 - (rwx)
    - 6 - (rw-)
    - 5 - (r-x)
    - 4 - (r--)
    - 3 - (-wx)
    - 2 - (-w-)
    - 1 - (--x)
$$$$
-
    - chmod u-x filename [remove executable permission from user]
    - chmod u+x filename [give executable permission to user]
    - chmod g+r filename [give reading permission to group]
    - chmod o-w filename [remove writing permission from others]
$$$$
-
    - chmod 700 filename [give permission 7 to user and 0 to group and 0 to other]

# Line Editor - ed
- `Buffer` means all the lines that are already in the file and the lines that are appended in the editor but not written in the file yet.
$$$$
| Feature | Command|
| :--- | :--- |
| Show the Prompt | P |
| Command Format | `[addr[,addr]]cmd[params]` |
| commands for location | `2 . $ % + - , ; /RE/` |
| name of the file| `f`
| exit the input prompt | `.` |
| current line| `.`|
| previous line| `-`|
| next line| `+`|
| last line| `$`|
| print the buffer | `%p`|
| current line to end line of buffer | `;p` |
| commands for editing | `f p a c d i j s m u` |
| *exectute a shell command* | `!command` |
| print date|  `!date`
| temporarily save date line in terminal(buffer)| `r !date` |
| write the buffer into file| `w` |
| edit a file | `e filename` |
| read file contents into buffer | `r filename` |
| read *command* output into buffer | `r !command` |
| write buffer to filename | `w filename` |
| mover the current line to 0th line | `m0`|
| undo the changes| `u`|
| delete the current line | `d`|
| quit | `q` |

# Editor - Vim 
- vimtutor [vim manual]
- u [undo changes]
- dd [delete/cut current line]
- nx [delete n characters including under the cursor]
- x [delete character under the cursor]
- dw [delete the word under the cursor if cursor is under the first char, otherwise delete the remaining character. ]
- yy [copy the current line]
- nyy [copy the next n lines including the current line]
- r [char] [replace char under the cursor with new char]
- :se nu [shows line numbering]
- :1,5s/line/LINE/ [substitute the first word "line" in each of the lines from 1 to 5]
- :1,5s/line/LINE/g [all the words "line" from 1 to 5]
- :%s/line/LINE/gci [case insensitive - asks permission]
- :%s/line/LINE/g [Replace everywhere]
- :%s/word1//g [delete all the word1 from the file]
- p [paste the copied/cut line]
- ctrl + f [scroll forward one screen]
- ctrl + b [scroll backward one screen]
- 0 [start of the current line]
- $ [end of the current line]
- nw [nth after word after the current word]
- w [beggining of next word]
- b [beggining of preceding word]
- :0 [first line in the file]
- :$ [last line in the file]
- :x [save the file and exit]
- :! command1 [run shell command1]
- :q! [exit without saving]

# Some important ports 
| Port | Service | Description | 
|---|---|---| 
| 21 | ftp | File transfer |
| 22 | ssh | Secure Shell | 
| 25 | smtp | Simple Mail Transfer Protocol | 
| 80 | http |Hypertext Tranfer Protocol | 
| 443 | https | Secure Hypertext Tranfer Protocol | 
| 631 | cups |Common Unix Printing System | 
| 3306 | mysql | MySQL database |

|Tool| Feature|
|--|--|
|ping|	Connectivity & Latency check|	Network Layer (ICMP)|	Host reachability and round-trip time (RTT)|
|traceroute|Each router hop along the path to a destination.
|nslookup|Simple Domain-to-IP or IP-to-Domain mapping.
|dig|Detailed DNS record data (A, MX, TXT, TTL, DNSSEC).
|whois|Domain ownership, registrar, creation, and expiration dates.
|ifconfig|Assigned IP addresses, MAC addresses, network interfaces, and status.
|netstat|Active network connections, listening ports, and routing tables.
|wireshark|Live raw network traffic and individual packet contents.
|wget|Download a file/website from the internet
**----------**
# What?
## What the hell is Symbolic Link and Hard Link?
    Something
ghjgjhjhjghjgjgghgj
## What is /dev/null file in the system?
    /dev/null is a file that acts as a black hole for the device. 
    Any input given inside this file is lost.

## What does this `bash -c "echo \$-"` do?
    Something

-------------------------
For Packages
-   Filename: package_version-revision_architecture.deb
-   Filename: pool/universe/n/nmap/nmap_7.91+dfsg1+really7.80+dfsg1-2ubuntu0.1_amd64.deb

Package priorities   
- required : essential to proper functioning of the system  
- important : provides functionality that enables the system to run well   
- standard : included in a standard system installation   
- optional : can omit if you do not have enough storage   
- extra : could conflict with packages with higher priority, has specialized requirements, install only if needed   

- sudo cat /etc/sudoers [seeing who has administrative privileges, can only be seen by superusers]
- /etc/apt [advance package tool directory- manages packages]
- authentication success/failure are logged in /var/log/auth.log file
- /etc/apt/sources.list contains locations from which debian packages are installed into system
- /etc/apt/sources.list.d 
- sudo apt-get install package1 [installs package1]
- sudo apt-get update [print the lists of packages that need to be updated]
- sudo apt-get upgrade [installs(updates) the packages from the above list]
- sudo apt autoremove [removes the packages that were came with the older version of packages but are no longer needed in the newer version ]
- sudo apt-get remove fortune [removes the package "fortune"]
- sudo apt-get reinstall package1 [reinstalls package1, used when package1 has some problem, or to install the newer version of package1]
- tail -n 100 auth.log [prints last 100 logs]
- /var/lib/dpkg manages deb packages installed from internet
- dpkg -l pattern1 [List all packages whose names match pattern1]
- dpkg -L package1 [List installed files that came from package1]
- dpkg -s package1 [Report the status and description about what package1 does; same as `apt-cache show`]
- dpkg -S pattern1 [which package brought a particular file]
- man dpkg -query
- dpkg-query -W -f'${Section} ${binary:Package}\n' | less [list packages in the format: sectionName packageName]

- ps --forest [prints running processes in parent-child form]
- sleep 30 [pause the terminal for 30 seconds]
- help coproc [To learn more about any shell feature, here coproc]
- coproc sleep 30 [`sleep 30` runs in the background]
- sleep 30& [similar to `coproc sleep 30`]
- fg [makes the background process onto foreground ]
- kill -9 49 [kill the process having PID=49]
- ctrl+c [kills the foreground process]
- ctrl+z [suspend(not kill) or background the current process. Can be put again using `fg`]
- type command1 [prints if it is /user/bin/command1 or a shell builtin]
- echo $$ [tells the PID of the current shell]
- history [commands used in the last few days with its serial_number]
- !serial_number1 [executes the command associated with the serial_number]
- echo $? [returns "0" if the last command was executed successfully otherwise 1-255. Returns exit/status code]
- ps [processes owned by the current user running inside the current shell/terminal]
- ps --forest [sames as `ps` but in parent-child format]
- ps auxf [detailed version of ps --forest]
- ps -e [system-wide processes]
- exit integer1 [sets exit/status code to (integer1%256)]
- bc [bench calculator: terminal's calculator]
- tee file1 [writes in stdout(screen) and file1]

|å|ß|
|--|--|
| . | Any single character except null or newline |
| * | Zero or more of the preceding character / expression |
| [ ] | Any of the enclosed characters; hyphen (-) indicates character range |
| ^ | Anchor for beginning of line or negation of enclosed characters |
| $ | Anchor for end of line |
| \ | Escape special characters |
| \{n,m\} | Range of occurances of preceding pattern at least n and utmost m times |
| \(\) | Grouping of regular expressions |

# Special characters (ERE)
| å|∫|
|--|--|
| {n,m} | Range of occurances of preceding pattern at least n and utmost m times |
| () | Grouping of regular expressions |
| + | One or more of preceding character / expression |
| ? | Zero or one of preceding character / expression |
| \| | Logical OR over the patterns |

|command|feature|command|feature|
|--|--|--|--|
| [[:print:]] | Printable  character| [[:blank:]] | Space / Tab |
| [[:alnum:]] | Alphanumeric | [[:space:]] | Whitespace |
| [[:alpha:]] | Alphabetic | [[:punct:]]  | Punctuation |
| [[:lower:]] | Lower case | [[:xdigit:]] | Hexadecimal |
| [[:upper:]] | Upper case | [[:graph:]] | Non-space |
| [[:digit:]] | Decimal digits | [[:cntrl:]] | Control characters |

# Backreferences

* `\1` through `\9`
* `\n` matches whatever was matched by nth earlier paranthesized subexpression
* A line with two occurances of hello will be matched using:
  `\(hello\).*\1`

# BRE operator precedence

| Level | Operator / Description |
| :--- | :--- |
| **highest** | `[. .]` `[==]` `[::]` char collation |
| | `\metachar` |
| | `[ ]` Bracket expansion |
| | `\( \)` `\n` subexpressions and backreferences |
| | `*` `\{ \}` Repetition of preceding single char regex |
| | Concatenation |
| **lowest** | `^` `$` anchors |

# ERE operator precedence

| Level | Operator / Description |
| :--- | :--- |
| **highest** | `[. .]` `[==]` `[::]` char collation |
| | `\metachar` |
| | `[ ]` Bracket expansion |
| | `( )` grouping |
| | `*` `+` `?` `{ }` Repetition of preceding regex |
| | Concatenation |
| | `^` `$` anchors |
| **lowest** | `\|` alternation |


#
- grep 'string1' file1 [prints all lines having 'string1' in file1]
- grep -n 'string1' file1 [prints the line number and the line having 'string1']
- cat file1 | grep 'string1' [same as above]
- cat file1 | grep 'S.n' [e.g. 'Ramesh Singh']
- cat file1 | grep '.am' [There should be some character before 'am'. eg1: 'Nambiar Reddy'; eg2: 'Mary Manickam']
- cat file1 | grep '.am$' ['am' is at the end of the line. e.g. 'Mary Manickam']
- cat file1 | grep '.am\b' ['am' is at the end of the word. e.g. 'Mary Manickam']
- cat file1 | grep '.am\b' ['Mar' is at the start of the word. e.g. 'Mary Manickam']
- cat file1 | grep 'he[lyo]' [The string should contain 'he' then any of the characters in 'lyo']
- cat file1 | grep '\.' [Should contain '.' ; e.g. 'Charles M. Singh']
- cat file1 | grep -i 'string1' [case insensitive]
- cat file1 | grep 'w.*z' ['wiz', 'wingz']
- cat file1 | grep 'string[1-4]' [must be in range 1 to 4. eg. 'string3']
- cat file1 | grep 'string[^1-4]' [must not be in range 1 to 4.  eg. 'string7']
- cat file1 | grep 'M\{3\}' [M should appear at least 3 times together.]
- cat file1 | grep 'M\{3,5\}' [M should appear >=3 and <=5 times together.]
- cat file1 | grep '\(am\)\{2\}' ['am' must be 2 times together]
- cat file1 | grep '\(am\)\2' [different from the above ]
- cat file1 | grep "^\(#\|'\)" [print the lines that start with either # or ']
- cat file1 | grep '[[:alnum:]]' [prints the line which has either or both apha, numeric characters in it.]
- cat file1 | grep '^[[:digit:]]' [the line which has first character digit]
- cat file1 | grep '[^[:cntrl:]]' [the lines which doesn't have any control character]
- cat file1 | grep '[^[:punct:]]$' [for no puctuation at end of the line]
---------
- cat file1 | egrep 'M+' [at least one 'M' in the line.]
- cat file1 | egrep '(ma)+' [at least one 'ma' in the line.]
- cat file1 | egrep '^M+' [First character in the line should be 'M' and there should be at least one 'M' in the line.]
- cat file1 | egrep '\b[[:digit:]]{6}\b' [exactly six digits]
- cat file1 | egrep '(string1 | string2)' [either string1 is present or string2 in the line.]
- cat file1 | egrep '^$' [prints the empty lines]
- cat file1 | egrep -v '^$' [skips  the empty lines]
- cat file1 | egrep -o 'pattern1' [prints only the pattern1 instead of the entire line]
-------
- cut -c 2-5 file1 [prints from the 2nd to the 5th character of each line]
- cut -d ';' -f 2 [prints the 2nd field seperated by the delimitor ';']
------------------------------
- find [pathnames] [conditions]
- find directory1 -name pattern [Match filenames against pattern in directory1]
- find . -name "*.jpg" -exec ls -sh {} \; [find files that satisfy the name "*.jpg" then execute the command "ls -sh {};" to them. "ls -sh {} \;" lists files where s represents disk size alloted to the file in human(h) readable, {} replaces the path, and \; is the finish cue for the -exec command instead of for the find command]
- find -type c [Match files by type code (e.g., c for character file, d for directory, l for symbolic link).]
- find -atime +n [Files accessed +n (more than n) or -n (less than n) days ago.]
- find -ctime +n [Files changed +n (more than n) or -n (less than n) days ago.]
- find directory1 -mtime +n [Files data/contents modified inside directory1]
- find -regex pattern [Match filenames using a regular expression; combine with -regextype posix-basic, posix-egrep, etc.]
- find -exec command {} \; [Run a command using {} as a placeholder for the filename.]
- find -print [Print the full path name of matching files.]
-------
- find . [finds every file/directory in current directory]
- find . -type d [types of directories in current directory]
- find . -type f -name "test.txt" [returns the types of all the files having the name "test.txt"]
- find . -maxdepth 1 -type f -name "*.jpg" [return only the directories upto 1st depth and not its further subdirectories]
- find . -type f -name "tes*" [returns the types of all the files having the name starting from "tes"]
- find . -type f -iname "tes*" [for case-insensitive searching]
- find . -type f -mmin -10 [finds files that were modified <10 mins ago]
- find . -type f -mmin +1 -mmin -5 [finds files that were modified >1 and <5 mins ago]
- find . -type f -mtime +1 -mtime -5 [in days]
- -mmin -mtime -amin -atime -cmin -ctime
- find . -size +5M [searches for files >5MB]
- find . -perm 777 [searches for files having 777 permissions]
- find directory1 -type d -exec chmod 775 {} + [group all found paths of all the directories inside directory1 and execute chmod 775 once.]
- find . -type f -name "*.jpg" -maxdepth 1 -exec rm {} + [only delete .jpg files of the current directory]
-------------------------------------
delete this if not in brain before week6
<!-- ### echo $
| Code | Meaning |
| --- | --- |
| `0` | Success |
| `1` | Failure |
| `2` | Misuse |
| `126` | Command cannot be executed |
| `127` | Command not found |
| `130` | Processes killed using `Control+C` |
| `137` | Processes killed using `kill -9 <pid>` |
----
### `echo $-`
| Flag | Meaning |
| --- | --- |
| `h` | Locate and hash commands |
| `B` | Brace expansion enabled |
| `i` | Interactive mode |
| `m` | Job control enabled |
| `H` | `!` style history substitution enabled |
| `s` | Commands are read from `stdin` |
| `c` | Commands are read from arguments | -->

-----------------
- echo '$USERNAME' [single quote does not interpret]
- echo '\$USERNAME' [does not interpret]
- $PWD [prints present working directory]
- $0 [current shell/script name]
- $$ [shell process ID]
- $HOME [prints Home directory]
- $PATH [displays directories that are used to search for commands]
- set [prints everything in the terminal]
- ksh [goes into the ksh shell]
- ps -f [current terminal process, includes PPID column]
- ps -e [all processes, doesn't include PPID]
- ps -ef [all processes, including PPID]
- echo ${!var1*} [prints shell variables starting with var1]
- echo ${#var1} [prints the length of the value of var1 if present otherwise 0]
- echo ${var1#pattern1} [prints the ]
- [[ -v var1 ]]; echo $? [prints 0 if var1 is present else 1]
- [[ -z ${var1} ]]; echo $? [prints 0 if var1 is absent else 1]
- echo ${var1:="string1"} [if var1 is not set, set "string1" as the value and display it, else display the original one]
- echo ${var1:-"str1"} [if var1 is set, display it, else display "str1"]
- echo ${var1:+"str1"} [if var1 is set, display it, else display NULL]
- echo ${var1:5:4} [display the 4 characters after skipping the the first 5]
- echo ${var1: -4:3} [take the last 4chars of var1 and print the first 3]
- echo ${var1#str1} [prints the value of var1 where str1 is removed from the beggining]
- echo ${var1%%.*}X{var1##*.} [if var1=abcde.jpg.txt.mp4 it prints abcdeXmp4]
- echo ${var1%str1} [prints the value of var1 where str1 is removed from the end]
- echo ${var1/str1/str2} [print value of var1 where first str1 is replaced with str2]
- echo ${var1//str1/str2} [print value of var1 where all str1 are replaced with str2]
- echo ${var1/#str1/str2} [print value of var1 where 1st str1 is replaced with str2]
- echo ${var1/#*str1/str2} [print value of var1 where everything upto last str1 is replaced with str2]
- echo ${var1,} [print var1 where 1st character is replaced by its lowercase]
- echo ${var1,,} [print var1 where all chars are replaced by its lowercase]
- echo ${var1^} [print var1 where 1st char is replaced by its uppercase]
- echo ${var1^^} [print var1 where all chars are replaced by its uppercase]
- declare -i var1 [only integer can be assigned to var1; -u=uppercase, -l=lowercase, -r=readonly]
- declare +i var1 [integer restriction removed; +u, and +l works; +r doesn't work]
- declare -A arr1 [declare arr1 as an associative(-A) array]
- arr1["a"]="value" [set value of element with index “a” in the array]
- echo "${arr1["a"]}" [Value of element with index “a” in the array]
- echo "${#arr1[@]}" [Number of elements in the array]
- echo "${!arr1[@]}" [Display all Indices used]
- echo "${arr1[@]}" [Display values of all elements of the array]
- unset "arr1["a"]" [Delete element with Index “a” in the array]

- declare -a arr [declare arr as an indexed(-a) array]
- arr[0]="value" [set value of element with index 0 in the array]
- echo "${arr[0]}" [Value of element with index 0 in the array]
- echo "${#arr[@]}" [Number of elements in the array]   
- echo "${!arr[@]}" [Display all Indices used]   
- echo "${arr[@]}" [Display values of all elements of the array]   
- unset "arr[2]" [Delete element with Index 2 in the array]   
- arr+=("value") [Append an element with a value to the end of the array] 

- export var1 [exports var1 variable from parent to child shell]
- var1=`date` [command1 inside ` . Here, the value of var1 will always be same as it was at the time of assinging]
- var1=$(date) [same as above ]
- date +"%d %B %Y" [prints current date as, 27 November 2026]
- date +"%d %B %m" [prints current date as, 27 November 11]

---------------------
### Compression
1. These methods does not work greatly on smaller file sizes (in Bytes)
2. bzip2 > gzip > compress [time taken to compress]
3. compress > gzip > bzip2 [size of compressed file]
- tar -cvf folder2.tar folder2/ [bundles the files or folders in .tar format]
- tar -xvf folder2.tar [untars]
- ls -lh [see the size of the file in human]
- bzip2 folder2.tar [method1]
- bzip2 -d folder2.tar.bz2 [unzip]
- gzip folder2.tar [method2] 
- gunzip folder2.tar.gz [unzip]
- compress folder2.tar [method3]
- uncompress folder2.tar.Z

### make
1. Write the content inside the codeblock in the make.file
```
BACKUPDIR=/home/gphani/backup                   # Sets the destination directory path where the backup will be stored
DATESTAMP:=$(shell date +"%Y-%m-%d_%H.%M")      # Captures the current date and time (YYYY-MM-DD_HH.MM) into a variable
TARBALL=backup_$(DATESTAMP).tar                 # Defines the archive filename using the generated timestamp
backup: file1 file2                             # Defines the 'backup' target and lists 'file1' and 'file2' as prerequisites
	@echo "Backing up file1 file2 to $(DATESTAMP)" # Prints a status message to the terminal without echoing the command itself (@)
	tar -cvf $(TARBALL) file1 file2    # Creates (-c) a verbose (-v) tar archive file (-f) containing file1 and file2
	@ls -l $(TARBALL)                               # Displays detailed file info (size, permissions, timestamp) of the created archive silently
	mv $(TARBALL) $(BACKUPDIR)                      # Moves the newly created tar archive into the target backup directory
```
2. mkdir backup
3. touch file1
4. touch file2
5. cp oldfile1 file1
6. cp oldfile2 file2
7. make -f make.file backup
8. ls -l backup     # shows the backuped file in the directory backup
9. date >> file1    # modifying just so that file1 can be backuped again
10. make -f make.file backup    # backsup second time

--------
- printf "my home is %s" $HOME [without new line at the end]
- echo -n "my home is $HOME" [without new line at the end]
- printf "my home is %s\n" $HOME [with new line at the end]
- echo "my home is $HOME" [with new line at the end]
- read var [input from terminal is stored as var]

- $0 [name of the shell program]
- $# [number of arguments passed]
- $1 or ${1} [first argument. braces are preffered.]
- ${11} [eleventh argument]
- $* or $@ [all arguments at once]
- "$*" [all arguments as a single string]
- "$@" [all arguments as separate strings]

-------for, case, if-else, while, until, function------
```
for var in list     # for (a in array) { }     # for (i = 1; i < n; i++) { }
do
    commands
done
```
```
case var in
pattern1)
    commands
    ;;
pattern2)
    commands
    ;;
esac
```
```
if condition
then 
    commands
fi
```
OR
```
if condition; then
    commands
fi
```
```
while condition
do
    commands
done
```
```
until condition     # commands are executed only if condition returns false
do
    commands
done
```
```
myfunc() 
{
    commands
}
myfunc      # calling myfunc fnxn
```
---------
test exprn     e.g. test -e file
[ exprn ]      e.g. [ -e file ]
[[ exprn ]]    e.g. [[ $ver == 5.* ]]
(( exprn ))    e.g. (( $v ** 2 > 10 ))
command        e.g. wc -l file
pipeline       e.g. who | grep "joy" > /dev/null
! negation     e.g. ! [ $a = $b ] # space after !
---------
Used in conditional statements:
- test -e file1 [True if file1 exists]
- test -f file1 [True if file1 exists and file1 is a file]
| Flag | Description |
| --- | --- |
| `-e` | file exists |
| `-f` | file is a file |
| `-d` | file is a directory |
| `-r` | file is readable |
| `-s` | file is not empty |
| `-w` | file is writable |
| `-x` | file is executable |
| `-O` | file is owned by current user |
| `-G` | file default group matches current user's |

- `[ ]`     {`[ -e file1 ]`identical to the command `test -e file1`}
- `[[ ]]`   {for advanced strings, patterns, and files. e.g. `[[]]`}
- `(( ))`   {for arithmetic and numeric comparisons. e.g `(())`}
----------------------------
#! [ shebang to determine which interpreter runs the file. e.g `#!/usr/bin/env python3` or `#!/bin/bash` ]
CHECK THIS COMMAND: `less .bashrc`
