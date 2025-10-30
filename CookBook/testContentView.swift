import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct testContentView: View {
    @StateObject private var viewModel = GoogleAuthViewModel()

    var body: some View {
        VStack(spacing: 20) {
            HomeView()
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
        }

    }

#Preview {
    testContentView()
}
