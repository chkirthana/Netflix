import SwiftUI

struct CheckBoxView: View {
    @Binding var checked: Bool
    var label: String
    var body: some View {
        Button(action: { checked.toggle() }) {
            HStack {
                Image(systemName: checked ? "checkmark.square" : "square")
                    .foregroundColor(.white)
                    .font(.title2)
                Text(label)
                    .foregroundStyle(.white)
            }
        }
        .buttonStyle(.plain)
    }
}

struct SignInView: View {
    @StateObject var viewModel = SignInViewModel()

    var body: some View {
        ZStack {
            Image("Netflix(Sign-In)")
                .resizable()
                .opacity(20)
                .ignoresSafeArea()
            Color.black.opacity(0.5)
                .ignoresSafeArea()
            VStack {
                Text("Sign In")
                    .frame(width: 350, height: 50)
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                TextField("Email", text: $viewModel.enteredemail)
                    .padding()
                    .frame(width: 350, height: 50)
                    .background(Color.white)
                    .cornerRadius(10)
                TextField("Password", text: $viewModel.enteredpassword)
                    .padding()
                    .frame(width: 350, height: 50)
                    .background(Color.white)
                    .cornerRadius(10)
                
                Button(action: {
                    viewModel.userauthentication()
                }) {
                    Text("Sign In")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 350, height: 50)
                        .background(Color.red)
                }
                .padding()
                .fullScreenCover(isPresented: $viewModel.showHome) {
                    ContentView()
                }
                .alert("ERROR", isPresented: $viewModel.showErrorAlert, actions: {
                    Button("OK", role: .cancel) {}
                }, message: {
                    Text(viewModel.errorMessage)
                })

                HStack(spacing: 80){
                    CheckBoxView(checked: $viewModel.rememberMe, label: "Remember me")
                        .foregroundColor(.white)
                    Text("Need help?")
                        .font(.title3)
                        .foregroundStyle(.white)
                }
                HStack {
                    Text("New to Netflix?")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .padding(.top)
                    Button(action: {}) {
                        Text("Sign Up")
                            .font(.title2)
                            .foregroundColor(.white)
                            .bold()
                            .padding(.top)
                    }
                }
                VStack{
                    Text("This page is protected by reCAPTCHA to ensure that you are not a bot.")
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .padding(.top)
                        .frame(width: 350, height: 50)
                }
            }
            .frame(width: 450, height: 550)
            .background(Color.black)
        }
    }
}

#Preview {
    SignInView()
}
