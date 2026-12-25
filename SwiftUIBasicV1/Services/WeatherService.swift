//
//  WeatherService.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import Foundation

struct WeatherService {
    func fetchWeather() async throws -> Weather {
        let url = URL(string: "https://api.open-meteo.com/v1/forecast?latitude=51.51&longitude=-0.13&current=temperature_2m")!
        let (data, response) = try await URLSession.shared.data(from: url)

        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(Weather.self, from: data)
    }
}
