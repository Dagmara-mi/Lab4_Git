#!/bin/bash

if [ "$1" == "--date" ]; then
  date
fi

if [ "$1" == "--logs" ]; then
  for i in  {1..100}
  do
   echo "To jest plik log$i utworzony przez skrypt.sh $(date)" > log$i.txt
  done
fi