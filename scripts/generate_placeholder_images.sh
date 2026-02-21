#!/bin/bash

# Script to generate placeholder images for testing
# Requires ImageMagick: brew install imagemagick

OUTPUT_DIR="assets/car_frames"
TOTAL_FRAMES=36

echo "Generating $TOTAL_FRAMES placeholder images..."

for i in $(seq 0 $((TOTAL_FRAMES - 1))); do
    convert -size 1280x720 \
        -background "#2196F3" \
        -fill white \
        -gravity center \
        -pointsize 72 \
        -font Arial-Bold \
        label:"Frame $i" \
        "$OUTPUT_DIR/$i.jpg"
    echo "Created $OUTPUT_DIR/$i.jpg"
done

echo "✅ Done! Generated $TOTAL_FRAMES placeholder images."
echo "Run 'flutter pub get' and then 'flutter run' to test the app."
