//
//  DemoApp.swift
//  MacControlCenterUI • https://github.com/orchetect/MacControlCenterUI
//  © 2026 Steffan Andrews • Licensed under MIT License
//

import MacControlCenterUI
import SwiftUI

@main
struct DemoApp: App {
    @State private var model = MenuModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(model)
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
        .defaultPosition(.center)

        Settings {
            SettingsView()
        }

        MenuBarExtra {
            MenuView()
                .environment(model)
        } label: {
            Image(systemName: "message.fill")
            if model.isMenuBarExtraTitleShown {
                Text("Demo")
            }
        }
        .menuBarExtraAccess(isPresented: $model.isMenuPresented) // required for menu builder
        .menuBarExtraStyle(.window) // required for menu builder
        .windowResizability(.contentSize) // this modifier is not necessary; it may affect menu height animations. YMMV.
    }
}
