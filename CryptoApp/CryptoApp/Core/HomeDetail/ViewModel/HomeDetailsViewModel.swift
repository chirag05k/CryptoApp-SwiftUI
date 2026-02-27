//
//  HomeDetailsViewModel.swift
//  CryptoApp
//
//  Created by Chirag V on 27/02/26.
//

import Foundation
import Combine

class HomeDetailsViewModel: ObservableObject {
    
    private let coinDetailService: CoinDetailDataService
    private var cancellables = Set<AnyCancellable>()
    
    init(coin: CoinModel) {
        self.coinDetailService = CoinDetailDataService(coin: coin)
    }
    
    private func addSubscirbers() {
        coinDetailService.$coinDetails
            .sink { returnCoinDetails in
                print("Reciuved coing details")
                print(returnCoinDetails)
            }
            .store(in: &cancellables)
    }
}
