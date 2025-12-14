//
//  ContentView.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var currentWeekStart: Date = Date().startOfWeek
    @State private var scrollProxy: ScrollViewProxy?
    @State private var selectedDate: Date = Date()
    
    private var weekDates: [Date] {
        (0..<7).compactMap { day in
            Calendar.current.date(byAdding: .day, value: day, to: currentWeekStart)
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Selected date display
            Text(selectedDateText)
                .font(.system(size: 28, weight: .bold))
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
                .background(Color(.systemBackground))
            
            Divider()
            
            // Header with week navigation
            HStack {
                Button(action: previousWeek) {
                    Image(systemName: "chevron.left")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
                
                Spacer()
                
                Text(weekRangeText)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Button(action: nextWeek) {
                    Image(systemName: "chevron.right")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            
            Divider()
            
            // Week header with day names
            WeekHeaderView(weekDates: weekDates) { selectedDate in
                scrollToDate(selectedDate)
            }
                .padding(.vertical, 8)
            
            Divider()
            
            // Day columns in scroll view
            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 0) {
                        ForEach(weekDates, id: \.self) { date in
                            DayColumnView(date: date)
                                .id(date)
                        }
                    }
                }
                .onAppear {
                    scrollProxy = proxy
                }
            }
        }
        .background(Color(.systemGroupedBackground))
    }
    
    private var weekRangeText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        
        let startText = formatter.string(from: currentWeekStart)
        
        if let endDate = Calendar.current.date(byAdding: .day, value: 6, to: currentWeekStart) {
            let endText = formatter.string(from: endDate)
            return "\(startText) - \(endText)"
        }
        
        return startText
    }
    
    private func previousWeek() {
        if let newDate = Calendar.current.date(byAdding: .weekOfYear, value: -1, to: currentWeekStart) {
            currentWeekStart = newDate
        }
    }
    
    private func nextWeek() {
        if let newDate = Calendar.current.date(byAdding: .weekOfYear, value: 1, to: currentWeekStart) {
            currentWeekStart = newDate
        }
    }
    
    private func scrollToDate(_ date: Date) {
        selectedDate = date
        withAnimation {
            scrollProxy?.scrollTo(date, anchor: .center)
        }
    }
    
    private var selectedDateText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        return formatter.string(from: selectedDate)
    }
}

extension Date {
    var startOfWeek: Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)
        return calendar.date(from: components) ?? self
    }
}

#Preview {
    ContentView()
        .environmentObject(TaskStore())
}
