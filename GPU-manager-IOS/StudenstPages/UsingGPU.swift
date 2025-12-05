//
//  UsingGPU.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 22.11.2025.
//

import SwiftUI

struct UsingGPU: View {
	@State private var elapsedTime: TimeInterval = 0
	@State private var timer: Timer?
	@State private var isRunning = false
	var hasGpu = true
		
	var body: some View {
		VStack {
			Text(isRunning ? "Вы используете GPU" : "Начните использовать GPU")
				.fontWeight(.medium)
				.font(.title3)
			Text(formatTime(elapsedTime))
				.font(.system(size: 48, weight: .bold))
				.monospacedDigit()
			
			HStack {
				if hasGpu {
					Button(isRunning ? "Стоп" : "Старт") {
						isRunning ? stopTimer() : startTimer()
					}
						.buttonStyle(.borderedProminent)
				} else {
					Text("Нет доступных гпу")
						.padding()
						.overlay(
							RoundedRectangle(cornerRadius: 12)
								.stroke(Color.gray.opacity(0.4), lineWidth: 1),
						)
						.background(
								RoundedRectangle(cornerRadius: 12)
									.fill(Color.gray.opacity(0.1))
							)
				}
			}
		}
	}
		
	private func startTimer() {
		isRunning = true
		timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { _ in
			elapsedTime += 0.01
		}
	}
		
	private func stopTimer() {
		isRunning = false
		timer?.invalidate()
		timer = nil
		elapsedTime = 0
	}
		
	private func formatTime(_ time: TimeInterval) -> String {
		let minutes = Int(time) / 60
		let seconds = Int(time) % 60
		let milliseconds = Int((time - Double(Int(time))) * 100)
		return String(format: "%02d:%02d.%02d", minutes, seconds, milliseconds)
	}
}

#Preview {
    UsingGPU()
}
