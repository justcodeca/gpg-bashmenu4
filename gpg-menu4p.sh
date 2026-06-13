#!/bin/bash
# load the bashfunctions source file
source ./bashfunctions1o.sh
source ./create-filename-choice5.sh


# ****************  An example commandline , you can also mostly use the menu other then for recipient
# cmdline ->  bash ./gpg-menu4p.sh test.txt.pgp youremail@domain.com
# *****************

# -------------------------------------------------
# main function body - call to main at end of script
main() {

  
  input_filename=$1	# this is the file name with the .pgp extension - ie test.txt.pgp


  # set your recipient email here , plan to add this to menu in the future or on the cmdline
  #recipient="youremail@domain.com"
  # below added cmd arg #2 to be recipient email for now

  recipient=$2

  
  # Display the menu options

  while true; do
  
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


  read -p "Enter your choice [1-7]: "  mycase
  case $mycase in
     1) echo "You selected - choose filename"
			 	filename_main  # this is sourced in create-filename-choice file
			  echo ""
			  echo "Selected file returned to menu->: $selected_filename"
			  echo ""
			  echo "-> setting input_filename variable to selected file"
			  echo ""
			  input_filename=$selected_filename
			  read -p "File selection complete, hit any key to continue"  testanswer
				;;
	 2) echo "You selected Encrypt";
         enc_gpg $input_filename $recipient $output_filename
				echo "Current Date and Time:";date
				echo ""
				read -p "Encrypt complete, hit any key to continue"  testanswer
			  ;;
     3) echo "You selected Decrypt"
				# User_input calls the decrypt function in the bashfunctions sourced file
				User_input $input_filename $recipient 
				#echo " Decrypt complete, back to menu"
				echo ""
				read -p "Decrypt complete, hit any key to continue"  testanswer
				;;
     4) echo "You selected Import-key"
				import_gpg_key $input_filename
				echo ""
				read -p "Key import complete, hit any key to continue"  testanswer
			   ;;
	 5) echo "You selected List files"
				list_pgpdocs "."		# ie current directory
				echo ""
				read -p "List files - complete, hit any key to continue"  testanswer
				echo "back to main menu"
				;;
	 6) echo "You selected list directories"
				list_dirs
				echo ""
				read -p "List directories complete, hit any key to continue"  testanswer
				;;
     7) echo "Exiting"
				exit
				;;
      *)
          echo "Invalid option! Please enter a number between 1 and 4."
          ;;
  esac

	 # Add an empty line for spacing before the menu reprints
   echo ""

  done


}
# end main function - you need to call main at the end of this script
# ------------------------------------------------




# call the main function at end of script, this is because all the functions must be declared
# before any code that calls them is executed
# so setup the script first with functions first
# still working on this need to clean all this up

# this is the official end of the script with the main function call
# ==============================================================================
# SCRIPT EXECUTION ENTRY POINT
# ==============================================================================
# This triggers the execution, passing all script arguments ($@) to main.
main "$@"

# echo the exit status of main ?
echo $?    # Exit status


# you can also put functions in a secondary file, say called bashfunc.sh
# and source it using apparently - source ./bashfunc.sh


