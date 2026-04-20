//
//  TaskDetailView.swift
//  MyTaskList-SwiftUI
//
//  Created by Tejas Patel on 12/03/25.
//

import SwiftUI

struct TaskDetailView: View {
    
    @ObservedObject var taskViewModel: TaskViewModel
    @Binding var showTaskDetailsView: Bool
    @Binding var selectedTask: Task
    @Binding var refreshTaskList: Bool
    @State private var showDeleteAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Add Task")) {
                    TextField("Task Name", text: $selectedTask.name)
                    TextEditor(text: $selectedTask.description)
                    Toggle("Mark as complete", isOn: $selectedTask.isCompleted)
                }
                
                Section(header: Text("Task date/time")) {
                    DatePicker("Task Date", selection: $selectedTask.finishDate)
                }
                
                Section {
                    Button {
                        showDeleteAlert.toggle()
                    } label: {
                        Text("Delete")
                            .fontWeight(.bold)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity)
                    }
                    .alert("Delete Task?",
                           isPresented: $showDeleteAlert) {
                        Button {
                            showTaskDetailsView.toggle()
                        } label: {
                            Text("No")
                        }
                        
                        Button(role: .destructive) {
                            if(taskViewModel.deleteTask(task: selectedTask)) {
                                showTaskDetailsView.toggle()
                                refreshTaskList.toggle()
                            }
                        } label: {
                            Text("Yes")
                        }
                    } message: {
                        Text("Would you like to delete the task \(selectedTask.name)")
                    }
                }
            }
            .navigationTitle(Text("Task Detail"))
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showTaskDetailsView = false
                    } label: {
                        Text("Cancel")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        if(taskViewModel.updateTask(task: selectedTask)) {
                            showTaskDetailsView.toggle()
                            refreshTaskList.toggle()
                        }
                    } label: {
                        Text("Update")
                    }
                    .disabled(selectedTask.name.isEmpty)
                }
            }
        }
    }
}

#Preview {
    TaskDetailView(taskViewModel: TaskViewModelFactory.createTaskViewModel(), showTaskDetailsView: .constant(true), selectedTask: .constant(Task.createEmptyTasks()), refreshTaskList: .constant(false))
}
