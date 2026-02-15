#!/bin/bash

# Test script for element.sh
# This script tests various functionality of the element query script

TEST_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Running element.sh tests..."
echo ""

# Test 1: No arguments should show usage message
echo "Test 1: No arguments"
output=$("$TEST_DIR/element.sh")
if [[ "$output" == "Please provide an element as an argument." ]]; then
  echo "✓ PASS"
else
  echo "✗ FAIL"
fi

# Test 2: Invalid element should show not found message
echo "Test 2: Invalid element (999)"
output=$("$TEST_DIR/element.sh" 999)
if [[ "$output" == "I could not find that element in the database." ]]; then
  echo "✓ PASS"
else
  echo "✗ FAIL"
fi

# Test 3: Hydrogen by atomic number
echo "Test 3: Hydrogen by atomic number (1)"
output=$("$TEST_DIR/element.sh" 1)
if [[ "$output" =~ "Hydrogen" && "$output" =~ "H" ]]; then
  echo "✓ PASS"
else
  echo "✗ FAIL"
fi

# Test 4: Element by symbol  
echo "Test 4: Element by symbol (He)"
output=$("$TEST_DIR/element.sh" He)
if [[ "$output" =~ "Helium" ]]; then
  echo "✓ PASS"
else
  echo "✗ FAIL"
fi

# Test 5: Element by name
echo "Test 5: Element by name (Carbon)"
output=$("$TEST_DIR/element.sh" Carbon)
if [[ "$output" =~ "Carbon" && "$output" =~ "C" ]]; then
  echo "✓ PASS"
else
  echo "✗ FAIL"
fi

echo ""
echo "Tests complete!"
