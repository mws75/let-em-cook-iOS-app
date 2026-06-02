//
//  ContentView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 4/22/26.
//

import SwiftUI

struct ContentView: View {
    @State private var status: String = "Tap to fetch"
    var body: some View {
        RecipeLibraryView()
    }
}

#Preview {
    ContentView()
}
