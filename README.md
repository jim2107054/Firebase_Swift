# Note Taking App — Firebase Task

**Student Roll Number:** 2107054  
**Platform:** iOS (SwiftUI)  
**Backend:** Firebase (Authentication + Firestore)  
**Repository:** [https://github.com/jim2107054/Firebase_Swift](https://github.com/jim2107054/Firebase_Swift)

---

## Demo Video

**[Watch the App in Action](https://drive.google.com/file/d/1EPFGHX6kcH1x21PomaZF5GIgSuEhsbn-/view?usp=sharing)**

Click the link above to see a full walkthrough of the app — including sign up, sign in, creating notes, deleting notes, and signing out.

---

## Overview

This is an iOS Note Taking App built with SwiftUI and powered by Firebase. It demonstrates full CRUD (Create, Read, Update, Delete) operations on a cloud Firestore database with secure, user-specific data isolation via Firebase Authentication.

Each user can only see, add, edit, and delete their own notes — no user can access another user's data.

---

## Features

| Feature           | Description                                                      |
| ----------------- | ---------------------------------------------------------------- |
| Sign Up           | Register a new account with email and password via Firebase Auth |
| Sign In           | Log in to an existing account securely                           |
| Sign Out          | Securely log out from the app                                    |
| Add Note          | Create a new note with a title and content                       |
| View Notes        | View all personal notes in a clean list                          |
| Delete Note       | Delete notes via trash button or swipe-to-delete                 |
| Edit Note (swipe) | Swipe right on any note to access the edit action                |
| Load Samples      | Populate the app with 5 sample notes for quick testing           |
| Real-time Sync    | All data syncs instantly with the Firestore cloud database       |

---

## Project Architecture

The app follows the MVVM (Model-View-ViewModel) design pattern, keeping business logic cleanly separated from the UI layer.

```
firebase-task/
├── firebase_taskApp.swift      # App entry point, Firebase init, Auth gate
├── ContentView.swift           # Main Notes list UI
├── AddNoteView.swift           # Sheet for adding a new note
├── AuthViewModel.swift         # ViewModel — Firebase Auth (Sign In/Up/Out)
├── NoteViewModel.swift         # ViewModel + Model — Firestore CRUD for Notes
└── GoogleService-Info.plist    # Firebase project configuration
```

### Key Files

- **`firebase_taskApp.swift`** — Configures Firebase on launch and conditionally shows either the Auth screen or the Notes list based on sign-in state.
- **`AuthViewModel.swift`** — Manages all Firebase Authentication logic using `@Published` properties and an `AuthStateDidChangeListener`.
- **`NoteViewModel.swift`** — Defines the `Note` model (Codable + Identifiable) and `FirestoreManager`, which handles all Firestore CRUD operations scoped to the current user.
- **`ContentView.swift`** — Displays the list of notes, toolbar actions (Add / Load Samples), delete functionality, and the Sign Out button.
- **`AddNoteView.swift`** — A modal sheet form for creating new notes.

---

## Tech Stack

| Technology                 | Purpose                                    |
| -------------------------- | ------------------------------------------ |
| SwiftUI                    | Declarative UI framework for iOS           |
| Firebase Authentication    | Email/password sign-up and sign-in         |
| Cloud Firestore            | NoSQL real-time database for storing notes |
| MVVM Pattern               | Separation of UI and business logic        |
| Combine / ObservableObject | Reactive state management                  |

---

## Security and Data Isolation

- Every `Note` document in Firestore stores a `userId` field linked to the authenticated user's UID.
- `FirestoreManager.getNotes()` filters notes using `.whereField("userId", isEqualTo: currentUserId)`, ensuring users can only access their own notes.
- Update and delete operations also verify `note.userId == currentUserId` before proceeding.

---

## Getting Started

### Prerequisites

- Xcode 15 or later
- iOS 16+ device or simulator
- An active Firebase project with Authentication (Email/Password) and Firestore enabled

### Setup

1. **Clone the repository:**

   ```bash
   git clone https://github.com/jim2107054/Firebase_Swift.git
   cd Firebase_Swift
   ```

2. **Open in Xcode:**

   ```
   Open the .xcodeproj or .xcworkspace file in Xcode.
   ```

3. **Configure Firebase:**
   - Replace the existing `GoogleService-Info.plist` with your own from the Firebase Console.
   - Ensure Email/Password sign-in is enabled in Firebase Auth settings.
   - Ensure Firestore is created (start in test mode for development).

4. **Add Firebase SDK via Swift Package Manager:**
   - In Xcode, go to File > Add Packages
   - Add: `https://github.com/firebase/firebase-ios-sdk`
   - Include: `FirebaseAuth`, `FirebaseFirestore`

5. **Build and Run:**
   - Select a simulator or connected device
   - Press `Cmd + R` to build and run

---

## App Flow

```
App Launch
    |
    v
Is User Signed In?
    |
    |-- NO  --> Auth Screen (Sign In / Sign Up)
    |               |
    |               v
    |         Successful Auth
    |               |
    +-- YES --> Notes List (ContentView)
                    |
                    |-- Add Note --> AddNoteView Sheet --> Saved to Firestore
                    |-- Delete Note --> Removed from Firestore
                    |-- Swipe on Note --> Edit action
                    |-- Load Samples --> Seeds 5 sample notes
                    +-- Sign Out --> Back to Auth Screen
```

---

## Data Model

```swift
struct Note: Identifiable, Codable {
    @DocumentID var id: String?   // Firestore document ID
    var title: String             // Note title
    var content: String           // Note content/body
    var userId: String            // UID of the owner (Firebase Auth)
}
```

---

## Author

**Roll Number:** 2107054  
Built as part of a Firebase integration task for demonstrating SwiftUI + Firebase MVVM architecture.

---

## License

This project is for educational purposes.
