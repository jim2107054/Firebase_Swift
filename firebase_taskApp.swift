import SwiftUI
import Firebase

@main
struct firebasetestApp: App {
    
    @StateObject private var viewModel = AuthViewModel()

    @State private var email = ""
    @State private var password = ""

    init()
    {
        FirebaseApp.configure()
        print("Firebase Configured Successfully!")
        
    }
    
    var body: some Scene {
        WindowGroup {
            VStack {
                if viewModel.isSignedIn {
                    ContentView() .environmentObject(viewModel)
                    
                } else {
                    Text("Note Taking App")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.bottom, 4)
                    
                    Text("Roll: 2107054")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .padding(.bottom, 30)
                    
                    TextField("Email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    SecureField("Password", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    HStack {
                        Button("Sign In") {
                            viewModel.signIn(email: email, password: password)
                        }
                        Button("Sign Up") {
                            viewModel.signUp(email: email, password: password)
                        }
                    }
                }
            }
            .padding()
        }
    }
}
