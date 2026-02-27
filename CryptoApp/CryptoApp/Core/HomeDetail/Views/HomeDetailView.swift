//
//  HomeDetailView.swift
//  CryptoApp
//
//  Created by Chirag V on 27/02/26.
//

import SwiftUI

struct DetailLoadingView: View {
    
    @Binding var coin: CoinModel?
    
    var body: some View {
        ZStack {
            if let coin {
                HomeDetailView(coin: coin)
            }
        }
    }
    
}

struct HomeDetailView: View {
    
    @StateObject var vm: HomeDetailsViewModel
    
    init(coin: CoinModel) {
        _vm = StateObject(wrappedValue: HomeDetailsViewModel(coin: coin))
        print("Detail view for \(coin.name) is being created")
    }
    
    var body: some View {
        Text("coin.name")
    }
}

#Preview {
    HomeDetailView(coin: DeveloperPreview.instance.coin)
}
