#!/bin/bash

# Periodic Table Query Script
# This script queries the periodic table database for element information
# It accepts an atomic number, symbol, or element name as input and outputs
# the complete element information including atomic mass and temperature properties

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit
fi

# Try to find the element by atomic number, symbol, or name
# Check if input is a number
if [[ $1 =~ ^[0-9]+$ ]]; then
  ELEMENT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol FROM elements e WHERE e.atomic_number = $1")
else
  ELEMENT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol FROM elements e WHERE e.symbol = '$1' OR e.name = '$1'")
fi

if [[ -z $ELEMENT ]]; then
  echo "I could not find that element in the database."
  exit
fi

# Parse the result
IFS='|' read -r ATOMIC_NUMBER NAME SYMBOL <<< "$ELEMENT"

# Get properties and type
RESULT=$($PSQL "SELECT p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius, t.type FROM properties p JOIN types t ON p.type_id = t.type_id WHERE p.atomic_number = $ATOMIC_NUMBER")

if [[ -z $RESULT ]]; then
  echo "I could not find that element in the database."
  exit
fi

IFS='|' read -r ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE <<< "$RESULT"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
