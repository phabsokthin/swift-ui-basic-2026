//
//  UIHeaderBar.swift
//  MyApp
//
//  Created by Testing on 25/12/26.
//

import SwiftUI

struct UIHeaderBar: View {
    let title: String
    var subtitle = ""
    var icon: String? = nil
    var action: () -> Void = {}

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.title2.bold())
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.subheadline)
                        .opacity(0.8)
                }
            }

            Spacer()

            if let icon {
                Button(action: action) {
                    Image(systemName: icon)
                        .font(.title2)
                }
            }
        }
        .foregroundStyle(.white)
        .padding()
        .background {
            Color.green.ignoresSafeArea(edges: .top)
        }
    }
}
