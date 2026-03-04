//
//  ContentView.swift
//  Superhero Name Generator Assignment
//
//  Created by Charles Piao on 3/4/26.
//

import SwiftUI

struct ContentView: View {
    @State private var adjectives = ["Might", "Wise", "Brave", "Strong", "Quick", "Wise", "Brave", "Strong", "Quick"]
    @State private var nouns = ["Jedi", "Sith", "Padawan", "Jedi Knight", "Sith Lord", "Padawan", "Jedi Knight", "Sith Lord", "Padawan"]
    @State private var currentAdjective: String = "???"
    @State private var currentNoun: String = "???"
    var body: some View {
        VStack {
            Text("Your Superhero Identity:")
                .font(.headline)
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("\(currentAdjective) \(currentNoun)")
                .font(.largeTitle)
                .fontWeight(.bold)
            Button("Generate Name") {
                currentAdjective = adjectives.randomElement()!
                currentNoun = nouns.randomElement()!
            }
            .buttonStyle(.borderedProminent)
            .foregroundStyle(Color.black)
        }
        .padding()
    }
    func generateNewName(lastNumber: Int, upperBound: Int) -> Int{
        var newNumber: Int
        repeat {
            newNumber = Int.random(in: 0..<upperBound)
        } while newNumber == lastNumber
        return newNumber
    }
}

#Preview {
    ContentView()
}
