import SwiftUI
import Foundation

struct DrwalView: View {
    var body: some View {
        VStack(spacing: 0) {
            Circle()
                .fill(Color.pink)
                .frame(width: 50, height: 50)
            Rectangle()
                .fill(Color.blue)
                .frame(width: 30, height: 60)
            HStack(spacing: 10) {
                Rectangle()
                    .fill(Color.black)
                    .frame(width: 10, height: 30)
                Rectangle()
                    .fill(Color.black)
                    .frame(width: 10, height: 30)
            }
        }
    }
}

struct DrwalView_Previews: PreviewProvider {
    static var previews: some View {
        DrwalView()
    }
}
