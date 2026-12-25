//
//  Weather.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

struct Weather: Codable {
    let current: Current

    struct Current: Codable {
        let temperature: Double

        enum CodingKeys: String, CodingKey {
            case temperature = "temperature_2m"
        }
    }
}
