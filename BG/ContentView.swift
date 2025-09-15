//
//  ContentView.swift
//  BG
//
//  Created by Valentin on 14.09.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            BoardView()
            VStack {
                Spacer()
                DiceView()
                    .padding(.bottom, 30)
            }
        }
        .ignoresSafeArea()
        .onAppear {
            UIDevice.current.setValue(
                UIInterfaceOrientation.landscapeLeft.rawValue,
                forKey: "orientation"
            )
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(GameViewModel())
}
