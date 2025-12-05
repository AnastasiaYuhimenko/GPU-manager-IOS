//
//  homePage.swift
//  MyFirstApp
//
//  Created by Anastasia on 22.11.2025.
//

import SwiftUI

struct homePageStudent: View {
	@ObservedObject var info = userInfo
    let groups_str = [
        GridItem(.flexible())
    ]
    var body: some View {
		NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    headerView
                    gpuTitleView
                    groupsGridView
                }
            }
        }
    }
        
    private var headerView: some View {
            HStack {
                Image(systemName: "person.circle")
                    .resizable()
                    .frame(width: 35, height: 35)
                    .foregroundColor(.blue)
                    .padding()
                
                VStack(alignment: .leading) {
					Text("\(info.name) \(info.surname)")
					Text("\(info.role)")
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                NavigationLink(destination: Settings()) {
                    Image(systemName: "gear")
                        .resizable()
                        .frame(width: 35, height: 35)
                        .foregroundColor(.blue)
                        .padding()
                }
            }
        }
        
    private var gpuTitleView: some View {
        Text("GPU")
            .font(.largeTitle)
            .frame(maxWidth: .infinity, alignment: .leading)
            .fontWeight(.bold)
            .padding()
    }
        
    private var groupsGridView: some View {
            LazyVGrid(columns: groups_str) {
				ForEach(info.groups, id: \.0) { group in
                    groupCardView(group: group)
                }
            }
            .padding(.horizontal)
        }
    
        private func groupCardView(group: (String, String, Int, String, String)) -> some View {
            NavigationLink(destination: GroupInfo(UUID: group.0, GroupName: group.1, Course: group.2, Hours: 1.5)) {
                VStack(alignment: .leading, spacing: 16) {
                    groupTitleView(group: group)
                    groupStatsView(group: group)
                }
                .padding(16)
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                )
                .padding(.vertical, 4)
            }
            .buttonStyle(PlainButtonStyle())
        }
        
        private func groupTitleView(group: (String, String, Int, String, String)) -> some View {
            Text("\(group.1), \(group.2) курс")
                .foregroundColor(.black)
                .font(.title3)
                .fontWeight(.bold)
        }
        
        private func groupStatsView(group: (String, String, Int, String, String)) -> some View {
            HStack(spacing: 20) {
                statItem(icon: "cpu",
                        title: "Всего",
                        value: group.3,
                        iconColor: .black)
                
                statItem(icon: "record.circle.fill",
                        title: "Доступно",
                        value: group.3,
                        iconColor: .green)
            }
        }
        
        private func statItem(icon: String, title: String, value: String, iconColor: Color) -> some View {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: icon)
                        .resizable()
                        .frame(width: 25, height: 25)
                        .foregroundColor(iconColor)
                    
                    Text(title)
                        .foregroundColor(.black)
                        .fontWeight(.medium)
                        .font(.system(size: 20))
                }
                
                Text(value)
                    .foregroundColor(.black)
                    .font(.system(size: 35))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
}

#Preview {
	@AppStorage("isLoggedIn") var isLoggedIn = false
	@StateObject var info = userInfo
	homePageStudent()
		.environmentObject(info)
		.environment(\.isLoggedIn, $isLoggedIn)
}
