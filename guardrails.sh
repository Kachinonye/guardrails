#!/usr/bin/env bash

#===================================================================================================================================================================
# SCRIPT: guardrails.sh
# AUTHOR: Kachinonye Nmezi
# PURPOSE: To safely create and delete files and directories logically.
#==================================================================================================================================================================
    
    #Saftey settings.

set -euo pipefail
IFS=$'\n\t'

    #LOG Configuration

LOG="guardrails.log"

log() {
   
   echo "$(date '+%Y-%m-%d %H:%M:%S') -$1" |tee -a "$LOG"
}

#======================================================================================================================
# Funcation: Create a file.
#=====================================================================================================================
create_file() {
      
      local file_name="$1"

      #Ensure that a filename is provided.

      if [ -z "$file_name" ]; then
         log "Error: No filename provided."
         return 1
      fi

      #Prevent overwriting an existing file.

      if [ -e "$file_name" ]; then
         log "File '$file_name' already exists. Choose another filename."
         return 1
      fi

      #Attempt to create a file.

      if touch "$file_name" 2>/dev/null; then
         log "'$file_name' created successfully."
         return 0

      else
         log "Unable to create '$file_name'. Check permissions or path."
         return 1
      fi


}

#=====================================================================================================================
# Function: Delete a file.
#=====================================================================================================================
delete_file() {

       local file_name="$1"

       if [ -z "$file_name" ]; then
          log "Error: No filename provided."
          return 1
       fi

       #Ensure that file exists.

       if [ ! -e "$file_name" ]; then
          log "File '$file_name' does not exist."
          return 1
       fi

       #Attempt to delete a file.

       if rm -f "$file_name" 2>/dev/null; then
          log "'$file_name' deleted successfully."
          return 0

       else
          log "Unable to delete '$file_name'. Check permissions or path."
          return 1
       fi

}

#====================================================================================================================
# Function: Create a directory.
#====================================================================================================================
create_dir() {
        
        local dir_name="$1"

        #Ensure a directory name is provided.

        if [ -z "$dir_name" ]; then
           log "Error: No directory name provided."
           return 1
        fi

        #Prevent overwriting an existing directory.

        if [ -d "$dir_name" ]; then
           log "Directory '$dir_name' already exists. Choose another name."
           return 1
        fi

        #Attempt to create a directory

        if mkdir -p "$dir_name" 2>/dev/null; then
           log "'$dir_name' created successfully."
           return 0

        else
           log "Unable to create '$dir_name'. Check permissions or path."
           return 1
        fi

}

#==================================================================================================================
# Function: Delete a directory
#==================================================================================================================
delete_dir() {
         
         local dir_name="$1"

         if [ -z "$dir_name" ]; then
            log "Error: No directory name provided."
            return 1
         fi

         #Ensure directory exists.

         if [ ! -d "$dir_name" ]; then
            log "Directory '$dir_name' does not exist."
            return 1
         fi

         #Attempt to delete a directory.

         if rmdir "$dir_name" 2>/dev/null; then
            log "'$dir_name' deleted successfully."
            return 1
         
         else
            log "Unable to delete '$dir_name'. Ensure it is empty or check permissions."
            return 1
         fi

}

#=================================================================================================================
# MAIN LOGIC
#=================================================================================================================
     
         #Ensure that arguments are exatly three.

         if [ $# -ne 3 ]; then
            echo " Usage: $0 <create|delete>  <file|dir> <name>"
            echo
            echo "Example:"
            echo "$0 create file example.txt"
            echo "$0 delete file example.txt"
            echo "$0 create dir myfolder"
            echo "$0 delete dir myfolder"
            exit 1
         fi

       
         #Assign variables to their corresponding arguments.

         action="$1"     #This is the action of create or delete.

         type="$2"       #Whether it is a file or directory

         name="$3"       #Name of the file or directory



         #Combine action and type in a single string.

         case "${action}_${type}" in
               create_file)
                    create_file "$name"
                       ;;

               delete_file)
                    delete_file "$name"
                       ;;

               create_dir)
                    create_dir "$name"
                       ;;

               delete_dir)
                    delete_dir "$name"
                       ;;

               *)
                 echo "Error: Wrong command combination."
                 echo "Use: create file example.txt"
                 exit 1
                       ;;
           esac
