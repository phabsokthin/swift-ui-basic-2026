//
//  ProductView.swift
//  SwiftUIBasicV1
//
//  Created by Testing on 25/12/26.
//

import SwiftUI


struct ProductView: View {
    @State private var viewModel = ProductViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var toastMessage: String?

    var body: some View {
        VStack(spacing: 0) {
            UIHeaderBar(title: "Products")
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .environment(\.colorScheme, .light) // list and text stay light
        }
        .background(Color.white)
        .toast(message: $toastMessage)   // moved here
        .task { await viewModel.load() }
        .environment(\.colorScheme, .light)   // dark spinner and text
        .toolbar(.hidden, for: .navigationBar)   // hides the circled button
       

    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
        case .loaded(let products):
            List(products) { product in
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: product.image)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 60)

                    VStack(alignment: .leading, spacing: 4) {
                        Button("edit"){
                            print("Id \(product.id)")
                            toastMessage = "Edit product \(product.id)"   // shows the toast
                        }
                        .buttonStyle(.borderless)
                        Text(product.title).lineLimit(2)
                        Text(product.price, format: .currency(code: "USD"))
                            .bold()
                    }
                  
                }
            }
            .refreshable { await viewModel.load() }
            
        case .failed(let message):
            VStack(spacing: 16) {
                Text(message)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
            }
        }
    }
}


#Preview {
    ProductView()
}
