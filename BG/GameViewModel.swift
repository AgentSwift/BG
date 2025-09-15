import Foundation
import Security

class GameViewModel: ObservableObject {
    @Published var dice1: Int = 1
    @Published var dice2: Int = 1

    func rollDice(usingCrypto: Bool = false) {
        if usingCrypto {
            dice1 = secureRandom()
            dice2 = secureRandom()
        } else {
            dice1 = Int.random(in: 1...6)
            dice2 = Int.random(in: 1...6)
        }
    }

    private func secureRandom() -> Int {
        var byte: UInt8 = 0
        let status = SecRandomCopyBytes(kSecRandomDefault, 1, &byte)
        if status == errSecSuccess {
            return Int(byte % 6) + 1
        } else {
            return Int.random(in: 1...6)
        }
    }
}
