//
//  ListRowView.swift
//  ToDoList
//
//  Created by Вікторія Фенцик on 07.01.2026.
//

import SwiftUI

struct ListRowView: View {
    @Binding var task: TaskModel
    var body: some View {
        HStack {
            Button{
                task.isCompleted.toggle()
            } label: {
                Image(systemName: task.isCompleted ? "checkmark.circle" : "circle" )
                    .foregroundColor(.gray)
                    .padding(.horizontal, 10)
            }
            Text(task.title)
        }
        .frame(maxWidth: .infinity,  alignment: .leading)
        .padding(.vertical, 10)
    }
}

#Preview {
    ListRowView(task: .constant(TaskModel(title: "1")))
}
