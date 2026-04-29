//
//  ContentView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 4/22/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack (spacing: 12) {
            Image(systemName: "fork.knife.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(.orange)
            Text("Let Em Cook").font(.largeTitle).fontWeight(.bold)
            Text("Track your meals, hit your macros").font(.subheadline).foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
