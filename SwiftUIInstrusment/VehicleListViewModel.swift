//
//  VehicleListViewModel.swift
//  SwiftUIInstrusment
//
//  Created by loc.nguyen on 3/8/25.
//

import Foundation
import SwiftUI
import Fakery
import Combine

@available(iOS 17.0, *)
@Observable
class VehicleListViewModel {
    var vehicles: [Vehicle] = []
//    var favVehicles: [Vehicle] = []
    var favCollection: FavoriteCollection = .init()
    init() {
        self.vehicles = Vehicle.make(number: 20)
    }
    
    func toggleFav(vehicle: Vehicle) {
        let isFaved = isFaved(vehicle: vehicle)
        isFaved ? removeFav(vehicle: vehicle) : addToFav(vehicle: vehicle)
    }
    func isFaved(vehicle: Vehicle) -> Bool {
        return favCollection.favVehicles.contains(where: { $0.id == vehicle.id })
    }
    
    func addToFav(vehicle: Vehicle) {
        if !favCollection.favVehicles.contains(where: { $0.id == vehicle.id }) {
            favCollection.favVehicles.append(vehicle)
        }
    }
    
    func removeFav(vehicle: Vehicle) {
        if !favCollection.favVehicles.contains(where: { $0.id == vehicle.id }) {
            favCollection.favVehicles.append(vehicle)
        }
        favCollection.favVehicles.removeAll(where: { $0.id == vehicle.id})
    }
}

@Observable
class FavoriteCollection: Identifiable, Equatable {
    static func == (lhs: FavoriteCollection, rhs: FavoriteCollection) -> Bool {
        lhs.id == rhs.id
    }
    
    var id = 1001
    var favVehicles: [Vehicle] = []
}

struct Vehicle: Identifiable {
    let id = UUID()
    let manufacturer: String
    let make: String
    let color: String
    var price: Double = 0.0
    init(manufacturer: String, make: String, color: String) {
        self.manufacturer = manufacturer
        self.make = make
        self.color = color
    }
    
    init() {
        let faker = Faker(locale: "nb-NO")
        self.manufacturer = faker.vehicle.manufacture() //=> "Volkswagen"
        self.make = faker.vehicle.make() //=> "BMW"
        self.color = faker.vehicle.colors() //=> "Red"
        self.price = faker.number.randomDouble(min: 1000000, max: 1000000000)
    }
    
    static func make(number: Int) -> [Vehicle] {
        var vehicles: [Vehicle] = []
        for _ in 0..<number {
            vehicles.append(Vehicle())
        }
        return vehicles
    }
    
    func priceString() -> String {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .currency
        numberFormatter.minimumFractionDigits = 2
        numberFormatter.maximumFractionDigits = 4
        let result = numberFormatter.string(from: price as NSNumber)
        return result ?? "0.000"
    }
    
    func priceStringGlobal() -> String {
        let numberFormatter = numberFormatterGlobal
        let result = numberFormatter.string(from: price as NSNumber)
        return result ?? "0.000"
    }
}

var numberFormatterGlobal: NumberFormatter {
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .currency
    numberFormatter.minimumFractionDigits = 2
    numberFormatter.maximumFractionDigits = 4
    return numberFormatter
}
