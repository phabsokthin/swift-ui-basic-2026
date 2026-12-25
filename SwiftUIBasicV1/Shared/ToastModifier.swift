//
//  ToastModifier.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import SwiftUI

struct ToastModifier: ViewModifier {
    @Binding var message: String?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if let message {
                    Text(message)
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(.black.opacity(0.85), in: Capsule())
                        .padding(.bottom, 30)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut, value: message)
            .task(id: message) {
                guard message != nil else { return }
                do {
                    try await Task.sleep(for: .seconds(2))
                    message = nil // hide after 2 seconds
                } catch {
                    // a newer message cancelled this timer
                }
            }
    }
}

extension View {
    func toast(message: Binding<String?>) -> some View {
        modifier(ToastModifier(message: message))
    }
}
