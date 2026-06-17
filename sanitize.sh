#!/bin/bash
# sanitize.sh cleans raw auth.log
# usage: bash sanitize.sh log_file

INPUT_LOG="$1"

# all operations done with sed only, as said in the assignment
# strip windows \r carriage returns
# join lines broken midentry, a line ending with , or = or a bare. field name (letters) means the value continues on the next line. sed's N command appends the next line; we loop until the line is complete.
# delete lines containing [CORRUPT-DATA]
# replace user=root and user=admin with user=SYS_ADMIN
# convert all pipes | to commas ,

sed \
    -e 's/\r//' \
    -e '/\[CORRUPT-DATA\]/d' \
    -e 's/user=root/user=SYS_ADMIN/g' \
    -e 's/user=admin/user=SYS_ADMIN/g' \
    -e 's/|/,/g' \
    -e ':loop' \
    -e '/[,=]$\|[a-z]$/{N; s/\r//g; s/\n[ \t]*//; b loop}' \
    "$INPUT_LOG" > clean_log.csv

echo "Sanitization complete. Output saved to clean_log.csv."
