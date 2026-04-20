//
//  TaskViewModel.swift
//  MyTaskList-SwiftUI
//
//  Created by Tejas Patel on 12/03/25.
//

import Foundation

final class TaskViewModel: ObservableObject {
    
    //Source of truth - check
    @Published var tasks: [Task] = []
    private let taskRepository: TaskRepository
//    private var tempTask = Task.createMockTasks()
    
    init(taskRepository: TaskRepository) {
        self.taskRepository = taskRepository
    }
    
    func getTasks(isCompleted: Bool) {
//        tasks = tempTask.filter { $0.isCompleted == !isActive }
        self.tasks = taskRepository.get(isCompleted: isCompleted)
    }
    
    func addTask(task: Task) -> Bool {
//        let taskId = Int.random(in: 4...100)
//        let taskToAdd = Task(id: taskId,
//                             name: task.name,
//                             description: task.description,
//                             isCompleted: false,
//                             finishDate: task.finishDate)
//        tempTask.append(taskToAdd)
        return taskRepository.add(task: task)
        
    }
    
    func updateTask(task: Task) -> Bool {
//        if let index = tempTask.firstIndex(where: {$0.id == task.id}) {
//            tempTask[index].name = task.name
//            tempTask[index].description = task.description
//            tempTask[index].finishDate = task.finishDate
//            tempTask[index].isCompleted = task.isCompleted
//            return true
//        }
        return taskRepository.update(task: task)
    }
    
    func deleteTask(task: Task) -> Bool {
//        if let index = tempTask.firstIndex(where: {$0.id == task.id}) {
//            tempTask.remove(at: index)
//            return true
//        }
        return taskRepository.delete(task: task)
    }
}
