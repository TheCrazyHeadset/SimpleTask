//
//  AddTaskSheet.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI

struct AddTaskSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var taskTitle: String
    @Binding var selectedColor: TaskColor
    
    let onAdd: () -> Void
    let onCancel: () -> Void
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Task title field
                VStack(alignment: .leading, spacing: 8) {
                    TextField("Enter task title", text: $taskTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Color picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Color")
                        .font(.headline)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    HStack(spacing: 16) {
                        ForEach(TaskColor.allCases, id: \.self) { color in
                            ColorOptionButton(
                                color: color,
                                isSelected: selectedColor == color
                            ) {
                                selectedColor = color
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        onCancel()
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd()
                        dismiss()
                    }
                    .disabled(taskTitle.isEmpty)
                }
            }
        }
    }
}

struct ColorOptionButton: View {
    let color: TaskColor
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(color.color == .clear ? Color(.systemGray5) : color.color.opacity(0.3))
                        .frame(width: 60, height: 60)
                    
                    if color.color != .clear {
                        Circle()
                            .fill(color.color)
                            .frame(width: 40, height: 40)
                    } else {
                        Image(systemName: "slash.circle")
                            .font(.system(size: 30))
                            .foregroundColor(.gray)
                    }
                    
                    if isSelected {
                        Circle()
                            .strokeBorder(Color.blue, lineWidth: 3)
                            .frame(width: 64, height: 64)
                    }
                }
                
                Text(color.rawValue)
                    .font(.caption)
                    .foregroundColor(isSelected ? .blue : .secondary)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    @Previewable @State var title = ""
    @Previewable @State var color: TaskColor = .none
    
    AddTaskSheet(
        taskTitle: $title,
        selectedColor: $color,
        onAdd: {},
        onCancel: {}
    )
}
