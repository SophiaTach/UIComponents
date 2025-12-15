//
//  LoadingView.swift
//  UIComponents
//
//  Created by Софья Тащян on 06.11.2025.
//

import SwiftUI

@available(iOS 16.0, *)
public struct LoadingView: View {
    private let title: String
    
    @available(iOS 16.0, *)
    public init(title: String = "Loading...") {
        self.title = title
    }
    
    @available(iOS 16.0, *)
    public var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                .scaleEffect(1.2)
            
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

@available(iOS 16.0, *)
public struct LoadingOverlay: View {
    public let isLoading: Bool
    
    @available(iOS 16.0, *)
    public init(isLoading: Bool) {
        self.isLoading = isLoading
    }
    
    @available(iOS 16.0, *)
    public var body: some View {
        if isLoading {
            ZStack {
                Color.black.opacity(0.2)
                    .edgesIgnoringSafeArea(.all)
                
                LoadingView()
                    .frame(width: 120, height: 120)
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .shadow(radius: 10)
            }
        }
    }
}
