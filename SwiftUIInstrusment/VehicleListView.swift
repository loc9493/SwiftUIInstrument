//
//  ContentView.swift
//  SwiftUIInstrusment
//
//  Created by loc.nguyen on 3/8/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(VehicleListViewModel.self) private var viewModel
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.vehicles) { item in
                    CarDetailView(vehicle: item)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

struct CarDetailView: View {
    let vehicle: Vehicle
    @Environment(VehicleListViewModel.self) private var viewModel
    var body: some View {
        VStack {
            HStack {
                Text("Manufacturer:")
                Text(vehicle.manufacturer)
                Spacer()
                Text("Make:")
                Text(vehicle.make)
            }
            HStack {
                Text("Color")
                Text(vehicle.make)
                Spacer()
            }
            HStack {
                Text("Price:")
                Text(vehicle.priceString())
//                Text(vehicle.priceStringGlobal())
                Spacer()
            }
        }
        .padding()
        .overlay(alignment: .trailing) {
            let isFaved = viewModel.isFaved(vehicle: vehicle)
            Button {
                viewModel.toggleFav(vehicle: vehicle)
            } label: {
                isFaved ?
                Image(systemName: "heart.fill")
                : Image(systemName: "heart")
            }
            .position(x: 24, y: 100)
        }
        
    }
}
