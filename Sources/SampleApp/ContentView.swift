import SwiftUI

struct ContentView: View {
    @State private var store = BuildQueueStore()
    @State private var newItem = ""

    var body: some View {
        NavigationStack {
            List {
                Section("Summary") {
                    HStack {
                        Text("Completed")
                        Spacer()
                        Text("\(store.completedCount)")
                            .accessibilityIdentifier("completedCount")
                    }
                    Button("Run Next Step") {
                        store.completeNext()
                    }
                    .accessibilityIdentifier("runNextButton")
                    .disabled(store.items.isEmpty)
                }

                Section("Queued Steps") {
                    ForEach(Array(store.items), id: \.self) { item in
                        Text(item)
                    }
                }
            }
            .navigationTitle("macCI Sample")
        }
    }
}
