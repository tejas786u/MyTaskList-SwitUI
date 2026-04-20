//
//  TaskViewModelFactory.swift
//  MyTaskList-SwiftUI
//
//  Created by Tejas Patel on 15/03/25.
//

import Foundation

final class TaskViewModelFactory {
    static func createTaskViewModel() -> TaskViewModel {
        return TaskViewModel(taskRepository: TaskRepositoryImplementation())
    }
}
