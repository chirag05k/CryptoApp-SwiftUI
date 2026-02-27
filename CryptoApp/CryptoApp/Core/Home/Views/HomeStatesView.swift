//
//  HomeStatesView.swift
//  CryptoApp
//
//  Created by Chirag V on 13/02/26.
//

import SwiftUI

struct HomeStatesView: View {
    
    @EnvironmentObject private var vm: HomeViewModel
    @Binding var showPortfolio: Bool
    
    var body: some View {
        HStack {
            ForEach(vm.statstic) { stat in
                StatisticView(stat: stat)
                    .frame(width: (UIScreen.current?.bounds.width ?? 0) / 3)
            }
        } // HStack
        .frame(width: UIScreen.current?.bounds.width ?? 0,
               alignment: showPortfolio ? .trailing: .leading)
    }
}

#Preview {
    HomeStatesView(showPortfolio: .constant(false))
        .environmentObject(DeveloperPreview.instance.homeVm)
}
