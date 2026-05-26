import SwiftUI

struct ChmuraView: View {
    var body: some View {
        ZStack {
            HStack(spacing: -20) {
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
            }
            .offset(y: 10)
            HStack(spacing: -20) {
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
            }
            .offset(y: -20)
        }
    }
}

struct ChmuraView_Previews: PreviewProvider {
    static var previews: some View {
        ChmuraView()
            .padding()
            .background(Color.blue)
    }
}
