//
//  Login.swift
//  MyFirstApp
//
//  Created by Anastasia on 18.11.2025.
//

import SwiftUI

struct LoginWindow: View {
	@EnvironmentObject var info: UserInfo
	@AppStorage("isLoggedIn") var isLoggedIn = true
	
    @State private var login = ""
    @State private var password = ""
    @State private var resultMessage = ""
    
    var body: some View {
        Text("Вход")
            .font(.system(size: 20))
            .fontWeight(.bold)
        
        Group {
            TextField("Login", text: $login)
            SecureField("Password", text: $password)
        }
        .textFieldStyle(RoundedBorderTextFieldStyle())
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.primary.opacity(0.6), lineWidth: 1)
        )
        .padding(.horizontal)
        
        Button {
            Task {
                do {
                    let resp = try await LoginFunc(login: login, password: password)
                    
                    resultMessage = "Вы вошли как \(login)"
					isLoggedIn = true
					
                } catch {
                    resultMessage = "Ошибка: \(error.localizedDescription)"
                }
            }
        } label: {
            Text("Login")
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.blue)
                .cornerRadius(10)
        }
            if !resultMessage.isEmpty {
                Text(resultMessage)
                    .padding()
            }
    }
}

#Preview {
	@AppStorage("isLoggedIn") var isLoggedIn = false
	@StateObject var info = userInfo
	LoginWindow()
		.environmentObject(info)
		.environment(\.isLoggedIn, $isLoggedIn)
}
