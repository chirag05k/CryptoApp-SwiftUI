//
//  String.swift
//  CryptoApp
//
//  Created by Chirag V on 27/02/26.
//

import Foundation

extension String {
    
    var removingHTMLOccurances: String {
        return self.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression, range: nil)
    }
}
