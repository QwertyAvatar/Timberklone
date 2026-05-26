import SwiftUI

struct PienDrzewaView: View {
    let width: CGFloat = 100
    let height: CGFloat = UIScreen.main.bounds.height * 4 / 5
    let divisions: Int = 7
    let pieńOffsetY: CGFloat = UIScreen.main.bounds.height * 0.1

    var body: some View {
        ZStack(alignment: .top) {
            Rectangle()
                .fill(Color.brown)
                .frame(width: width, height: height)
                .cornerRadius(8)
            ForEach(0..<divisions, id: \.self) { index in
                Rectangle()
                    .fill(Color.black.opacity(0.3))
                    .frame(height: 2)
                    .offset(y: CGFloat(index) * (height / CGFloat(divisions)))
            }
            
            Rectangle()
                .fill(Color.black)
                .frame(width: width + 20, height: 8)
                .position(x: width / 2, y: height - 4)
        }
        .frame(width: width, height: height)
        .offset(y: -pieńOffsetY)
        .ignoresSafeArea(edges: .top)
    }
}

struct PienDrzewaView_Previews: PreviewProvider {
    static var previews: some View {
        PienDrzewaView()
            .previewLayout(.sizeThatFits)
    }
}
