//
//  HomeView.swift
//  MyTaskList-SwiftUI
//
//  Created by Tejas Patel on 12/03/25.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var taskViewModel: TaskViewModel = TaskViewModelFactory.createTaskViewModel()
    @State private var pickerFilter: [String] = ["Active", "Completed"]
    @State private var defaultPickerSelection: String = "Active"
    @State private var showAddTaskView: Bool = false
    @State private var showTaskDetailView: Bool = false
    @State private var selectedTask: Task = Task.createEmptyTasks()
    @State private var refreshTaskList: Bool = false
    
    var body: some View {
        NavigationStack {
            Picker("Picker filter", selection: $defaultPickerSelection) {
                ForEach(pickerFilter, id: \.self) {
                    Text($0)
                }
            }.pickerStyle(.segmented)
                .padding()
                .onChange(of: defaultPickerSelection) { _, _ in
                    taskViewModel.getTasks(isCompleted: defaultPickerSelection == "Active")
                }
            List(taskViewModel.tasks, id: \.id) { task in
                VStack(alignment: .leading) {
                    Text(task.name)
                        .font(.title)
                    HStack {
                        Text(task.description)
                            .font(.subheadline)
                            .lineLimit(2)
                        Spacer()
                        Text(task.finishDate.toString())
                            .font(.subheadline)
                    }
                }
                .onTapGesture {
                    selectedTask = task
                    showTaskDetailView.toggle()
                }
            }
            .onChange(of: refreshTaskList, { _, _ in
                taskViewModel.getTasks(isCompleted: defaultPickerSelection != "Active")
            })
            .onAppear {
                taskViewModel.getTasks(isCompleted: true)
            }
            .listStyle(.plain)
            .navigationTitle("Home")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button{
                        showAddTaskView = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddTaskView) {
                AddTaskView(taskViewModel: taskViewModel,
                            showAddTaskView: $showAddTaskView, refreshTaskList: $refreshTaskList)
            }
            .sheet(isPresented: $showTaskDetailView) {
                TaskDetailView(taskViewModel: taskViewModel,
                               showTaskDetailsView: $showTaskDetailView,
                               selectedTask: $selectedTask, refreshTaskList: $refreshTaskList)
            }
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
