#!/bin/bash

# Script to create Xcode project for MP4ToMOVConverter

PROJECT_NAME="MP4ToMOVConverter"
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$PROJECT_DIR/$PROJECT_NAME"

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "Error: Xcode command line tools not found"
    echo "Please install Xcode from the App Store"
    exit 1
fi

# Create project using xcodebuild (if project doesn't exist)
if [ ! -d "$PROJECT_DIR/$PROJECT_NAME.xcodeproj" ]; then
    echo "Creating Xcode project..."
    
    # Note: xcodebuild doesn't have a direct command to create projects
    # The project must be created manually in Xcode or using project templates
    echo ""
    echo "To create the Xcode project:"
    echo "1. Open Xcode"
    echo "2. File → New → Project"
    echo "3. Select 'macOS' → 'App'"
    echo "4. Product Name: $PROJECT_NAME"
    echo "5. Interface: SwiftUI"
    echo "6. Language: Swift"
    echo "7. Add existing files from $SOURCE_DIR"
    echo "8. Set deployment target to macOS 11.0+"
    echo ""
    echo "Alternatively, install xcodegen and run:"
    echo "  brew install xcodegen"
    echo "  xcodegen generate"
    exit 0
fi

echo "Project already exists at $PROJECT_DIR/$PROJECT_NAME.xcodeproj"

