//
//  ContentView.swift
//  VivekScrumdinger
//
//  Created by Vivek Baruah on 11/09/25.
//

import SwiftUI

struct MeetingView: View {
  var body: some View {
    VStack {
      ProgressView(value: 5, total: 15)
      HStack {
        VStack(alignment: .leading) {
          Text("Seconds elapsed").font(.caption)
            .padding(.bottom, 10)
          Label("300", systemImage: "hourglass.tophalf.fill")
        }
        Spacer()
        VStack(alignment: .trailing) {
          Text("Seconds remaining").font(.caption)
          Label("600", systemImage: "hourglass.bottomhalf.fill")
        }
      }
      .accessibilityElement(children: .ignore)
      .accessibilityLabel("Time remaining")
      .accessibilityValue("10 minutes")
      Circle().strokeBorder(lineWidth: 24)
      HStack {
        Text("Speaker 1 of 3")
        Spacer()
        Button(action: {}) {
          Image(systemName: "forward.fill")
        }
        .accessibilityLabel("Next speakerˆ")
      }.padding()
    }
  }
}

#Preview {
  MeetingView()
}
