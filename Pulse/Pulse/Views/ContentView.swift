import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var taskStore: TaskStore
    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                summaryCard
                taskList
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Pulse")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Label("\(taskStore.pendingCount) pending", systemImage: "circle")
                        Label("\(taskStore.completedCount) done", systemImage: "checkmark.circle.fill")
                    } label: {
                        Image(systemName: "chart.bar.fill")
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                addTaskBar
            }
        }
    }

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(greeting)
                .font(.title2.bold())

            Text("You have \(taskStore.pendingCount) task\(taskStore.pendingCount == 1 ? "" : "s") left today.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .padding()
    }

    private var taskList: some View {
        List {
            if taskStore.tasks.isEmpty {
                ContentUnavailableView(
                    "No tasks yet",
                    systemImage: "checklist",
                    description: Text("Add your first task below.")
                )
                .listRowBackground(Color.clear)
            } else {
                ForEach(taskStore.tasks) { task in
                    TaskRow(task: task) {
                        withAnimation(.snappy) {
                            taskStore.toggle(task)
                        }
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            withAnimation {
                                taskStore.delete(task)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
                .onDelete(perform: taskStore.delete)
            }
        }
        .listStyle(.insetGrouped)
    }

    private var addTaskBar: some View {
        HStack(spacing: 12) {
            TextField("New task", text: $newTaskTitle)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .onSubmit(addTask)

            Button(action: addTask) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
            .disabled(newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding()
        .background(.bar)
    }

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: .now)
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        default: return "Good evening"
        }
    }

    private func addTask() {
        taskStore.addTask(title: newTaskTitle)
        newTaskTitle = ""
    }
}

#Preview {
    ContentView()
        .environmentObject(TaskStore())
}
