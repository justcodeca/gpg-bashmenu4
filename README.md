# gpg-bashmenu4
gpg bash terminal menu

Here is the terminal menu that is displayed when the bash shell file is run with for example the below command


    bash ./gpg-menu4p.sh test.txt.pgp youremail@domain.com


    echo "============================="
    echo "      GPG USER MENU          "
    echo "============================="
	echo "1. Choose filename for operation"
    echo "2. Encrypt file - and Display Date and Time"
    echo "3. Decrypt file"
    echo "4. Import-key - "
    echo "5. List files - Current Directory"
	echo "6. List Directories - Current Directory"
    echo "7. Exit"
    echo "============================="


When the menu appears , you can use option 1 to choose the filename to work with, even thoug you specified one on the commandline ( the commandline file will work for decryption)
for this first version , you must still specify a file to work with on the commandline, or at least provide a first argument becuase the second argument is the recipient email argument which is used for gpg functions.
This recipient email would normally be your email that refers to your encryption key.

You need to have your key imported with the import command for gpg functions to work.

note - you normally have to use bash for this gpg menu to work properly

 
