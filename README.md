# SwiftUIBasicV1

A SwiftUI practice app for learning networking and concurrency.

## Features

- Current temperature for London, from [Open-Meteo](https://open-meteo.com)
- Product list with images and prices, from [Fake Store API](https://fakestoreapi.com)
- Loading and error states with a Retry button
- Pull to refresh on the product list
- Toast message when tapping "edit" on a product

## What it practises

- `async`/`await` and `URLSession`
- `Codable` for decoding JSON
- `.task` for loading when a screen appears
- MVVM: View → ViewModel → Service → API

## Requirements

- Xcode 15 or later
- iOS 17 or later
- Internet connection (no API key needed)

## Getting started

1. Open the project in Xcode.
2. Choose an iPhone simulator.
3. Press **Cmd + R**.

## Project structure

```
SwiftUIBasicV1/
├── App/
│   └── SwiftUIBasicV1App.swift
├── Features/
│   ├── Weather/   (model, service, view model, view)
│   └── Product/   (model, service, view model, view)
└── Shared/
    ├── UIHeaderBar.swift
    └── ToastModifier.swift
```

## To do

- [ ] Back button on the product screen
- [ ] Product detail screen
- [ ] City search for weather
- [ ] Tests for JSON decoding
