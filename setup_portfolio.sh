#!/bin/bash

# ================================
# Portfolio Setup Script for Termux
# ================================

echo "Setting up your portfolio..."

# Step 1: Make sure images folder exists
mkdir -p images
echo "Images folder created (or already exists)."

# Step 2: Move all PNG and JPG files from Downloads to images folder
# Adjust path if your images are elsewhere
echo "Copying images from Downloads to images folder..."
cp ~/storage/downloads/*.jpg images/ 2>/dev/null
cp ~/storage/downloads/*.png images/ 2>/dev/null

# Step 3: List images in images folder
echo "Images currently in images folder:"
ls images

# Step 4: Start Python HTTP server
echo "Starting Python HTTP server on port 8080..."
python3 -m http.server 8080

