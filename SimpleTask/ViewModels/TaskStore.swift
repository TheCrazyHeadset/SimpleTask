//
//  TaskStore.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import Foundation
import Combine

class TaskStore: ObservableObject {
    @Published var tasks: [Task] = []
    private let fileURL: URL
    
    init() {
        // Set up file URL for persistence
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        fileURL = documentsPath.appendingPathComponent("tasks.json")
        
        loadTasks()
    }
    
    // MARK: - Task Operations
    
    func addTask(title: String, date: Date, color: TaskColor = .none) {
        let tasksForDate = tasks.filter { $0.isOn(date: date) }
        let newOrder = (tasksForDate.map { $0.order }.max() ?? -1) + 1
        
        let newTask = Task(title: title, date: date, order: newOrder, color: color)
        tasks.append(newTask)
        saveTasks()
    }
    
    func updateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            saveTasks()
        }
    }
    
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func toggleComplete(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
    
    func moveTask(_ task: Task, to newDate: Date) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            let tasksForNewDate = tasks.filter { $0.isOn(date: newDate) }
            let newOrder = (tasksForNewDate.map { $0.order }.max() ?? -1) + 1
            
            tasks[index].date = newDate
            tasks[index].order = newOrder
            saveTasks()
        }
    }
    
    func getTasks(for date: Date) -> [Task] {
        tasks
            .filter { $0.isOn(date: date) }
            .sorted { $0.order < $1.order }
    }
    
    func reorderTasks(_ tasks: [Task], for date: Date) {
        var updatedTasks = tasks
        for (index, task) in updatedTasks.enumerated() {
            updatedTasks[index].order = index
            if let taskIndex = self.tasks.firstIndex(where: { $0.id == task.id }) {
                self.tasks[taskIndex] = updatedTasks[index]
            }
        }
        saveTasks()
    }
    
    // MARK: - Persistence
    
    private func saveTasks() {
        do {
            let data = try JSONEncoder().encode(tasks)
            try data.write(to: fileURL, options: [.atomic, .completeFileProtection])
        } catch {
            print("Failed to save tasks: \(error.localizedDescription)")
        }
    }
    
    private func loadTasks() {
        do {
            let data = try Data(contentsOf: fileURL)
            tasks = try JSONDecoder().decode([Task].self, from: data)
        } catch {
            // If file doesn't exist or can't be decoded, start with empty tasks
            tasks = []
        }
    }
}
