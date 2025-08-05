//
//  SwiftUIInstrusmentApp.swift
//  SwiftUIInstrusment
//
//  Created by loc.nguyen on 3/8/25.
//

import SwiftUI

@main
struct SwiftUIInstrusmentApp: App {
    @State var viewModel = VehicleListViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
        }
    }
}
