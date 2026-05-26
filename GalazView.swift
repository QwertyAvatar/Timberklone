import Foundation
import SwiftUI

struct GalazView: View {
    var body: some View {
        HStack {
            Rectangle()
                .fill(Color.brown)
                .frame(width: 200, height: 15)
        }
    }
}

struct GalazView_Previews: PreviewProvider {
    static var previews: some View {
        GalazView()
    }
}
