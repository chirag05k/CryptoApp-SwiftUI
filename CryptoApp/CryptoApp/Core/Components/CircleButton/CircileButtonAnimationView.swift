//
//  CircileButtonAnimationView.swift
//  CryptoApp
//
//  Created by Chirag V on 31/01/26.
//

import SwiftUI

struct CircileButtonAnimationView: View {
    
    @Binding var animate: Bool
    
    var body: some View {
        Circle()
            .stroke(lineWidth: 5.0)
            .scale(animate ? 1.0: 0.0)
            .opacity(animate ? 0.0: 1.0)
            .animation(animate ? .easeOut(duration: 1.0): .none)
    }
}

#Preview {
    CircileButtonAnimationView(animate: .constant(false))
        .foregroundStyle(.red)
        .frame(width: 100, height: 100)
}
