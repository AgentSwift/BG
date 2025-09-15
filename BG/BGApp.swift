import SwiftUI

@main
struct BGApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(GameViewModel())
        }
    }
}
