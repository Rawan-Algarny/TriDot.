//
//  Item.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
