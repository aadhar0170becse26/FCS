#!/bin/bash
# Part A (IaaS): run these commands in Google Cloud Shell
#   (Google Cloud Console -> select project "My First Project"
#    -> Activate Cloud Shell).

pwd
ls
mkdir -p cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt

# Part B (PaaS): open Google App Engine in the Google Cloud Console and
#   observe that applications are deployed without managing servers/OS.
# Part C (SaaS): open Google Docs in the browser, create a document,
#   type some text and check the sharing options - no installation needed.
