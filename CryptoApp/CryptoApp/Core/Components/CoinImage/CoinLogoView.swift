//
//  CoinLogoView.swift
//  CryptoApp
//
//  Created by Chirag V on 23/02/26.
//

import SwiftUI

struct CoinLogoView: View {
    
    let coin: CoinModel
    
    var body: some View {
        VStack {
            CoinImageView(coin: coin)
                .frame(width: 50, height: 50)
            
            Text(coin.symbol.uppercased())
                .font(.headline)
                .foregroundStyle(Color.theme.accent)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            
            Text(coin.name)
                .font(.caption)
                .foregroundStyle(Color.theme.secondaryText)
                .lineLimit(2)
                .minimumScaleFactor(0.5)
                .multilineTextAlignment(.center)
            
        } // VStack
    }
}

#Preview {
    Group {
        CoinLogoView(coin: DeveloperPreview.instance.coin)
            .colorScheme(.light)
        
        CoinLogoView(coin: DeveloperPreview.instance.coin)
            .colorScheme(.dark)
    }
}
