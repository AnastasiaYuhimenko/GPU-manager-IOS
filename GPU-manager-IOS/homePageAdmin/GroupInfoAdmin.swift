//
//  GroupInfo.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 23.11.2025.
//

import SwiftUI

struct GroupInfoAdmin: View {
	let groups_str = [
		GridItem(.flexible())
	]
	
	let schedule_str = [
		GridItem(.flexible())
	]
	let UUID: String
	let GroupName: String
	let Course: Int
	let Hours: Float
	
	let usingGpu = 3
	let schedule = [
		("Понедельник", "13:00-14:00"),
		("Среда", "10:00-15:00"),
		("Пятница", "12:00-14:00")
	]
	
	@ObservedObject var info = userInfo
	var body: some View {
		NavigationStack {
			ScrollView {
				HStack {
					Image(systemName: "person.circle")
						.resizable()
						.frame(width: 35, height: 35)
						.foregroundColor(Color.blue)
						.padding()
					VStack {
						Text("\(info.name) \(info.surname)")
							.frame(maxWidth: .infinity, alignment: .leading)
						Text("\(info.role)")
							.frame(maxWidth: .infinity, alignment: .leading)
							.foregroundColor(Color.gray)
					}
					
					NavigationLink(destination: Settings()) {
						Image(systemName: "gear")
							.resizable()
							.frame(width: 35, height: 35)
							.foregroundColor(Color.blue)
							.padding()
					}
				}
				Text("\(GroupName), \(Course) курс")
					.font(.largeTitle)
					.frame(maxWidth: .infinity, alignment: .leading)
					.fontWeight(.bold)
					.padding()
				
				Text("Расписание")
					.frame(maxWidth: .infinity, alignment: .leading)
					.fontWeight(.bold)
					.font(.title2)
					.foregroundColor(Color.gray)
					.padding()
				LazyVGrid(columns: schedule_str) {
					ForEach (schedule, id: \.0) { day in
						Text("\(day.0): \(day.1)")
							.font(.system(size: 20))
							.padding(10)
							.fontWeight(.medium)
					}
				}
				.padding(10)
				.cornerRadius(10)
				.overlay(
					RoundedRectangle(cornerRadius: 12)
						.stroke(Color.gray.opacity(0.4), lineWidth: 1)
				)
				
				
				
				VStack(alignment: .leading) {
					HStack(spacing: 10) {
						Image(systemName: "record.circle.fill")
							.resizable()
							.frame(width: 30, height: 30)
							.foregroundColor(Color.green)
							
						Text("Используется GPU")
							.font(.system(size: 20))
					}
					Text("\(usingGpu)")
						.frame(maxWidth: .infinity, alignment: .leading)
						.font(.system(size: 40))
						.bold()
						.padding(.vertical)
				}
				.padding()
				.background(Color(.systemGray6))
				.cornerRadius(16)
				.shadow(radius: 2)
				
				Spacer()
			}
		}
	}
}

#Preview {
	GroupInfoAdmin(UUID: "123", GroupName: "ML", Course: 1, Hours: 1.5)
}
