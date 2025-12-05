//
//  Settings.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 22.11.2025.
//

import SwiftUI

struct Settings: View {
	@EnvironmentObject var info: UserInfo
	@AppStorage("isLoggedIn") var isLoggedIn = true

	var body: some View {
		NavigationStack {
			Text("Настройки")
				.font(.system(size: 40))
				.bold()
				.frame(maxWidth: .infinity, alignment: .leading)
				.padding()
			Form {
				Section(header: Text("Информация")) {
					HStack {
						Image(systemName: "person.circle.fill")
							.resizable()
							.frame(width:50, height: 50)
							.foregroundColor(Color.blue)
						VStack(alignment: .leading) {
							Text("\(info.name) \(info.surname)")
								.bold()
							Text("\(info.role)")
						}
					}
					HStack {
						Image(systemName: "envelope")
						Text(info.email)
					}
					.foregroundColor(Color.gray)
					
				}
				Section(header: Text("Аккаунт")) {
					HStack {
						Image(systemName: "person.crop.circle.badge.ellipsis")
							.resizable()
							.frame(width: 30, height: 25, alignment: Alignment.leading)
						NavigationLink(destination: SignUp()) {
							Text("Редактировать профиль")
						}
					}
				}
				
				Section(header: Text("Уведомления")) {
					Toggle("Push-уведомления", isOn: $info.pushMessages)
				}
				
				Button {
					isLoggedIn = false
				} label: {
					HStack {
						Image(systemName: "rectangle.portrait.and.arrow.forward")
						Text("Выйти из аккаунта")
					}
					.foregroundColor(.red)
				}
			}
		}
	}
}

#Preview {
	@AppStorage("isLoggedIn") var isLoggedIn = true
	@StateObject var info = userInfo
    Settings()
		.environmentObject(info)
		.environment(\.isLoggedIn, $isLoggedIn)
}
