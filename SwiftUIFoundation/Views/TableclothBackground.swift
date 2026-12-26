import SwiftUI

struct TableclothBackground: View {
    var body: some View {
        Canvas { context, size in
            let squareSize: CGFloat = 52
            let darkGreen = Color(red: 10 / 255, green: 95 / 255, blue: 81 / 255)
            let lightGreen = Color.white.opacity(0.07)

            context.fill(
                Path(CGRect(origin: .zero, size: size)),
                with: .color(darkGreen)
            )

            for row in 0...Int(ceil(size.height / squareSize)) {
                for column in 0...Int(ceil(size.width / squareSize)) {
                    let origin = CGPoint(
                        x: CGFloat(column) * squareSize,
                        y: CGFloat(row) * squareSize
                    )

                    if (row + column).isMultiple(of: 2) {
                        let square = CGRect(
                            origin: origin,
                            size: CGSize(width: squareSize, height: squareSize)
                        )
                        context.fill(Path(square), with: .color(lightGreen))
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    TableclothBackground()
}
