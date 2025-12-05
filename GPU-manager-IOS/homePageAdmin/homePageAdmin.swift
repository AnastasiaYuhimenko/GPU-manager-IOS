//
//  homePage.swift
//  MyFirstApp
//
//  Created by Anastasia on 21.11.2025.
//

import SwiftUI

struct homePageAdmin: View {
    let items = [
        ("Всего", "cpu", "12", Color.black, [
			("uuid", "vendor", "model", true),
			("uuid2", "vendor2", "model2", false)
		]),
        ("В работе", "bolt", "5", Color.blue, [
			("uuid2", "vendor2", "model2", false)
		]),
        ("Свободно", "record.circle.fill", "4", Color.green, [
			("uuid", "vendor", "model", true),
		]),
        ("Загрузка", "bolt.horizontal", "3%", Color.yellow, [
			("uuid", "vendor", "model", true),
			("uuid2", "vendor2", "model2", false)
		])
        ]
        
    let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]
    
    let groups = [
        ("123", "Имя1", 1, 1),
        ("456", "Имя2", 2, 2)
    ]
    
    let groups_str = [
        GridItem(.flexible())
    ]
    
    let users_str = [
        GridItem(.flexible())
    ]
    
    let users = [
        ("1", "Иван", "Петров", "Студент"),
        ("2", "Мария", "Иванова", "Профессор")
    ]
    
	let usingGpu = 3
	
	
    var body: some View {
		NavigationStack {
            ScrollView {
                VStack {
                    HStack {
                        NavigationLink(destination: Settings()) {
                            Image(systemName: "person.circle")
                                .resizable()
                                .frame(width: 30, height: 30)
                        }
                        
                        Spacer()
                        
                        Text("GPU Manager")
                            .font(.system(size: 20))
                            .fontWeight(.medium)
                        
                        Spacer()
                        
                        NavigationLink(destination: SignUp()) {
                            Image(systemName: "person.fill.badge.plus")
                                .resizable()
                                .frame(width: 25, height: 25)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    HStack {
                        Text("Панель")
                            .font(.system(size: 35))
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading)
                        
                    }
                    LazyVGrid(columns: columns, spacing: 12) {
						ForEach(items, id: \.0) { item in
							NavigationLink(destination: AllGpus(allGpus: item.4)) {
								VStack(spacing: 10) {
									
									HStack {
										Image(systemName: item.1)
											.foregroundColor(item.3)
										Text(item.0)
											.foregroundColor(item.3)
											.font(.headline)
										Spacer()
									}
									Text(item.2)
										.foregroundColor(item.3)
										.font(.largeTitle)
										.fontWeight(.bold)
										.frame(maxWidth: .infinity, alignment: .leading)
								}
								.padding()
								.background(Color(.systemGray6))
								.cornerRadius(16)
								.shadow(radius: 2)
							}
						}
                    }
                    .padding(.horizontal)
                    .padding(.vertical)
                    HStack {
                        Text("Группы")
                            .fontWeight(.bold)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading)
                        NavigationLink(destination: SignUp()) {
                            Image(systemName: "plus")
                        }
                        .padding(.trailing, 20)
                    }
                    LazyVGrid(columns: groups_str) {
                        ForEach(groups, id: \.0) { group in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("\(group.1), \(group.2) курс")
                                        .fontWeight(.medium)
                                    
                                    Text("\(group.3) GPU")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                
                                .padding()
                                Spacer()
								NavigationLink(destination: GroupInfoAdmin(UUID: group.0, GroupName: group.1, Course: group.2, Hours: 1.5)) {
                                    Image(systemName: "chevron.right")
                                }
                                .padding(20)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBackground))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                            )
                        }
                    }
                    .padding()
                    HStack {
                        Text("Пользователи")
                            .fontWeight(.bold)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading)
                        NavigationLink(destination: SignUp()) {
                            Image(systemName: "plus")
                        }
                        .padding(.trailing, 20)
                    }
                    
                    LazyVGrid(columns: users_str) {
                        ForEach(users, id: \.0) { user in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Image(systemName: "person.circle.fill")
                                        .resizable()
                                        .frame(width: 35, height: 35)
                                        .foregroundColor(Color.blue)
                                    Text("\(user.1) \(user.2)")
                                        .font(.headline)
                                    Spacer()
                                }
                                Text("\(user.3)")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBackground))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                            )
                            
                            
                        }
                    }
                    .padding()
                    NavigationLink(destination: SignUp()) {
                        Image(systemName: "clock")
                        Text("История")
                    }
                    Spacer()
                    
                }
                .ignoresSafeArea(.container, edges: .top)
                
            }
        }
        }
    }

#Preview {
    homePageAdmin()
}
