//
//  ContentView.swift
//  Slots Demo
//
//  Created by Geraldy on 05/08/25.
//

import SwiftUI

struct ContentView: View {
    
    private var symbols = ["apple", "star", "cherry"]
    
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
                Spacer( )

                // Slots
                HStack {
                    Spacer()
                    Image(symbols[numbers[0]])
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .background(Color.white.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    Image(symbols[numbers[1]])
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .background(Color.white.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    Image(symbols[numbers[2]])
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .background(Color.white.opacity(0.6))
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    Spacer()
                }
                Spacer()
                
                // Buttons
                Button(action: {
                    credits -= 5
                    
                    numbers[0] = Int.random(in: 0...symbols.count-1)
                    numbers[1] = Int.random(in: 0...symbols.count-1)
                    numbers[2] = Int.random(in: 0...symbols.count-1)
                    
                    if numbers[0] == numbers[1] && numbers[1] == numbers[2] {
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
