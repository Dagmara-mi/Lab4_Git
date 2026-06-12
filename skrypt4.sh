#!/bin/bash

if [ "$1" == "--date" ] || [ "$1" == "-d" ]; then
  date
fi

if [ "$1" == "--logs" ] || [ "$1" == "-l" ]; then
  n=${2:-100}
  for ((i=1;i<=n;i++))
  do
    echo "To jest plik log$i utworzony przez skrypt4.sh $(date)" > log$i.txt
  done
fi


if [ "$1" == "--help" ] || [ "$1" == "-h" ]; then
  echo "Dostępne opcje:"
  echo "--date - pokazuje dzisiejszą datę"
  echo "--logs [liczba] - tworzy pliki log"
  echo "--help - pokazuje pomoc"
fi


if [ "$1" == "--init" ]; then
  git clone https://github.com/Dagmara-mi/Lab4_Git.git cloned_repo
  export PATH=$PATH:$(pwd)/cloned_repo
  echo "Repo sklonowane i dodane do PATH"
fi


if [ "$1" == "--error" ] || [ "$1" == "-e" ]; then
  n=${2:-100}
  for ((i=1;i<=n;i++))
  do
    mkdir -p error$i
    echo "To jest plik error$i utworzony przez skrypt4.sh $(date)" > error$i/error$i.txt
  done
fi




 