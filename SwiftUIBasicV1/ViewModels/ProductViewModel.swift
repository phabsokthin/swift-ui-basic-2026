//
//  ProductViewModel.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import Foundation
import Observation

enum ProductState {
    case loading
    case loaded([Product])
    case failed(String)
}

@MainActor
@Observable
class ProductViewModel {
    private(set) var state = ProductState.loading
    private let service = ProductService()

    func load() async {
        do {
            state = .loaded(try await service.fetchProducts())
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
