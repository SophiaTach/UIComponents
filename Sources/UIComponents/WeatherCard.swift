//
//  WeatherCard.swift
//  UIComponents
//
//  Created by Софья Тащян on 06.11.2025.
//

import SwiftUI

@available(iOS 16.0, *)
public struct WeatherCard: View {
    private let cityName: String
    private let temperature: Int
    private let description: String
    private let iconName: String
    
    @available(iOS 16.0, *)
    public init(
        cityName: String,
        temperature: Int,
        description: String,
        iconName: String = "thermometer"
    ) {
        self.cityName = cityName
        self.temperature = temperature
        self.description = description
        self.iconName = iconName
    }
    
    @available(iOS 16.0, *)
    public var body: some View {
        VStack(spacing: 16) {
            
            HStack {
                Image(systemName: "location.fill")
                    .foregroundColor(.blue)
                Text(cityName)
                    .font(.title2)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            HStack(alignment: .top, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("\(temperature)°C")
                        .font(.system(size: 48, weight: .thin))
                    
                    Text(description.capitalized)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Image(systemName: iconName)
                    .font(.system(size: 40))
                    .foregroundColor(.orange)
            }
        }
        .padding(20)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        .padding(.horizontal)
    }
}

@available(iOS 16.0, *)
struct WeatherInfoItem: View {
    let icon: String
    let title: String
    let value: String
    
    @available(iOS 16.0, *)
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(.blue)
            
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.caption)
                .fontWeight(.medium)
        }
    }
}
