//
//  ContentView.swift
//  CryptoApp
//
//  Created by Chirag V on 31/01/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            ZStack {
                Color.theme.background
                    .ignoresSafeArea(.all)
                
                VStack(spacing: 40) {
                    Text("Accent Color")
                        .foregroundStyle(Color.theme.accent)
                    
                    Text("Secondary Color")
                        .foregroundStyle(Color.theme.secondaryText)
                    
                    Text("Red Color")
                        .foregroundStyle(Color.theme.red)
                    
                    Text("Green Color ")
                        .foregroundStyle(Color.theme.green)
                }
                .font(.headline)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
