import SwiftUI

struct SiekieraView: View {
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.brown)
                .frame(width: 60, height: 10)
            TrapezoidShape()
                .fill(Color.gray)
                .frame(width: 30, height: 15)
                .offset(x: 20, y: 10)
        }
    }
}

struct TrapezoidShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + 5, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - 5, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

struct SiekieraView_Previews: PreviewProvider {
    static var previews: some View {
        SiekieraView()
    }
}
