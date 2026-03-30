#!/bin/bash

# take input
files=(*)

# loop
for file in "${files[@]}"; do
  if [ -f "$file" ]; then
    echo "processing file: $file"
    ffmpeg -i "$file" -vf "negate" "./inverted_imgs/$file"
  fi
done
