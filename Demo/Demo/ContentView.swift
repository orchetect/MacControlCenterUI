//
//  ContentView.swift
//  MacControlCenterUI • https://github.com/orchetect/MacControlCenterUI
//  © 2026 Steffan Andrews • Licensed under MIT License
//

import MacControlCenterUI
import SwiftUI

struct ContentView: View {
    @Environment(MenuModel.self) var model

    @State private var delayedTask: Task<Void, any Error>?

    var body: some View {
        VStack(spacing: 40) {
            Image(systemName: "message.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.secondary)

            Text("Open this menu bar button in the system menu bar.")

            Form {
                Section("Debug Functions") {
                    VStack(alignment: .leading, spacing: 2) {
                        LabeledContent {
                            Button("Randomize Now") {
                                model.randomizeState()
                            }
                        } label: {
                            Text("Randomize Menu State")
                        }

                        Text("""
                            Randomizing menu state while the menu is closed allows testing the behavior \
                            of initial menu animations when the menu is next opened.
                            """
                        )
                        .textScale(.secondary)
                        .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        LabeledContent {
                            DelayedTaskButtonView("Randomize in 5 Seconds", after: .seconds(5)) {
                                model.randomizeState()
                            }
                        } label: {
                            Text("Randomize Menu State...")
                        }

                        Text("""
                            Randomizing menu state while the menu is open allows testing the behavior \
                            of menu animations when state changes while the menu is visible.
                            """
                        )
                        .textScale(.secondary)
                        .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        LabeledContent {
                            DelayedTaskButtonView("Close Menu in 5 Seconds", after: .seconds(5)) {
                                model.isMenuPresented = false
                            }
                        } label: {
                            Text("Close Menu...")
                        }

                        Text("""
                            This is a manual testing function primarily facilitating checking for persistent \
                            mouse hover states of various UI elements.
                            """
                        )
                        .textScale(.secondary)
                        .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        LabeledContent {
                            DelayedTaskButtonView("Show MenuBarExtra Title for 5 Seconds", after: .seconds(5)) {
                                model.isMenuBarExtraTitleShown = true
                            } onEnd: {
                                model.isMenuBarExtraTitleShown = false
                            }
                        } label: {
                            Text("Show Title...")
                        }

                        Text("""
                            This is a manual testing function primarily facilitating checking for persistent \
                            mouse hover states of various UI elements that may happen as a result of the menu \
                            window moving due to the menubar extra's size or position changing while the menu \
                            is open and while the user moves the mouse within it.
                            """
                        )
                        .textScale(.secondary)
                        .foregroundStyle(.secondary)
                    }
                }
            }
            .formStyle(.grouped)
            .multilineTextAlignment(.leading)
            .frame(maxWidth: 600)
        }
        .padding()
        .frame(minWidth: 500, minHeight: 620)
    }
}
