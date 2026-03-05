//
//  ContentView.swift
//  Superhero Name Generator Assignment
//
//  Created by Charles Piao on 3/4/26.
//

import SwiftUI

struct ContentView: View {
    @State private var adjectives = ["Might", "Strong", "Quick", "Wise", "Brave"]
    @State private var nouns = ["Ronaldo", "Messi", "Padawan", "Jedi Knight", "Sith Lord"]
    @State private var currentAdjective: String = "???"
    @State private var currentNoun: String = "???"
    @State private var currentAdjectiveNum: Int = 0
    @State private var currentNounNum: Int = 0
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
                currentAdjectiveNum = generateNewName(lastNumber: currentAdjectiveNum, upperBound: adjectives.count-1)
                currentAdjective = adjectives[currentAdjectiveNum]
                currentNounNum = generateNewName(lastNumber: currentNounNum, upperBound: nouns.count-1)
                currentNoun = nouns[currentNounNum]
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
