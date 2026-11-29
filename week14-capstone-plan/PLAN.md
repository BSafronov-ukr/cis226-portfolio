# Capstone Plan: Physics Website Web Error Summary

## Problem
While developing my physics website, I need to find JavaScript errors in saved console logs. An animation can repeat one error hundreds of times and bury other problems. My discussion script lists matching lines; this project adds repeat counts so I can see which messages happen most.

## What it does
web-error-summary.sh reads one saved text log and prints distinct matching messages with counts, highest first. It recognizes common JavaScript errors, HTML validator errors, and failed resource loads. It searches existing messages; it does not run JavaScript or validate HTML itself.
Usage: ./web-error-summary.sh [--top N] LOGFILE
Example: ./web-error-summary.sh testdata/physics.log
Output: 2 TypeError: canvas is null at physics.js:18
Exit codes: 0 means no matches, 1 means matches found, 2 means invalid input, and 3 means a processing or logging failure. --help exits 0.

## How it works
I expect about 100 lines, compared with report-all.sh at 60. Four functions: usage(), log(), extract_errors(), and summarize_errors(). Bash handles arguments and input checks; awk selects messages; sort and uniq -c group exact repeated lines. The final tool uses set -euo pipefail. My 13-line spike found five occurrences across four messages. It ignored the INFO line containing 404, which shows why matching any number 404 would be too broad. Different timestamps still make different messages; normalization is outside this version.

## What can go wrong
Missing or unreadable file: print "Error: cannot read LOGFILE" and exit 2. Invalid --top value: print "Error: --top needs a positive integer" and exit 2. Unwritable run log: print "Error: cannot write web-error-summary.log" and exit 3. Runs append timestamped status to web-error-summary.log in the current directory, such as "2026-12-01 14:30:00 web-error-summary: 5 matches, 4 distinct".

## How I will test it
Run 1: fake physics.log prints four groups, with TypeError counted twice, and exits 1. Run 2: no-such.log reports the missing file and exits 2. Run 3: an empty log prints "No matching errors" and exits 0. Run 4: a clean log named "physics notes.log" containing INFO and 404 also exits 0. Check --help separately.

## Week 15 schedule
Monday: 1 hour for arguments, usage, and input checks. Tuesday: 2 hours for extraction and grouping, then commit. Wednesday: 2 hours for logging and failure cases. Thursday: 2 hours for fake-data tests, comments, and README with example output. Friday: 1 hour for the second commit, final checks, and a 60-90 second screencast. Total: 8 hours. Cut --top if late and show all groups. Live browser monitoring and automatic fixes are outside the project.

