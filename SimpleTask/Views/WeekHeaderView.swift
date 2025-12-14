//
//  WeekHeaderView.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI

struct WeekHeaderView: View {
    let weekDates: [Date]
    let onDateTapped: (Date) -> Void
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(weekDates, id: \.self) { date in
                Button(action: {
                    onDateTapped(date)
                }) {
                    VStack(spacing: 4) {
                        Text(dayName(for: date))
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)
                        
                        Text("\(dayNumber(for: date))")
                            .font(.title3)
                            .fontWeight(isToday(date) ? .bold : .regular)
                            .foregroundColor(isToday(date) ? .blue : .primary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(isToday(date) ? Color.blue.opacity(0.1) : Color.clear)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.horizontal)
    }
    
    private func dayName(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        return formatter.string(from: date).uppercased()
    }
    
    private func dayNumber(for date: Date) -> Int {
        Calendar.current.component(.day, from: date)
    }
    
    private func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }
}

#Preview {
    let calendar = Calendar.current
    let today = Date()
    let weekDates = (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: today) }
    
    WeekHeaderView(weekDates: weekDates) { date in
        print("Tapped date: \(date)")
    }
}
