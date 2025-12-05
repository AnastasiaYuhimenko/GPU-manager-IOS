//
//  GPU_manager_IOSApp.swift
//  GPU-manager-IOS
//
//  Created by Anastasia on 22.11.2025.
//

import SwiftUI

@main
struct GPU_manager_IOSApp: App {
	@AppStorage("isLoggedIn") var isLoggedIn = false
	@StateObject var info = userInfo
	
    var body: some Scene {
        WindowGroup {
			if isLoggedIn {
				if info.role == "Студент" {
					homePageStudent()
						.environmentObject(info)
						.environment(\.isLoggedIn, $isLoggedIn)
				} else if info.role == "Админ" {
					homePageAdmin()
						.environmentObject(info)
						.environment(\.isLoggedIn, $isLoggedIn)
				} else {
					homePageTeacher()
						.environmentObject(info)
						.environment(\.isLoggedIn, $isLoggedIn)
				}
			} else {
				SignUp()
					.environmentObject(info)
					.environment(\.isLoggedIn, $isLoggedIn)
			}
        }
    }
}
