//
//  ScrumsView.swift
//  VivekScrumdinger
//
//  Created by Vivek Baruah on 12/09/25.
//

import SwiftUI

struct ScrumsView: View {
  let scrums: [DailyScrum]
  var body: some View {
    NavigationStack {
      List(scrums) { scrum in
        NavigationLink(destination: DetailView(scrum: scrum)) {
          CardView(scrum: scrum)
        }.listRowBackground(scrum.theme.mainColor)
      }
      .navigationTitle("Daily scrums")
      .toolbar {
        Button(action: {}) {
          Image(systemName: "plus")
        }
        .accessibilityLabel("New scrum")
      }
    }
  }
}

#Preview {
  ScrumsView(scrums: DailyScrum.sampleData)
}
