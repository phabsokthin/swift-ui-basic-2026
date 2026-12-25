import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 0) {
            UIHeaderBar(title: "My Form", subtitle: "Fill in your details")
            
            VStack(spacing: 16) {
                // your fields, toggle and button
            }
            .padding()
            
            Spacer()
        }
        
        .background(Color.white)              // add
        .environment(\.colorScheme, .light)   // add: content stays light
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
