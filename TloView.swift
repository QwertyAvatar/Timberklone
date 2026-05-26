import SwiftUI

struct TloView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue, Color.green]),
                startPoint: .top,
                endPoint: .bottom
            )
            .edgesIgnoringSafeArea(.all)
            VStack {
                Spacer()
                ZStack {
                    ChmuraView()
                        .scaleEffect(0.8)
                        .position(x: 320, y: 100)
                    ChmuraView()
                        .scaleEffect(0.6)
                        .position(x: 100, y: 150)
                }
            }
        }
    }
}

struct TloView_Previews: PreviewProvider {
    static var previews: some View {
        TloView()
    }
}
