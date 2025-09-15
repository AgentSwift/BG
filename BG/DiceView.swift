import SwiftUI
import Security

struct DiceView: View {
    @EnvironmentObject var game: GameViewModel
    @State private var animate = false

    var body: some View {
        HStack(spacing: 40) {
            diceImage(for: game.dice1)
            diceImage(for: game.dice2)
        }
        .padding()
        .scaleEffect(animate ? 1.2 : 1.0)
        .rotation3DEffect(.degrees(animate ? 360 : 0), axis: (x: 1, y: 1, z: 0))
        .animation(.easeInOut(duration: 0.4), value: animate)
        .contentShape(Rectangle())
        .onTapGesture {
            animate = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                game.rollDice(usingCrypto: true)
                animate = false
            }
        }
    }

    private func diceImage(for value: Int) -> some View {
        Image("dice\(value)")
            .resizable()
            .frame(width: 70, height: 70)
            .shadow(radius: 3)
    }
}
