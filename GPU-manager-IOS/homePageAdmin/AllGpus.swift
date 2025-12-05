//
//  AllGpus.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 23.11.2025.
//

import SwiftUI

struct AllGpus: View {
	let allGpus: [(String, String, String, Bool)]
	
	let columns = [
		GridItem(.flexible(), alignment: .leading),
		GridItem(.flexible(), alignment: .leading),
		GridItem(.flexible(), alignment: .center)
	]
	
	var body: some View {
		VStack(alignment: .leading, spacing: 12) {
			LazyVGrid(columns: columns, spacing: 8) {
				Text("Vendor").bold()
				Text("Модель").bold()
				Text("Состояние").bold()
			}
			
			Divider()
			
			LazyVGrid(columns: columns, spacing: 8) {
				ForEach(allGpus, id: \.0) { gpu in
					Text(gpu.1)
					Text(gpu.2)
					Text(gpu.3 ? "Активно" : "Не активно")
						.foregroundColor(gpu.3 ? .green : .red)
				}
			}
		}
		.padding()
		Spacer()
	}
	
}

#Preview {
	AllGpus(allGpus: [
		("uuid", "vendor", "model", true),
		("uuid2", "vendor2", "model2", false)
	])
}
