# MP4 to MOV Converter

A native macOS SwiftUI application that converts dropped .mp4 files to .mov format.

## Project Structure

```
MP4ToMOVConverter/
├── MP4ToMOVConverterApp.swift  # App entry point
├── Converter.swift             # MVVM ViewModel (ObservableObject)
├── ContentView.swift           # Main UI with drag-and-drop
└── Info.plist                  # macOS app configuration
```

## Setup Instructions

### Option 1: Create Xcode Project Manually

1. Open Xcode
2. Create a new project: File → New → Project
3. Select "macOS" → "App"
4. Product Name: `MP4ToMOVConverter`
5. Interface: SwiftUI
6. Language: Swift
7. Add the existing Swift files to the project
8. Set deployment target to macOS 11.0 or later
9. Ensure Info.plist is included in the project

### Option 2: Use Swift Package Manager (for development)

The project includes a `Package.swift` file. However, for a full macOS app with App struct, you'll need to create an Xcode project.

### Building and Running

1. Open `MP4ToMOVConverter.xcodeproj` in Xcode
2. Select a macOS target (My Mac)
3. Build and Run (⌘R)

## Features

- Drag-and-drop .mp4 files
- Real-time progress tracking
- High-quality conversion using AVAssetExportSession
- Clean, modern SwiftUI interface
- Proper file access handling for sandboxed apps

## Requirements

- macOS 11.0 or later
- Xcode 13.0 or later

