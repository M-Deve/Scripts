#!/bin/bash

#Creation of the folder
mkdir -p /c/users/adisa/downloads/raw/json_and_csv

#Source where the files had been stored
src="/c/users/adisa/downloads/raw"

#The new location of the files
dest="$src/json_and_csv"

#Move all csv and json files to the new location
mv "$src"/*.csv "$src"/*.json "$dest"/


