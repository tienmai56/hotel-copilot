import SwiftUI

// MARK: - Shared Components

struct AIHeroCard: View {
    let label: String
    let text: String
    var sub: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Circle()
                    .fill(.white)
                    .frame(width: 6, height: 6)
                    .opacity(0.9)
                Text(label.uppercased())
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(0.8)
                    .foregroundColor(.white.opacity(0.7))
            }
            Text(text)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.white)
                .lineSpacing(4)
            if let sub {
                Text(sub)
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.75))
                    .lineSpacing(3)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DS.accent)
        .cornerRadius(16)
        .padding(.horizontal, 16)
    }
}

struct AIInsightCard: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 14))
            .foregroundColor(DS.deepGreen)
            .lineSpacing(4)
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(DS.accentLight)
            .cornerRadius(16)
            .padding(.horizontal, 16)
    }
}

struct TaskCardView: View {
    let task: TaskItem
    var isExpanded: Bool = false
    var onTap: (() -> Void)? = nil

    var body: some View {
        Button(action: { onTap?() }) {
            HStack(spacing: 14) {
                // Route number
                routeNumberView
                // Icon
                Text(task.emoji)
                    .font(.system(size: 20))
                    .frame(width: 44, height: 44)
                    .background(task.iconBg)
                    .cornerRadius(12)
                // Info
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 0) {
                        Text(task.roomName)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(DS.ink)
                            .strikethrough(task.isCompleted)
                        if task.isNew {
                            Text("NEW")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(DS.warn)
                                .cornerRadius(4)
                                .padding(.leading, 6)
                        }
                    }
                    Text(task.taskType)
                        .font(.system(size: 13))
                        .foregroundColor(task.isCompleted ? DS.accent : DS.inkMuted)
                }
                Spacer()
                if !task.estimatedTime.isEmpty {
                    Text(task.estimatedTime)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(DS.inkMuted)
                }
                if !task.isCompleted && !task.isBlocked {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(DS.inkMuted)
                        .rotationEffect(.degrees(isExpanded ? 90 : 0))
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .frame(minHeight: 64)
            .background(taskBackground)
            .clipShape(
                .rect(
                    topLeadingRadius: 16,
                    bottomLeadingRadius: isExpanded ? 0 : 16,
                    bottomTrailingRadius: isExpanded ? 0 : 16,
                    topTrailingRadius: 16
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: isExpanded ? 0 : 16)
                    .stroke(task.highlight ?? .clear, lineWidth: task.highlight != nil ? 2 : 0)
            )
            .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
            .opacity(task.isCompleted ? 0.45 : 1)
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 16)
        .padding(.vertical, 3)
    }

    private var taskBackground: Color {
        if task.isBlocked { return Color(hex: "FFE4D6") }
        if task.isSupplyStop { return Color(hex: "FFF8E1") }
        return DS.surface
    }

    private var routeNumberView: some View {
        Text(task.routeNumber)
            .font(.system(size: 11, weight: .bold))
            .frame(width: 22, height: 22)
            .foregroundColor(routeNumberFg)
            .background(routeNumberBg)
            .clipShape(Circle())
    }

    private var routeNumberBg: Color {
        if task.isBlocked { return DS.danger }
        if task.isCompleted { return DS.accentLight }
        if task.routeNumber == "★" { return DS.warn }
        if task.highlight != nil { return DS.blue }
        if task.routeNumber == "1" { return DS.accent }
        return DS.surfaceAlt
    }

    private var routeNumberFg: Color {
        if task.isBlocked { return .white }
        if task.isCompleted { return DS.accent }
        if task.routeNumber == "★" || task.highlight != nil { return .white }
        if task.routeNumber == "1" { return .white }
        return DS.inkMuted
    }
}

struct BigButton: View {
    let title: String
    var style: BigButtonStyle = .primary
    let action: () -> Void

    enum BigButtonStyle {
        case primary, secondary, outline, danger
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .frame(maxWidth: .infinity)
                .frame(minHeight: 56)
                .background(bgColor)
                .foregroundColor(fgColor)
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(style == .outline ? DS.surfaceAlt : .clear, lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
    }

    private var bgColor: Color {
        switch style {
        case .primary: return DS.accent
        case .secondary: return DS.surfaceAlt
        case .outline: return .clear
        case .danger: return DS.danger
        }
    }

    private var fgColor: Color {
        switch style {
        case .primary, .danger: return .white
        case .secondary: return DS.ink
        case .outline: return DS.inkSoft
        }
    }
}

struct SectionLabel: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 12, weight: .semibold))
            .tracking(0.5)
            .foregroundColor(DS.inkMuted)
            .padding(.horizontal, 18)
            .padding(.top, 20)
            .padding(.bottom, 6)
    }
}

struct FeedbackOption: View {
    let emoji: String
    let text: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Text(emoji).font(.system(size: 26))
                Text(text)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(DS.ink)
                Spacer()
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .frame(minHeight: 56)
            .background(isSelected ? DS.accentLight : DS.surface)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? DS.accent : .clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 16)
        .padding(.vertical, 2)
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    var valueColor: Color = DS.ink

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(DS.inkMuted)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(valueColor)
        }
        .padding(.vertical, 13)
    }
}

struct BottomBar<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) {
            Divider().background(DS.surfaceAlt)
            VStack(spacing: 8) {
                content
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 36)
            .background(DS.surface)
        }
    }
}
