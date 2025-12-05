//
//  Lets.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 22.11.2025.
//

import SwiftUI
import Combine

class UserInfo: ObservableObject {
	@Published var name: String = "Иван"
	@Published var surname: String = "Петров"
	@Published var role: String = "Админ"
	@Published var email: String = "email@gmail.com"
	@Published var pushMessages: Bool = true

	@Published var groups = [
		("UUID", "Название", 1, "8", "3"),
		("UUID2", "ML", 1, "10", "10"),
		("UUID3", "Backend", 1, "3", "2")
	]
}


@MainActor
let userInfo = UserInfo()


struct IsLoggedInKey: EnvironmentKey {
	static let defaultValue: Binding<Bool>? = nil
}

extension EnvironmentValues {
	var isLoggedIn: Binding<Bool>? {
		get { self[IsLoggedInKey.self] }
		set { self[IsLoggedInKey.self] = newValue }
	}
}
