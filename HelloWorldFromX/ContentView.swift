//
//  ContentView.swift
//  HelloWorldFromX
//
//  Created by Dave Cassidy on 9/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var greeting = "Hello Dave from X" // holds mutable text
    // Q: Why @State?  A: Updates UI when greeting changes, like a toybox label.

    var body: some View {
        VStack(spacing: 20) {
            Text(greeting) // Displays a string
                .font(.title)
                .foregroundColor(.blue)
                // Q: Why colors  A: Displays in colors
            Button("Change Greeting") {
                if greeting == "Hello Dave from X" {
                    greeting = "Hello Dave from SwiftUI!"
                }else {
                    greeting = "Hello Dave from X"
                }
                print("Changed greeting to: \(greeting)")
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            // Why Button? A: Triggers and action, like opening a toy box
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
