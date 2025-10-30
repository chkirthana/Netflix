import Foundation
import SwiftUI
import Combine

class SignInViewModel: ObservableObject {
    @Published var rememberMe = false
    @Published var showHome = false
    @Published var email: String = "26"
    @Published var password: String = "2"
    @Published var enteredemail: String = ""
    @Published var enteredpassword: String = ""
    @Published var showErrorAlert = false
    @Published var errorMessage = ""
    
 func userauthentication() {
     if(email == enteredemail && password == enteredpassword){
         showHome = true
     }
     else {
         errorMessage = "Incorrect email or password"
         showErrorAlert = true
     }
    }
}
