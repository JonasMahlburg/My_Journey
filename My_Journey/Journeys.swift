//
//  Journeys.swift
//  My_Journy
//
//  Created by Jonas Mahlburg on 01.12.25.
//

import Foundation
import SwiftData

enum VehicleType: String, Identifiable, CaseIterable, Codable {
    case car = "Auto"
    case train = "Zug"
    case plane = "Flugzeug"
    case ship = "Schiff"
    case bicycle = "Fahrrad"
    case walk = "Zu Fuß"
    
    var id: String { self.rawValue }
    
    // rawValue stays German because it is persisted by SwiftData; only the display text is localized.
    var displayName: String {
        switch self {
        case .car: String(localized: "Car")
        case .train: String(localized: "Train")
        case .plane: String(localized: "Plane")
        case .ship: String(localized: "Ship")
        case .bicycle: String(localized: "Bicycle")
        case .walk: String(localized: "On Foot")
        }
    }
    var iconName: String {
            switch self {
            case .car:
                return "car.fill"
            case .train:
                return "train.side.front.car"
            case .plane:
                return "airplane"
            case .ship:
                return "ferry.fill"
            case .bicycle:
                return "bicycle"
            case .walk:
                return "figure.walk"
            }
        }
}



@Model
class Journey {
    var destination: String
    var stops: [String]?
    var start: String
    var startDate: Date
    var vehicle: VehicleType
    var infos: [String]?
    @Relationship(deleteRule: .cascade, inverse: \PackItem.journey)
    var packlist: [PackItem]?

    init(destination: String, stops: [String]? = nil, startDate: Date, vehicle: VehicleType, infos: [String]? = nil, start: String, packlist: [PackItem]? = nil) {
        self.destination = destination
        self.stops = stops
        self.startDate = startDate
        self.vehicle = vehicle
        self.infos = infos
        self.start = start
        self.packlist = packlist
    }
}
