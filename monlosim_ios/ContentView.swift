//
//  ContentView.swift
//  monlosim_ios
//
//  Created by Timur Uzakov on 4/25/26.
//

import SwiftUI

extension Color {
    init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hexSanitized.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Monlosim")
                .font(.system(size: 50))
                .foregroundStyle(Color(hex: "#190f36"))
                .padding(.bottom, 10)
            HStack{
                Image(systemName: "doc")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Text("Current data:")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Text("store.json")
                    .font(.footnote)
                    .foregroundStyle(Color(hex: "#40e64e"))
            }
            .padding(.bottom,10)
            VStack {
                Button(action: {
                    // TODO: Open Dashboard action
                }) {
                    Text("Open Dashboard")
                        .foregroundStyle(Color(hex: "#190f36"))
                        .padding(.vertical, 16)
                        .padding(.horizontal, 32)
                        .frame(maxWidth: 250, alignment: .center)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(Color(hex: "#190f36"), lineWidth: 1)
                        )
                }
                .padding(10)
                Button(action: {
                    // TODO: Load data action
                }) {
                    HStack{
                        Image(systemName: "folder")
                            .bold()
                        Text("Load Data")
                            
                    }
                    .foregroundStyle(Color(hex: "#190f36"))
                    .padding(.vertical, 16)
                    .padding(.horizontal, 32)
                    .frame(maxWidth: 250, alignment: .center)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(Color(hex: "#190f36"), lineWidth: 1)
                    )
                }
                .padding(10)
                Button(action: {
                    // TODO: new data action
                }) {
                    HStack{
                        Image(systemName: "plus")
                            .bold()
                        Text("New Data")
                            
                    }
                    .foregroundStyle(Color(hex: "#190f36"))
                    .padding(.vertical, 16)
                    .padding(.horizontal, 32)
                    .frame(maxWidth: 250, alignment: .center)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(Color(hex: "#190f36"), lineWidth: 1)
                    )
                }
                .padding(10)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
