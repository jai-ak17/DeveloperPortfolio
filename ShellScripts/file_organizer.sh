#!/bin/bash

echo "===== FILE ORGANIZER ====="

TEST_DIR="Organizer_Test"
mkdir -p "$TEST_DIR"
mkdir -p "$TEST_DIR/Documents" "$TEST_DIR/Images" "$TEST_DIR/Videos" "$TEST_DIR/Others"

touch "$TEST_DIR/sample.pdf"
touch "$TEST_DIR/sample.jpg"
touch "$TEST_DIR/sample.mp4"
touch "$TEST_DIR/sample.xyz"

for file in "$TEST_DIR"/*.pdf "$TEST_DIR"/*.doc "$TEST_DIR"/*.docx "$TEST_DIR"/*.txt; do
    [ -f "$file" ] && mv "$file" "$TEST_DIR/Documents/"
done

for file in "$TEST_DIR"/*.jpg "$TEST_DIR"/*.jpeg "$TEST_DIR"/*.png; do
    [ -f "$file" ] && mv "$file" "$TEST_DIR/Images/"
done

for file in "$TEST_DIR"/*.mp4 "$TEST_DIR"/*.mkv; do
    [ -f "$file" ] && mv "$file" "$TEST_DIR/Videos/"
done

for file in "$TEST_DIR"/*; do
    [ -f "$file" ] && mv "$file" "$TEST_DIR/Others/"
done

echo "Files organized successfully!"
echo "Check the Organizer_Test folder."