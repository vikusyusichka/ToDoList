//
//  AddTaskView.swift
//  ToDoList
//
//  Created by Вікторія Фенцик on 06.01.2026.
//

import SwiftUI

struct AddTaskView: View {
    @Binding var isModal: Bool
    @State private var newTaskTitle: String = ""
    let onAdd: (TaskModel) -> Void
    var body: some View {
        NavigationStack{
            VStack(spacing: 25){
                TextField("Title", text: $newTaskTitle)
                    .frame(width: 250, height: 50)
                    .padding(.horizontal, 20)
                    .background(Color(UIColor.systemGray6))
                    .cornerRadius(25)
                Button{
                    let newTask = TaskModel(title: newTaskTitle)
                    onAdd(newTask)
                    isModal = false
                } label: {
                    Text("Add")
                        .frame(width: 150, height: 55)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .toolbar{
                    ToolbarItemGroup(placement: .navigationBarTrailing) {
                        Button{
                            isModal = false
                        } label: {
                            Image(systemName: "multiply.circle")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    AddTaskView(isModal: .constant(false)) { _ in }
}
