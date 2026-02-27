//
//  CoinRawView.swift
//  CryptoApp
//
//  Created by Chirag V on 02/02/26.
//

import SwiftUI

struct CoinRowView: View {
    
    let coin: CoinModel
    let showHoldingCount: Bool
    
    var body: some View {
        HStack(spacing: 0) {
            
            leftColumn
            
            Spacer()
            
            if showHoldingCount {
                centerColumn
            }
            
            rightColumn
        } // HStack
        .font(.subheadline)
        .background(
            Color.theme.background.opacity(0.01)
        )
    }
}

#Preview {
    Group {
        CoinRowView(coin: DeveloperPreview.instance.coin, showHoldingCount: true)
        
        CoinRowView(coin: DeveloperPreview.instance.coin, showHoldingCount: true)
            .colorScheme(.dark)
    }
}

extension CoinRowView {
    private var leftColumn: some View {
        HStack(spacing: 0) {
            Text("\(coin.rank)")
                .font(.caption)
                .foregroundStyle(Color.theme.secondaryText)
                .frame(minWidth: 30)
            
            CoinImageView(coin: coin)
                .frame(width: 30, height: 30)
            
            Text(coin.symbol.uppercased())
                .font(.headline)
                .padding(.leading, 6)
                .foregroundStyle(Color.theme.accent)
        }
    }
    
    private var centerColumn: some View {
        VStack(alignment: .trailing) {
            Text(coin.currentHoldingsValue.asCurrenceyWith6Decimals())
            
            Text((coin.currentHoldings ?? 0).asNumberString())
        }
        .foregroundStyle(Color.theme.accent)
    }
    
    private var rightColumn: some View {
        VStack(alignment: .trailing) {
            Text(coin.currentPrice.asCurrenceyWith2Decimals())
                .bold()
                .foregroundStyle(Color.theme.accent)
            
            Text(coin.priceChangePercentage24H?.asPercentString() ?? "0")
                .foregroundStyle(
                    (coin.priceChangePercentage24H ?? 0) >= 0 ? Color.theme.green: Color.theme.red
                )
        } // VStack
        .frame(width: (UIScreen.current?.bounds.width ?? 0) / 3.5, alignment: .trailing)
    }
}
