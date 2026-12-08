//
// PackingListView.swift
// My_Journy
//
// Created by Jonas Mahlburg on 02.12.25.
//
import SwiftUI
import SwiftData

struct PackingList: View {
    @Bindable var journey: Journey
    
    @State private var newItemText: String = ""
    
    private var vehicleIcon: String {
        journey.vehicle.iconName
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Section {
                    HStack {
                        TextField("What do you want to bring?", text: $newItemText)
                            .textFieldStyle(.roundedBorder)
                        
                        Button {
                            addItem()
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                        }
                        .disabled(newItemText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                    .padding([.horizontal, .top])
                } header: {
                    Text("Add New Item")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.leading)
                }
                
                Section {
                    if let packlist = journey.packlist, packlist.isEmpty {
                        Spacer()
                        Text("I'm packing my suitcase with...")
                        Spacer()
                    }else{
                        List {
                            ForEach(Array((journey.packlist ?? []).enumerated()), id: \.element.id) { index, item in
                                Toggle(isOn: Binding(
                                    get: {
                                        if let list = journey.packlist, list.indices.contains(index) {
                                            return list[index].isPacked
                                        }
                                        return false
                                    },
                                    set: { newValue in
                                        if journey.packlist == nil { journey.packlist = [] }
                                        if let list = journey.packlist, list.indices.contains(index) {
                                            list[index].isPacked = newValue
                                            journey.packlist = list
                                        }
                                    }
                                )) {
                                    Text(item.name)
                                }
                            }
                            .onDelete(perform: deleteItems)
                        }
                    }
                } header: {
                    HStack {
                        Image(systemName: vehicleIcon)
                        Text("Packing List for \(journey.destination)")
                    }
                    .font(.headline)
                    .padding(.leading)
                }
                
                Spacer()
            }
            .navigationTitle("Packing List 🎒")
            .toolbar {
                EditButton()

            }
        }
    }
    
    func addItem() {
        let trimmedItem = newItemText.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmedItem.isEmpty {
            if journey.packlist == nil { journey.packlist = [] }
            journey.packlist?.append(PackItem(name: trimmedItem, isPacked: false))
            newItemText = ""
        }
    }

    func deleteItems(offsets: IndexSet) {
        guard let packlist = journey.packlist else { return }
        let itemsToDelete = offsets.map { packlist[$0] }
        journey.packlist?.remove(atOffsets: offsets)
        // Nur aus dem Array entfernen würde den Eintrag in der Datenbank verwaist zurücklassen
        for item in itemsToDelete {
            item.modelContext?.delete(item)
        }
    }
    
}
