//
//  Converter.swift
//  MP4ToMOVConverter
//
//  Handles MP4 to MOV conversion using AVAssetExportSession
//

import Foundation
import AVFoundation
import Combine

class Converter: ObservableObject {
    @Published var progress: Double = 0.0
    @Published var status: String = "Drop File"
    @Published var isConverting: Bool = false
    
    private var exportSession: AVAssetExportSession?
    private var progressTimer: Timer?
    
    func convert(inputURL: URL) {
        // Validate file extension
        guard inputURL.pathExtension.lowercased() == "mp4" else {
            DispatchQueue.main.async {
                self.status = "Error: File must have .mp4 extension"
                self.isConverting = false
            }
            return
        }
        
        // Check if file exists
        guard FileManager.default.fileExists(atPath: inputURL.path) else {
            DispatchQueue.main.async {
                self.status = "Error: File does not exist"
                self.isConverting = false
            }
            return
        }
        
        // Generate output URL
        let outputURL = inputURL.deletingPathExtension().appendingPathExtension("mov")
        
        // Check if output file already exists
        if FileManager.default.fileExists(atPath: outputURL.path) {
            DispatchQueue.main.async {
                self.status = "Error: \(outputURL.lastPathComponent) already exists"
                self.isConverting = false
            }
            return
        }
        
        // Start security-scoped resource access
        guard inputURL.startAccessingSecurityScopedResource() else {
            DispatchQueue.main.async {
                self.status = "Error: Cannot access file"
                self.isConverting = false
            }
            return
        }
        
        // Create asset
        let asset = AVAsset(url: inputURL)
        
        // Create export session
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetHighestQuality) else {
            inputURL.stopAccessingSecurityScopedResource()
            DispatchQueue.main.async {
                self.status = "Error: Cannot create export session"
                self.isConverting = false
            }
            return
        }
        
        self.exportSession = exportSession
        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mov
        
        // Update UI state
        DispatchQueue.main.async {
            self.isConverting = true
            self.progress = 0.0
            self.status = "Converting..."
        }
        
        // Start progress polling
        startProgressPolling()
        
        // Perform export
        exportSession.exportAsynchronously { [weak self] in
            guard let self = self else { return }
            
            // Stop progress polling
            self.stopProgressPolling()
            
            // Stop security-scoped resource access
            inputURL.stopAccessingSecurityScopedResource()
            
            DispatchQueue.main.async {
                switch exportSession.status {
                case .completed:
                    self.progress = 1.0
                    self.status = "Conversion complete: \(outputURL.lastPathComponent)"
                    self.isConverting = false
                    
                case .failed:
                    let errorMessage = exportSession.error?.localizedDescription ?? "Unknown error"
                    self.status = "Error: \(errorMessage)"
                    self.isConverting = false
                    
                case .cancelled:
                    self.status = "Conversion cancelled"
                    self.isConverting = false
                    
                default:
                    self.status = "Error: Unexpected export status"
                    self.isConverting = false
                }
            }
        }
    }
    
    private func startProgressPolling() {
        stopProgressPolling()
        
        // Ensure timer runs on main thread
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            self.progressTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
                guard let self = self,
                      let exportSession = self.exportSession else {
                    return
                }
                
                self.progress = Double(exportSession.progress)
            }
        }
    }
    
    private func stopProgressPolling() {
        progressTimer?.invalidate()
        progressTimer = nil
    }
    
    deinit {
        stopProgressPolling()
        exportSession?.cancelExport()
    }
}

