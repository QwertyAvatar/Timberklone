import SwiftUI

struct ProgressBarView: View {
    @Binding var progress: CGFloat
    
    var body: some View {
        ZStack {
            Rectangle()
                .stroke(Color.black, lineWidth: 3)
                .frame(width: UIScreen.main.bounds.width / 3, height: 10)
                .cornerRadius(5)
                .offset(y: -435)
            Rectangle()
                .fill(Color.pink)
                .frame(width: UIScreen.main.bounds.width / 3 * max(0, progress), height: 10)
                .cornerRadius(5)
                .offset(x: -UIScreen.main.bounds.width / 3 * (1 - max(0, progress)) / 2, y: -435)
        }
    }
}