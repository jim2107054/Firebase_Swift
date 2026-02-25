//
//  NoteViewModel.swift
//  firebasetest
//
//  Created by macos on 1/2/26.
//

import Foundation

import FirebaseFirestore
import FirebaseAuth

struct Note: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var content: String
    var userId: String  // Each note is linked to the user who created it
}


class FirestoreManager: ObservableObject {
    private var db = Firestore.firestore()
    @Published var notes = [Note]()
    
    // Helper: get current user's ID
    private var currentUserId: String? {
        return Auth.auth().currentUser?.uid
    }
    
    // Create Note — stores the current user's ID with the note
    func addNote(title: String, content: String) {
        guard let userId = currentUserId else {
            print("Error: No user signed in")
            return
        }
        let newNote = Note(title: title, content: content, userId: userId)
        
        do {
            _ = try db.collection("notes").addDocument(from: newNote)
        } catch {
            print("Error adding document: \(error)")
        }
    }
    
    // Read Notes — only fetches notes belonging to the current user
    func getNotes() {
        guard let userId = currentUserId else {
            print("Error: No user signed in")
            return
        }
        db.collection("notes")
            .whereField("userId", isEqualTo: userId)
            .order(by: "title")
            .addSnapshotListener { snapshot, error in
            if let error = error {
                print("Error getting notes: \(error)")
                return
            }
            
            self.notes = snapshot?.documents.compactMap { document in
                try? document.data(as: Note.self)
            } ?? []
        }
    }
    
    // Update Note — only allows updating if the note belongs to the current user
    func updateNote(note: Note) {
        guard let noteID = note.id else { return }
        guard let userId = currentUserId, note.userId == userId else {
            print("Error: Cannot update another user's note")
            return
        }
        
        do {
            try db.collection("notes").document(noteID).setData(from: note)
        } catch {
            print("Error updating note: \(error)")
        }
    }
    
    // Delete Note — only allows deleting if the note belongs to the current user
    func deleteNote(note: Note) {
        guard let noteID = note.id else { return }
        guard let userId = currentUserId, note.userId == userId else {
            print("Error: Cannot delete another user's note")
            return
        }
        
        db.collection("notes").document(noteID).delete { error in
            if let error = error {
                print("Error deleting note: \(error)")
            }
        }
    }
}
