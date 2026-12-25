//
//  WeaterView.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import SwiftUI

struct WeatherView: View {
    @State private var viewModel = WeatherViewModel()

   
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                UIHeaderBar(title: "Weather")

                VStack(spacing: 16) {
                    switch viewModel.state {
                    case .loading:
                        ProgressView()
                    case .loaded(let weather):
                        Text("\(weather.current.temperature, specifier: "%.1f") °C")
                            .font(.largeTitle)
                    case .failed(let message):
                        Text(message)
                        Button("Retry") {
                            Task { await viewModel.load() }
                        }
                    }

                    NavigationLink {
                        ProductView()
                    } label: {
                        Text("View Product")
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.white)
                .environment(\.colorScheme, .light)
            }
        }
        .task { await viewModel.load() }
        .preferredColorScheme(.dark)
    }
       
}


#Preview {
    WeatherView()
}
