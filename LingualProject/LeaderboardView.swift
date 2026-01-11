//
//  LeaderboardView.swift
//  LingualProject
//
//  Created by Christian Thomas on 12/7/25.
//

import SwiftUI

enum LeaderboardScope: String, CaseIterable, Identifiable {
    case daily = "Today"
    case weekly = "This Week"

    var id: String { rawValue }
}

struct LeaderboardView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = LeaderboardViewModel()
    @State private var scope: LeaderboardScope = .daily

    var body: some View {
        VStack {
            Picker("Scope", selection: $scope) {
                ForEach(LeaderboardScope.allCases) { s in
                    Text(s.rawValue).tag(s)
                }
            }
            .pickerStyle(.segmented)
            .padding()

            if viewModel.isLoading {
                ProgressView().padding()
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            List {
                ForEach(entriesForScope().indices, id: \.self) { index in
                    let entry = entriesForScope()[index]

                    HStack {
                        Text("\(index + 1)")
                            .font(.headline)
                            .frame(width: 32)

                        VStack(alignment: .leading) {
                            Text(entry.displayName)
                                .font(.headline)
                            Text(entry.email)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        Spacer()

                        VStack(alignment: .trailing) {
                            Text("\(xp(entry)) XP")
                                .font(.headline)

                            if authViewModel.user?.uid == entry.id {
                                Text("You")
                                    .font(.caption2)
                                    .padding(4)
                                    .background(Color.blue.opacity(0.15))
                                    .cornerRadius(6)
                            }
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .navigationTitle("Leaderboard")
        .onAppear {
            viewModel.fetchLeaderboards()
        }
    }

    private func entriesForScope() -> [UserProfile] {
        scope == .daily ? viewModel.dailyLeaders : viewModel.weeklyLeaders
    }

    private func xp(_ profile: UserProfile) -> Int {
        scope == .daily ? profile.dailyXP : profile.weeklyXP
    }
}
