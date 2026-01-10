//
//  ContentView.swift
//  ToDoList
//
//  Created by Вікторія Фенцик on 05.01.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isModal = false
    @State private var tasks: [TaskModel] = []
    
    var body: some View {
        NavigationStack {
            List{
                ForEach($tasks){ $task in
                    ListRowView(task: $task)
                }
                .onDelete{ IndexSet in tasks.remove(atOffsets: IndexSet)
                }
            }
            .navigationTitle("All tasks")
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading) {
                        EditButton()
                }
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button{
                        isModal = true
                    } label: {
                        Label("Add Task", systemImage: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $isModal){
            AddTaskView(isModal: $isModal){ newTask in
                tasks.append(newTask)
            }
            .presentationDetents([.medium])
        }

    }
}

#Preview {
    ContentView()
}
