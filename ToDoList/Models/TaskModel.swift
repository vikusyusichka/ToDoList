//
//  TaskModel.swift
//  ToDoList
//
//  Created by Вікторія Фенцик on 09.01.2026.
//

import Foundation

struct TaskModel: Identifiable {
    let id: UUID = UUID()
    let title: String
    var isCompleted: Bool = false
}
