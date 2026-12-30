//
//  DelayedTaskButtonView.swift
//  MacControlCenterUI • https://github.com/orchetect/MacControlCenterUI
//  © 2026 Steffan Andrews • Licensed under MIT License
//

import SwiftUI

struct DelayedTaskButtonView: View {
    let label: String
    let delay: Duration
    let action: () -> Void

    @State private var task: Task<Void, any Error>?

    init(
        _ label: String,
        after delay: Duration,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.delay = delay
        self.action = action
    }

    var body: some View {
        HStack {
            if task != nil {
                ProgressView()
                    .progressViewStyle(.circular)
                    .controlSize(.small)
            }

            Button(label) {
                start()
            }
            .disabled(task != nil)
        }
        .onDisappear { stop() }
    }

    private func start() {
        // cancel pending task, if any
        stop()

        // start new delayed task
        task = Task {
            try await Task.sleep(for: delay)
            action()
            stop()
        }
    }

    private func stop() {
        task?.cancel()
        task = nil
    }
}
