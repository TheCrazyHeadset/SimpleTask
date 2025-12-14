//
//  DayColumnView.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI
import UniformTypeIdentifiers

struct DayColumnView: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var showingAddTask = false
    @State private var newTaskTitle = ""
    @State private var selectedColor: TaskColor = .none
    
    let date: Date
    
    var tasks: [Task] {
        taskStore.getTasks(for: date)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Add task button
            Button(action: {
                showingAddTask = true
            }) {
                HStack {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.blue)
                    Text("Add Task")
                        .foregroundColor(.blue)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color(.systemGray6))
                .cornerRadius(8)
            }
            .buttonStyle(PlainButtonStyle())
            
            // Task list
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(tasks) { task in
                        TaskRowView(task: task)
                            .onDrag {
                                NSItemProvider(object: task.id.uuidString as NSString)
                            }
                    }
                }
            }
        }
        .frame(width: UIScreen.main.bounds.width / 7 * 6)
        .padding(.horizontal, 8)
        .padding(.vertical, 12)
        .background(backgroundColor)
        .onDrop(of: [.text], isTargeted: nil) { providers in
            handleDrop(providers: providers)
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskSheet(
                taskTitle: $newTaskTitle,
                selectedColor: $selectedColor,
                onAdd: {
                    if !newTaskTitle.isEmpty {
                        taskStore.addTask(title: newTaskTitle, date: date, color: selectedColor)
                        newTaskTitle = ""
                        selectedColor = .none
                    }
                },
                onCancel: {
                    newTaskTitle = ""
                    selectedColor = .none
                }
            )
            .presentationDetents([.height(350)])
        }
    }
    
    private var backgroundColor: Color {
        if Calendar.current.isDateInToday(date) {
            return Color.blue.opacity(0.05)
        }
        return Color(.systemGray6).opacity(0.3)
    }
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        
        provider.loadItem(forTypeIdentifier: "public.text", options: nil) { (data, error) in
            if let data = data as? Data,
               let uuidString = String(data: data, encoding: .utf8),
               let uuid = UUID(uuidString: uuidString),
               let task = taskStore.tasks.first(where: { $0.id == uuid }) {
                DispatchQueue.main.async {
                    taskStore.moveTask(task, to: date)
                }
            }
        }
        
        return true
    }
}

#Preview {
    let store = TaskStore()
    store.tasks = [
        Task(title: "Task 1", date: Date()),
        Task(title: "Task 2", date: Date()),
        Task(title: "Task 3", date: Date(), isCompleted: true)
    ]
    
    return DayColumnView(date: Date())
        .environmentObject(store)
}
