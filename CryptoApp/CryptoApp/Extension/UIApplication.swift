//
//  UIApplication.swift
//  CryptoApp
//
//  Created by Chirag V on 10/02/26.
//

import SwiftUI

extension UIApplication {
    
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
