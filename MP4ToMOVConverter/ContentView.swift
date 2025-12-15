//
//  ContentView.swift
//  MP4ToMOVConverter
//
//  Main UI with drag-and-drop functionality
//

import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @EnvironmentObject var converter: Converter
    @State private var isDragging = false
    
    var body: some View {
        VStack(spacing: 24) {
            // Drop zone
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(isDragging ? Color.accentColor.opacity(0.2) : Color.secondary.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(
                                isDragging ? Color.accentColor : Color.secondary.opacity(0.3),
                                lineWidth: 2,
                                dash: isDragging ? [] : [8, 4]
                            )
                    )
                    .frame(height: 200)
                
                VStack(spacing: 12) {
                    Image(systemName: "arrow.down.doc")
                        .font(.system(size: 48))
                        .foregroundColor(isDragging ? .accentColor : .secondary)
                    
                    Text(converter.status)
                        .font(.headline)
                        .foregroundColor(.primary)
                }
            }
            .padding()
            .onDrop(of: [.fileURL], isTargeted: $isDragging) { providers in
                handleDrop(providers: providers)
            }
            
            // Progress view
            if converter.isConverting {
                VStack(spacing: 8) {
                    ProgressView(value: converter.progress)
                        .progressViewStyle(.linear)
                    
                    Text("\(Int(converter.progress * 100))%")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        
        provider.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { item, error in
            if let error = error {
                DispatchQueue.main.async {
                    converter.status = "Error: \(error.localizedDescription)"
                }
                return
            }
            
            guard let data = item as? Data,
                  let url = URL(dataRepresentation: data, relativeTo: nil) else {
                DispatchQueue.main.async {
                    converter.status = "Error: Invalid file URL"
                }
                return
            }
            
            // Validate .mp4 extension
            guard url.pathExtension.lowercased() == "mp4" else {
                DispatchQueue.main.async {
                    converter.status = "Error: Please drop a .mp4 file"
                }
                return
            }
            
            // Start conversion
            DispatchQueue.main.async {
                converter.convert(inputURL: url)
            }
        }
        
        return true
    }
}

#Preview {
    ContentView()
        .environmentObject(Converter())
}

