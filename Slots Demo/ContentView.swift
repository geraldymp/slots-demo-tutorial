//
//  ContentView.swift
//  Slots Demo
//
//  Created by Geraldy on 05/08/25.
//

import SwiftUI

struct ContentView: View {

    @State private var symbols = ["apple", "star", "cherry"]
    @State private var backgrounds = [Color.white, Color.white, Color.white]
    @State private var credits = 100
    @State private var numbers = [0, 1, 2]

    var body: some View {
        ZStack {
            Rectangle()
                .foregroundStyle(
                    Color(red: 200 / 255, green: 143 / 255, blue: 32 / 255)
                )
                .ignoresSafeArea(.all)

            Rectangle()
                .foregroundStyle(
                    Color(red: 228 / 255, green: 195 / 255, blue: 76 / 255)
                )
                .rotationEffect(Angle(degrees: 45))
                .ignoresSafeArea()

            VStack {
                // Title
                Spacer()
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text("SwiftUI Slots Demo")
                        .bold()
                        .foregroundStyle(.white)
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                }
                .scaleEffect(1.5)
                Spacer()

                // Credit counters
                Text("Credits: " + String(credits))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(
                        Color(red: 200 / 255, green: 143 / 255, blue: 32 / 255)
                    )
                    .clipShape(.capsule)
                Spacer()

                // Slots
                HStack {
                    Spacer()
                    SlotItem(
                        imageName: $symbols[numbers[0]],
                        bgColor: $backgrounds[0]
                    )
                    SlotItem(
                        imageName: $symbols[numbers[1]],
                        bgColor: $backgrounds[1]
                    )
                    SlotItem(
                        imageName: $symbols[numbers[2]],
                        bgColor: $backgrounds[2]
                    )
                    Spacer()
                }
                Spacer()

                // Buttons
                Button(action: {
                    backgrounds = backgrounds.map { _ in
                        Color.white
                    }
                    credits -= 5

                    numbers = numbers.map { _ in
                        Int.random(in: 0...symbols.count - 1)
                    }

                    if numbers[0] == numbers[1] && numbers[1] == numbers[2] {
                        backgrounds = [Color.green, Color.green, Color.green]
                        credits += 50
                    }
                }) {
                    Text("SPIN!")
                        .bold()
                        .foregroundStyle(Color.white)
                }
                Spacer()

            }
        }
    }
}

#Preview {
    ContentView()
}
