import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct WelcomeView: View {
    @StateObject private var viewModel = GoogleAuthViewModel()
    @State private var showHome = false

    var body: some View {
        NavigationStack {
            ZStack {
                Image("Welcome")
                    .resizable()
                    .scaledToFill()
                    .clipShape(ContainerRelativeShape())
                    .ignoresSafeArea()

                VStack(spacing: 600) {
                    Text("Welcome to Cookbook")
                        .font(.system(size: 40, weight: .bold, design: .serif))
                        .foregroundColor(.black)

                    HStack {
                        NavigationLink(destination: SignUpView()) {
                            Text("Sign Up")
                                .frame(width: 180, height: 40)
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.black)
                                .border(.black, width: 2)
                        }
                        .padding()

                        NavigationLink(destination: SignInView()) {
                            Text("Sign In")
                                .frame(width: 180, height: 40)
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.black)
                                .border(.black, width: 2)
                        }
                    }
                }

                VStack {
                    GoogleSignInButton {
                        Task {
                            await viewModel.signIn()
                        }
                    }
                    .frame(width: 370, height: 50)
                    .padding(.top, 800)
                }
            }
        }
        .onReceive(viewModel.$isLoggedIn) { loggedIn in
            if loggedIn {
                showHome = true
            }
        }
        .fullScreenCover(isPresented: $showHome) {
            HomeView()
        }
    }
}
