#!/bin/bash

# . source.sh this file from main bash shell file - ie . ./bashfunctions1.sh
# ie - source ./bashfunctions1e.sh
# theres no main function here as its expected to be a . sourced file

# this is an alternate main function to run, maybe could be called ref_main or something
# could be generalized possibly - to run common requirements like check inputs and run something
alt_main() {
    local just_a_temp_3     # you cannot have an empty function in bash

}


# vars passed like - enc_gpg var1 var2 "var three"  ...
# 1=input_filename,2=email,3=outputfile
# ie enc_gpg decrypt.txt md@gmail.com encrypt4d.txt.pgp or pass $var ..etc

# **** encrypt gpg function
# arg $1 is input filename, arg $2 is email, arg $3 is output filename ( for now - arg 1 and 3 are the same, so only arg $1 is needed)
enc_gpg(){
	local lp_input_filename=$1
	local lp_email=$2
	local lp_output=$1.pgp
	
	# gpg key must be imported before you can encrypt to the email
	# need to rplace email with lp_email variable
	
	gpg -o $lp_output --openpgp --symmetric -r $lp_email -e $lp_input_filename
	

#	change to this once tested 
#  gpg -o $lp_output --openpgp --symmetric -r $lp_email -e $lp_input_filename

}
# END OF enc_gpg function



# **** decrypt gpg function
# arg $1 is input filename, arg $2 is email 

dec_gpg() {
	local lp_input_filename=$1
	local lp_email=$2
	# need to trim the .pgp off the filename below - ie - test.txt.pgp becomes test.txt
	# ie output=${1:0:-4} ie ${variable:unknown:remove 4 characters}
	local lp_output=${1:0:-4}
	
	# this is original decrypt below - other then --mdc-error issue
	#gpg -o $output -r $recipient --openpgp -d $input
	
	gpg -o $lp_output -r $lp_email --openpgp -d $lp_input_filename




}
# **** end of dec_gpg function



# ***** gpg import function

import_gpg_key() {

# change filenam later or use $1
#$input=./test.asc, ie $1 would be the filename of the key file to import

#gpg --import $input
	  echo "this is filename to import " $1
    gpg --import $1

}
# ***** end of import_gpg_key function


# The function list_pgpdocs lists all files with a gpg or pgp 
# extension in the current directory - pass filename arg
# ie $input - ie "test" or set $input to "." for current directory
# ie - use ->     list_pgpdocs $input
list_pgpdocs() {
    # need to modify this - find *.gpg *.pgp -type f | wc -l
    
    ls -l $1/*.pgp $1/*.gpg $1/*.txt
}

# end script function - put cleanup commands here
end_script() {
echo "in end script function"
  exit 0
}


# function to check for user input - needs to be updated to be in a function
User_input() {
  
  echo "do you wish to continue?"


  read answer

  if [[ "$answer" = "y" ]]   # could also be ["$answer="y"];
  then
    #echo  "goto run \n"
    #echo -e " goto run second test with escape character \n"
    #goto RUN
    # it would be good here to have an arg passed ie $1 or $2 that would specify the function to run
    #  $1 filename  #2 email
    echo "params" $1 $2
    dec_gpg $1 $2  # run decrypt
  else
    echo "yea"
    #goto END
    
    end_script   # run end of script commands etc
  fi


}

# The function total_files reports a total number of files for a given directory. 
total_files() {
        find $1 -type f | wc -l
}

# The function total_directories reports a total number of directories
# for a given directory. 
total_directories() {
        find $1 -type d | wc -l
}

list_dirs(){

	#ls -ld */
	find . -maxdepth 1 -type d

}



# ------------------------------------------------------
# Argument check function
# This is modified , probably isn't working yet - ie -e and TRUE etc and better way to do it
# and have to pass the $# arg number in probably if in a function
check_args() {
    ARGS=2
    #E_BADARGS=85

    #if [ $# -ne "$ARGS" ]
    #  then
    #  echo "Usage: `basename $0` first-number second-number"
      #echo "this is dollarnumber arg -> " $#
      #exit $E_BADARGS
      #return $E_BADARGS
    #fi

    #if [ $# -eq "$ARGS" ]
    #  return 0
    #echo $#
    #fi

}
# ------------------------------------------------------


