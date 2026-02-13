#!/bin/bash

# Periodic Table Database Query Script
# This script queries the periodic table database for element information

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $# -eq 0 ]]; then
  echo "Please provide an element as an argument."
else
  # Store the input argument
  INPUT="$1"
  
  # Check if the argument is a number, symbol, or name
  # First try to find by atomic number (only if input is numeric)
  if [[ $INPUT =~ ^[0-9]+$ ]]; then
    ELEMENT=$($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE atomic_number = $INPUT;" 2>/dev/null)
  fi
  
  if [[ -z $ELEMENT ]]; then
    # Try to find by symbol (case-insensitive)
    ELEMENT=$($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE LOWER(symbol) = LOWER('$INPUT');" 2>/dev/null)
  fi
  
  if [[ -z $ELEMENT ]]; then
    # Try to find by name (case-insensitive)
    ELEMENT=$($PSQL "SELECT atomic_number, symbol, name FROM elements WHERE LOWER(name) = LOWER('$INPUT');" 2>/dev/null)
  fi
  
  if [[ -z $ELEMENT ]]; then
    echo "I could not find that element in the database."
  else
    # Parse the element data
    ATOMIC_NUMBER=$(echo "$ELEMENT" | cut -d'|' -f1)
    SYMBOL=$(echo "$ELEMENT" | cut -d'|' -f2)
    NAME=$(echo "$ELEMENT" | cut -d'|' -f3)
    
    # Get properties
    PROPERTIES=$($PSQL "SELECT t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM properties p JOIN types t ON p.type_id = t.type_id WHERE p.atomic_number = $ATOMIC_NUMBER;")
    
    # Parse properties
    TYPE=$(echo "$PROPERTIES" | cut -d'|' -f1)
    MASS=$(echo "$PROPERTIES" | cut -d'|' -f2)
    MELTING=$(echo "$PROPERTIES" | cut -d'|' -f3)
    BOILING=$(echo "$PROPERTIES" | cut -d'|' -f4)
    
    # Output the formatted result
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  fi
fi
