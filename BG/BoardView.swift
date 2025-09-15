import SwiftUI

struct BoardView: View {
    var body: some View {
        GeometryReader { geometry in
            Image("board")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: geometry.size.width, height: geometry.size.height)
                .clipped()
                .ignoresSafeArea()
        }
    }
}
