//
//  Task.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import Foundation
import SwiftUI

enum TaskColor: String, Codable, CaseIterable {
    case none = "None"
    case red = "Red"
    case yellow = "Yellow"
    
    var color: Color {
        switch self {
        case .none:
            return .clear
        case .red:
            return .red
        case .yellow:
            return .yellow
        }
    }
}

struct Task: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var date: Date
    var isCompleted: Bool
    var order: Int
    var color: TaskColor
    
    init(id: UUID = UUID(), title: String, date: Date, isCompleted: Bool = false, order: Int = 0, color: TaskColor = .none) {
        self.id = id
        self.title = title
        self.date = date
        self.isCompleted = isCompleted
        self.order = order
        self.color = color
    }
    
    // Helper to check if task is on a specific day
    func isOn(date: Date) -> Bool {
        Calendar.current.isDate(self.date, inSameDayAs: date)
    }
}
