import SwiftUI

struct ContentView: View {
    @StateObject private var firestoreManager = FirestoreManager()
    @State private var showingAddNote = false
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(firestoreManager.notes) { note in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(note.title)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                Text(note.content)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                            }
                            Spacer()
                            Button(action: {
                                firestoreManager.deleteNote(note: note)
                            }) {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                        .padding(.vertical, 4)
                        .swipeActions(edge: .leading) {
                            Button {
                                // future edit functionality here
                                showingAddNote = true
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            .tint(.blue)
                        }
                    }
                    .onDelete(perform: deleteNotes)
                }
                .navigationTitle("Notes")
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Load Samples") {
                            seedSampleNotes()
                        }
                        .font(.caption)
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            showingAddNote = true
                        }) {
                            Image(systemName: "plus")
                        }
                    }
                }
                .onAppear {
                    firestoreManager.getNotes()
                }
                .sheet(isPresented: $showingAddNote, onDismiss: {
                    // refresh list automatically when sheet is closed
                    firestoreManager.getNotes()
                }) {
                    AddNoteView(firestoreManager: firestoreManager)
                }

                Spacer()
                
                Button(action: {
                    authViewModel.signOut()
                }) {
                    Text("Sign Out")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
        }
    }
    
    private func deleteNotes(at offsets: IndexSet) {
        offsets.forEach { index in
            let note = firestoreManager.notes[index]
            firestoreManager.deleteNote(note: note)
        }
    }
    
    private func seedSampleNotes() {
        let samples = [
            ("Core Data vs Core Data + Firebase", "For the presentation, I'll explain my decision to use Firestore for real-time syncing instead of local Core Data. Need to highlight syncing speed."),
            ("SwiftUI MVVM Architecture", "Emphasize how the presentation layer stays clean by moving all Firebase and business logic into ObservableObjects (ViewModels)."),
            ("UI & User Experience", "Point out the interactive UI components: smooth delete interactions, the custom badge showing Roll: 2107104, and modern lists."),
            ("Backend Security", "Mention how Firestore Security Rules could be implemented to ensure users can only read and write their own Note documents."),
            ("Project Learnings", "Discuss the challenges of handling asynchronous network calls with Firebase and making state management reactive using Combine mechanisms.")
        ]
        for sample in samples {
            firestoreManager.addNote(title: sample.0, content: sample.1)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthViewModel())
    }
}
