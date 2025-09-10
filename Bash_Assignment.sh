#!/bin/bash

#To confirm that the file has been saved to the raw folder
#I change my directory to the directory the raw folder is located

cd downloads/raw

#I use the command 'ls' to confirm if the file is located in the raw folder

ls

#Transforming the columns contained in the file
sed -i '1s/Variable_code/variable_name/' annual-enterprise-survey-2023-financial-year-provisional.csv

#Extracting columns from annual_enterprise.csv to create 2023_year.csv

cut -d',' -f1,9,5,7 annual-enterprise-survey-2023-financial-year-provisional.csv > 2023_year_finance.csv

#Saving the newly created file in a new folder
#Creation of the new folder

mkdir Transformed

#Moving the file 2023_year_finance.csv to the Transformed folder

mv 2023_year_finance.csv Transformed/

#Confirming the new location of the 2023_year_finance.csv

if [ -f "Transformed/2023_year_finance.csv" ]; then
    echo "Transformation successful! File saved in Transformed folder."
    ls Transformed
else
    echo "Transformation failed."
fi

