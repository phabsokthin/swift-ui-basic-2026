//
//  WeatherViewModel.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import Foundation
import Observation

enum LoadState {
    case loading
    case loaded(Weather)
    case failed(String)
}

@MainActor
@Observable
class WeatherViewModel {
    private(set) var state = LoadState.loading
    private let service = WeatherService()

    func load() async {
        state = .loading
        do {
            state = .loaded(try await service.fetchWeather())
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
