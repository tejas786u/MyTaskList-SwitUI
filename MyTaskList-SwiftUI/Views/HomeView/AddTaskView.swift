//
//  AddTaskView.swift
//  MyTaskList-SwiftUI
//
//  Created by Tejas Patel on 12/03/25.
//

import SwiftUI

struct AddTaskView: View {
    
    @ObservedObject var taskViewModel: TaskViewModel
    @State private var taskToAdd: Task = Task.createEmptyTasks()
    @Binding var showAddTaskView: Bool
    @Binding var refreshTaskList: Bool
    @State private var showDirtyCheckAlert: Bool = false
    
    var pickerDateRange: ClosedRange<Date> {
        let calendar = Calendar.current
        let currentDateComponent = calendar.dateComponents([.day, .month, .year, .hour, .minute], from: Date())
        let startDateComponent = DateComponents(year: currentDateComponent.year, month: currentDateComponent.month, day: currentDateComponent.day, hour: currentDateComponent.hour, minute: currentDateComponent.minute)
        let year = calendar.component(.year, from: .now)
        let endDateComponent = DateComponents(year: year, month: 12, day: 31)
        return calendar.date(from: startDateComponent)!...calendar.date(from: endDateComponent)!
    }
        
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Add Task")) {
                    TextField("Task Name", text: $taskToAdd.name)
                    TextEditor(text: $taskToAdd.description)
                }
                
                Section(header: Text("Task date/time")) {
                    DatePicker("Task Date", selection: $taskToAdd.finishDate, in: pickerDateRange)
                }
            }
            .navigationTitle(Text("Add Task"))
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        if !taskToAdd.name.isEmpty {
                            showDirtyCheckAlert.toggle()
                        } else {
                            showAddTaskView = false
                        }
                    } label: {
                        Text("Cancel")
                    }
                    .alert("Save Task", isPresented: $showDirtyCheckAlert) {
                        Button {
                            showAddTaskView.toggle()
                        } label: {
                            Text("Cancel")
                        }
                        
                        Button {
                            AddTask()
                        } label: {
                            Text("Save")
                        }
                    } message: {
                        Text("Would you like to save the task?")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        AddTask()
                    } label: {
                        Text("Add")
                    }
                    .disabled(taskToAdd.name.isEmpty)
                }
            }
        }
    }
    
    private func AddTask() {
        if(taskViewModel.addTask(task: taskToAdd)){
            showAddTaskView.toggle()
            refreshTaskList.toggle()
        }
    }
}

#Preview {
    AddTaskView(taskViewModel: TaskViewModelFactory.createTaskViewModel(), showAddTaskView: .constant(false), refreshTaskList: .constant(false))
}
