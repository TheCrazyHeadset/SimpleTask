//
//  TaskRowView.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI

struct TaskRowView: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var isEditing = false
    @State private var editedTitle: String
    
    let task: Task
    
    init(task: Task) {
        self.task = task
        self._editedTitle = State(initialValue: task.title)
    }
    
    var body: some View {
        HStack(spacing: 12) {
            // Color indicator
            if task.color != .none {
                RoundedRectangle(cornerRadius: 2)
                    .fill(task.color.color)
                    .frame(width: 4, height: 40)
            }
            
            // Checkbox
            Button(action: {
                taskStore.toggleComplete(task)
            }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .gray)
                    .font(.system(size: 20))
            }
            .buttonStyle(PlainButtonStyle())
            
            // Task title (editable)
            if isEditing {
                TextField("Task", text: $editedTitle, onCommit: {
                    saveEdit()
                })
                .textFieldStyle(PlainTextFieldStyle())
                .onAppear {
                    editedTitle = task.title
                }
            } else {
                Text(task.title)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? .secondary : .primary)
                    .onTapGesture {
                        isEditing = true
                    }
            }
            
            Spacer()
            
            // Delete button
            Button(action: {
                taskStore.deleteTask(task)
            }) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.gray.opacity(0.5))
                    .font(.system(size: 16))
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(task.color.color.opacity(0.3), lineWidth: task.color != .none ? 1 : 0)
        )
    }
    
    private func saveEdit() {
        isEditing = false
        if !editedTitle.isEmpty && editedTitle != task.title {
            var updatedTask = task
            updatedTask.title = editedTitle
            taskStore.updateTask(updatedTask)
        } else {
            editedTitle = task.title
        }
    }
}

#Preview {
    let store = TaskStore()
    store.tasks = [
        Task(title: "Sample Task", date: Date(), isCompleted: false),
        Task(title: "Completed Task", date: Date(), isCompleted: true)
    ]
    
    return VStack {
        TaskRowView(task: store.tasks[0])
        TaskRowView(task: store.tasks[1])
    }
    .environmentObject(store)
    .padding()
}
