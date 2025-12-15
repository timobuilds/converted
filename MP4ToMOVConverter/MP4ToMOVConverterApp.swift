//
//  MP4ToMOVConverterApp.swift
//  MP4ToMOVConverter
//
//  Created on macOS
//

import SwiftUI

@main
struct MP4ToMOVConverterApp: App {
    @StateObject private var converter = Converter()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(converter)
                .frame(minWidth: 500, minHeight: 400)
        }
        .windowStyle(.hiddenTitleBar)
    }
}

