#!/bin/bash

dir="."
ext="txt"
ext2="pgp"
MAX_FILES=40

filename_main() {

tmpfile=$(mktemp) || exit 1

#find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf "%f\n" | sort > "$tmpfile"

find "$dir" -maxdepth 1 -type f \
    -regextype posix-extended \
    -iregex '.*\.(txt|pgp|doc)$' \
    -printf "%f\n" | sort -f > "$tmpfile"


mapfile -t files < "$tmpfile"

rm -f "$tmpfile"

if [ "${#files[@]}" -eq 0 ]; then
    echo "ERROR: No .$ext files found in $dir"
    exit 1
fi

if [ "${#files[@]}" -gt "$MAX_FILES" ]; then
    echo "ERROR: Too many files found: ${#files[@]}"
    echo "Maximum allowed is $MAX_FILES."
    exit 1
fi

echo "Select a file:"
echo

for i in "${!files[@]}"; do
    printf "%2d) %s\n" "$((i + 1))" "${files[$i]}"
done

echo
read -rp "Enter number: " choice

if ! [[ "$choice" =~ ^[0-9]+$ ]] || (( choice < 1 || choice > ${#files[@]} )); then
    echo "ERROR: Invalid selection."
    exit 1
fi

selected_filename="${files[$((choice - 1))]}"


echo "Selected file: $selected_filename"

}
###   end of filename-main functiom

#call the main function when script is run
# commented out - don't call main function when . sourcing script
# filename_main @$
