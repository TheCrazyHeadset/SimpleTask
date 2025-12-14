//
//  OnboardingView.swift
//  SimpleTask
//
//  Created by Taylor on 12/15/25.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    
    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // App icon/symbol
                Image(systemName: "checklist")
                    .font(.system(size: 72))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .padding(.bottom, 20)
                
                // App name
                Text("SimpleTask")
                    .font(.system(size: 42, weight: .bold))
                    .padding(.bottom, 8)
                
                // Tagline
                Text("Stay organized, one day at a time")
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.bottom, 60)
                
                // Features
                VStack(spacing: 24) {
                    FeatureRow(
                        icon: "square.and.pencil",
                        iconColor: .blue,
                        title: "Quick Capture",
                        description: "Add tasks in seconds"
                    )
                    
                    FeatureRow(
                        icon: "calendar.badge.checkmark",
                        iconColor: .green,
                        title: "Weekly View",
                        description: "See your entire week at a glance"
                    )
                    
                    FeatureRow(
                        icon: "hand.draw",
                        iconColor: .orange,
                        title: "Drag & Drop",
                        description: "Move tasks between days easily"
                    )
                    
                    FeatureRow(
                        icon: "paintpalette",
                        iconColor: .purple,
                        title: "Color Code",
                        description: "Organize tasks your way"
                    )
                }
                .padding(.horizontal, 32)
                
                Spacer()
                Spacer()
                
                // Get started button
                Button(action: {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        hasSeenOnboarding = true
                    }
                }) {
                    HStack {
                        Text("Get Started")
                            .font(.headline)
                            .fontWeight(.semibold)
                        Image(systemName: "arrow.right")
                            .font(.headline)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        LinearGradient(
                            colors: [.blue, .blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(14)
                    .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 50)
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon circle
            ZStack {
                Circle()
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 52, height: 52)
                
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(iconColor)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    OnboardingView(hasSeenOnboarding: .constant(false))
}
