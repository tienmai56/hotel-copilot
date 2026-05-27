import SwiftUI

struct ContentView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        TabView(selection: $state.selectedTab) {
            // Home tab
            ZStack {
                DS.bg.ignoresSafeArea()

                switch state.currentScreen {
                case .startShift: StartShiftView()
                case .route: RouteView()
                case .taskDetail: RouteView()
                case .newRequest: NewRequestView()
                case .routeUpdated: RouteUpdatedView()
                case .endShift: EndShiftView()
                case .tomorrow: TomorrowView()
                }
            }
            .tag(0)
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            // Chat tab
            ZStack {
                DS.bg.ignoresSafeArea()
                ChatView()
            }
            .tag(1)
            .tabItem {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                Text("Chat")
            }
        }
        .tint(DS.accent)
    }
}

// MARK: - Screen 1: Start Shift

struct StartShiftView: View {
    @EnvironmentObject var state: AppState
    @State private var cartExpanded = false
    @State private var checkedItems: Set<String> = []

    private let cartItems = [
        "Standard linen sets ×5",
        "Toiletry kits ×5",
        "Extra towel sets ×2",
        "VIP amenity kit ×1",
        "Cleaning supplies"
    ]

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Good morning, Jackie")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(DS.ink)
                        Text("Monday, May 26 · 6:00 AM – 2:30 PM")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(DS.accent)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 16)

                    // Summary card
                    VStack(alignment: .leading, spacing: 0) {
                        // Row 1: Assignment
                        HStack(spacing: 0) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("TODAY'S ASSIGNMENT")
                                    .font(.system(size: 11, weight: .semibold))
                                    .tracking(0.6)
                                    .foregroundColor(DS.inkMuted)
                                Text("Floor 8 · 5 rooms")
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundColor(DS.ink)
                            }
                            Spacer()
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("EST. TIME")
                                    .font(.system(size: 11, weight: .semibold))
                                    .tracking(0.6)
                                    .foregroundColor(DS.inkMuted)
                                Text("~3 hours")
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundColor(DS.ink)
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 14)

                        Divider().background(DS.surfaceAlt)

                        // Row 2: Workload
                        HStack(spacing: 10) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 16))
                                .foregroundColor(DS.accent)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Balanced workload")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(DS.ink)
                                Text("3 stayovers · 1 checkout · 1 lobby touch-up")
                                    .font(.system(size: 13))
                                    .foregroundColor(DS.inkSoft)
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)

                        Divider().background(DS.surfaceAlt)

                        // Row 3: Heads up
                        HStack(spacing: 10) {
                            Text("⚠️")
                                .font(.system(size: 16))
                            VStack(alignment: .leading, spacing: 2) {
                                Text("VIP in Room 821")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(DS.ink)
                                Text("Must be ready by noon · VIP complaint last week")
                                    .font(.system(size: 13))
                                    .foregroundColor(DS.warn)
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .padding(.bottom, 4)
                    }
                    .background(DS.surface)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
                    .padding(.horizontal, 16)

                    // Cart prep — highlighted, prominent
                    VStack(alignment: .leading, spacing: 0) {
                        Button {
                            withAnimation(.easeInOut(duration: 0.25)) { cartExpanded.toggle() }
                        } label: {
                            HStack(spacing: 12) {
                                Text("🛒").font(.system(size: 22))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Prepare Your Cart")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(DS.ink)
                                    Text("\(checkedItems.count)/\(cartItems.count) items checked")
                                        .font(.system(size: 13))
                                        .foregroundColor(checkedItems.count == cartItems.count ? DS.accent : DS.inkMuted)
                                }
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(DS.inkMuted)
                                    .rotationEffect(.degrees(cartExpanded ? 180 : 0))
                            }
                            .padding(16)
                        }
                        .buttonStyle(.plain)

                        if cartExpanded {
                            Divider().background(DS.surfaceAlt).padding(.horizontal, 16)
                            VStack(alignment: .leading, spacing: 0) {
                                ForEach(cartItems, id: \.self) { item in
                                    Button {
                                        if checkedItems.contains(item) {
                                            checkedItems.remove(item)
                                        } else {
                                            checkedItems.insert(item)
                                        }
                                    } label: {
                                        HStack(spacing: 12) {
                                            Image(systemName: checkedItems.contains(item) ? "checkmark.square.fill" : "square")
                                                .font(.system(size: 22))
                                                .foregroundColor(checkedItems.contains(item) ? DS.accent : DS.inkMuted)
                                            Text(item)
                                                .font(.system(size: 15))
                                                .foregroundColor(checkedItems.contains(item) ? DS.ink : DS.inkSoft)
                                                .strikethrough(checkedItems.contains(item))
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 16)
                                        .contentShape(Rectangle())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .transition(.opacity)
                        }
                    }
                    .background(DS.surface)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(DS.warn.opacity(0.5), lineWidth: 1.5)
                    )
                    .padding(.horizontal, 16)
                    .padding(.top, 16) // increased

                    Spacer().frame(height: 120)
                }
            }

            BottomBar {
                BigButton(title: "Start Route →") {
                    state.navigate(to: .route)
                }
            }
        }
    }
}

// MARK: - Screen 2: Route

struct RouteView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Header — no background, just text on the page bg
                    HStack(alignment: .bottom) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(state.task812Blocked ? "Route Updated" : "Your Route")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(DS.ink)
                            Text(state.task812Blocked ? "Room 812 skipped — route reshuffled" : "5 tasks · Floor 8")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(DS.inkSoft)
                        }
                        Spacer()
                        Button {
                            state.showCartSheet = true
                        } label: {
                            HStack(spacing: 5) {
                                Image(systemName: "cart.fill")
                                    .font(.system(size: 13))
                                Text("Cart")
                                    .font(.system(size: 13, weight: .semibold))
                            }
                            .foregroundColor(DS.accent)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(DS.accentLight)
                            .cornerRadius(20)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 16)

                    // New request banner
                    if state.showNotification {
                        Button {
                            state.navigate(to: .newRequest)
                        } label: {
                            HStack(spacing: 12) {
                                Text("📋")
                                    .font(.system(size: 22))
                                VStack(alignment: .leading, spacing: 3) {
                                    Text("New Request from Front Desk")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(.white)
                                    Text("Guest in 816 needs hypoallergenic pillows ASAP...")
                                        .font(.system(size: 13))
                                        .foregroundColor(.white.opacity(0.75))
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.white.opacity(0.5))
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(DS.ink)
                            .cornerRadius(16)
                            .padding(.horizontal, 16)
                            .padding(.top, 10)
                        }
                        .buttonStyle(.plain)
                        .transition(.opacity)
                    }

                    // Blocked AI insight
                    if state.task812Blocked {
                        AIHeroCard(
                            label: "Route adjusted",
                            text: "812 is blocked (\(state.blockedReason ?? "issue reported")). Skipping to 814. We'll add 812 back at the end once resolved.",
                            sub: "821 VIP is still on track for noon."
                        )
                        .padding(.top, 10)
                    }

                    VStack(spacing: 0) {
                        ForEach(displayedTasks) { task in
                            VStack(spacing: 0) {
                                TaskCardView(task: task, isExpanded: state.selectedTaskId == task.id) {
                                    if !task.isBlocked && !task.isCompleted {
                                        withAnimation(.easeInOut(duration: 0.25)) {
                                            state.selectedTaskId = state.selectedTaskId == task.id ? nil : task.id
                                        }
                                    }
                                }

                                // Inline expanded detail
                                if state.selectedTaskId == task.id, let detail = taskDetails[task.id] {
                                    VStack(alignment: .leading, spacing: 0) {
                                        // AI insight
                                        Text(detail.insight)
                                            .font(.system(size: 14))
                                            .foregroundColor(DS.deepGreen)
                                            .lineSpacing(5)
                                            .padding(14)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(DS.accentLight)
                                            .cornerRadius(10)

                                        // Detail rows
                                        VStack(spacing: 0) {
                                            DetailRow(label: "Supplies", value: detail.supplies)
                                            Divider().background(DS.surfaceAlt)
                                            DetailRow(label: "Est. time", value: detail.estTime)
                                            Divider().background(DS.surfaceAlt)
                                            DetailRow(label: "Last shift", value: detail.lastShift, valueColor: detail.lastShift.contains("✓") ? DS.accent : DS.ink)
                                        }
                                        .padding(.top, 14)

                                        // Action buttons
                                        HStack(spacing: 8) {
                                            Button {
                                                state.selectedTaskId = task.id
                                                state.showBlockedSheet = true
                                            } label: {
                                                Text("Blocked")
                                                    .font(.system(size: 14, weight: .semibold))
                                                    .foregroundColor(DS.inkSoft)
                                                    .frame(maxWidth: .infinity)
                                                    .frame(height: 44)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 10)
                                                            .stroke(DS.surfaceAlt, lineWidth: 2)
                                                    )
                                            }
                                            Button {
                                                withAnimation(.easeInOut(duration: 0.25)) {
                                                    state.completedTaskIds.insert(task.id)
                                                    state.selectedTaskId = nil
                                                    // Show new request after first completed task
                                                    if state.completedTaskIds.count == 1 {
                                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                                            withAnimation(.spring(response: 0.4)) {
                                                                state.showNotification = true
                                                            }
                                                        }
                                                    }
                                                }
                                            } label: {
                                                Text("Done ✓")
                                                    .font(.system(size: 14, weight: .semibold))
                                                    .foregroundColor(.white)
                                                    .frame(maxWidth: .infinity)
                                                    .frame(height: 44)
                                                    .background(DS.accent)
                                                    .cornerRadius(10)
                                            }
                                        }
                                        .buttonStyle(.plain)
                                        .padding(.top, 16)
                                    }
                                    .padding(18)
                                    .background(DS.surface)
                                    .cornerRadius(0)
                                    .clipShape(
                                        .rect(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
                                    )
                                    .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                                    .padding(.horizontal, 16)
                                    .padding(.top, -3)
                                    .transition(.opacity)
                                }
                            }
                        }
                    }
                    .padding(.top, 6)

                    // Complete Shift button inline
                    if allTasksDone {
                        BigButton(title: "Complete Shift ✓") {
                            state.navigate(to: .endShift)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 20)
                    }

                    Spacer().frame(height: 40)
                }
            }
        }
        .sheet(isPresented: $state.showBlockedSheet) {
            BlockedSheet()
        }
        .sheet(isPresented: $state.showCartSheet) {
            CartSheet()
        }
    }

    private var allTasksDone: Bool {
        let taskIds = displayedTasks.filter { !$0.isBlocked }.map(\.id)
        return !taskIds.isEmpty && taskIds.allSatisfy { state.completedTaskIds.contains($0) }
    }

    private var displayedTasks: [TaskItem] {
        var tasks = state.task812Blocked
            ? blockedRouteTasks(reason: state.blockedReason ?? "Issue reported")
            : originalTasks
        // Mark completed tasks
        for i in tasks.indices {
            if state.completedTaskIds.contains(tasks[i].id) {
                tasks[i].isCompleted = true
                tasks[i].routeNumber = "✓"
                tasks[i].taskType = "Done ✓"
                tasks[i].estimatedTime = ""
                tasks[i].isBlocked = false
            }
        }
        return tasks
    }
}

// MARK: - Screen 3: Task Detail

struct TaskDetailView: View {
    @EnvironmentObject var state: AppState

    private var task: TaskItem? {
        let allTasks = originalTasks + updatedTasks + blockedRouteTasks(reason: state.blockedReason ?? "")
        return allTasks.first { $0.id == state.selectedTaskId }
    }

    private var detail: TaskDetail? {
        guard let id = state.selectedTaskId else { return nil }
        return taskDetails[id]
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 8) {
                        Button {
                            state.navigate(to: .route)
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                Text("Back")
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(DS.accent)
                            .frame(minHeight: 44, alignment: .leading)
                        }

                        HStack {
                            Text(task?.roomName ?? "Task")
                                .font(.system(size: 24, weight: .bold))
                            Spacer()
                            if let d = detail {
                                Text(d.badge)
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(d.badgeColor)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(d.badgeBg)
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    .padding(.bottom, 20)
                    .padding(.bottom, 4)

                    if let d = detail {
                        AIInsightCard(text: d.insight)
                            .padding(.top, 10)

                        VStack(spacing: 0) {
                            DetailRow(label: "Supplies", value: d.supplies)
                            Divider().background(DS.surfaceAlt)
                            DetailRow(label: "Est. time", value: d.estTime)
                            Divider().background(DS.surfaceAlt)
                            DetailRow(label: "Last shift", value: d.lastShift, valueColor: d.lastShift.contains("✓") ? DS.accent : DS.ink)
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .background(DS.surface)
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                    }

                    Spacer().frame(height: 120)
                }
            }

            BottomBar {
                HStack(spacing: 8) {
                    BigButton(title: "Blocked", style: .outline) {
                        state.showBlockedSheet = true
                    }
                    BigButton(title: "Done ✓") {
                        if let id = state.selectedTaskId {
                            state.completedTaskIds.insert(id)
                        }
                        state.navigate(to: .route)
                    }
                }
            }
        }
        .sheet(isPresented: $state.showBlockedSheet) {
            BlockedSheet()
        }
    }
}

struct BlockedSheet: View {
    @EnvironmentObject var state: AppState
    @State private var selected: String? = nil

    let reasons = [
        ("🧺", "Missing supplies"),
        ("🔧", "Maintenance issue"),
        ("🚪", "Guest in room"),
        ("⚠️", "Safety issue"),
        ("👤", "Need manager"),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RoundedRectangle(cornerRadius: 2)
                .fill(DS.surfaceAlt)
                .frame(width: 36, height: 4)
                .frame(maxWidth: .infinity)
                .padding(.top, 12)

            Text("Why is it blocked?")
                .font(.system(size: 20, weight: .bold))
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 12)

            ForEach(reasons, id: \.1) { emoji, text in
                FeedbackOption(
                    emoji: emoji,
                    text: text,
                    isSelected: selected == text
                ) { selected = text }
            }

            BigButton(title: "Submit & Update Route", style: .danger) {
                state.blockedReason = selected ?? "Issue reported"
                state.task812Blocked = true
                state.showBlockedSheet = false
                state.navigate(to: .route)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 36)
        }
        .background(DS.surface)
        .presentationDetents([.medium, .large])
    }
}

struct CartSheet: View {
    @EnvironmentObject var state: AppState
    @State private var checkedItems: Set<String> = []

    private let cartItems = [
        "Standard linen sets ×5",
        "Toiletry kits ×5",
        "Extra towel sets ×2",
        "VIP amenity kit ×1",
        "Cleaning supplies"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RoundedRectangle(cornerRadius: 2)
                .fill(DS.surfaceAlt)
                .frame(width: 36, height: 4)
                .frame(maxWidth: .infinity)
                .padding(.top, 12)

            Text("Your Cart")
                .font(.system(size: 20, weight: .bold))
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 4)

            Text("\(checkedItems.count)/\(cartItems.count) items checked")
                .font(.system(size: 13))
                .foregroundColor(checkedItems.count == cartItems.count ? DS.accent : DS.inkMuted)
                .padding(.horizontal, 16)
                .padding(.bottom, 12)

            VStack(alignment: .leading, spacing: 0) {
                ForEach(cartItems, id: \.self) { item in
                    Button {
                        if checkedItems.contains(item) {
                            checkedItems.remove(item)
                        } else {
                            checkedItems.insert(item)
                        }
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: checkedItems.contains(item) ? "checkmark.square.fill" : "square")
                                .font(.system(size: 22))
                                .foregroundColor(checkedItems.contains(item) ? DS.accent : DS.inkMuted)
                            Text(item)
                                .font(.system(size: 15))
                                .foregroundColor(checkedItems.contains(item) ? DS.ink : DS.inkSoft)
                                .strikethrough(checkedItems.contains(item))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 16)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }

            Spacer()
        }
        .background(DS.surface)
        .presentationDetents([.medium])
    }
}

// MARK: - Screen 4: New Request

struct NewRequestView: View {
    @EnvironmentObject var state: AppState
    @State private var detailsExpanded = false

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Header — minimal, no extra background padding
                    VStack(alignment: .leading, spacing: 8) {
                        Button {
                            state.navigate(to: .route)
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                Text("Back")
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(DS.accent)
                            .frame(minHeight: 44, alignment: .leading)
                        }
                        Text("New Request")
                            .font(.system(size: 24, weight: .bold))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    .padding(.bottom, 16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, 4)

                    // --- Section 1: New Request ---
                    // Message card
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Front Desk · Sarah")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(DS.blue)
                        Text("Guest in 816 needs hypoallergenic pillows ASAP. Also, room 821 is now an early arrival — needs to be ready before noon.")
                            .font(.system(size: 15))
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)
                        Text("8:40 AM")
                            .font(.system(size: 12))
                            .foregroundColor(DS.inkMuted)
                            .padding(.top, 2)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        DS.surface
                            .overlay(
                                HStack(spacing: 0) {
                                    Rectangle().fill(DS.blue).frame(width: 5)
                                    Spacer()
                                }
                            )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)

                    // AI recommendation
                    AIHeroCard(
                        label: "Recommended",
                        text: "Finish 814 → grab pillows from Closet B → deliver to 816 → continue to 821.",
                        sub: "This keeps 821 on track for noon and avoids a second supply trip. Adds ~9 min to your route."
                    )
                    .padding(.top, 12)

                    // Impact details toggle
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) { detailsExpanded.toggle() }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: detailsExpanded ? "chevron.down" : "chevron.right")
                                .font(.system(size: 12))
                            Text("See impact details")
                                .font(.system(size: 13, weight: .medium))
                        }
                        .foregroundColor(DS.inkMuted)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    }
                    .buttonStyle(.plain)

                    if detailsExpanded {
                        VStack(spacing: 0) {
                            DetailRow(label: "Supply needed", value: "Hypoallergenic pillows")
                            Divider().background(DS.surfaceAlt)
                            DetailRow(label: "On your cart?", value: "No — Closet B", valueColor: DS.danger)
                            Divider().background(DS.surfaceAlt)
                            DetailRow(label: "Time added", value: "+9 min", valueColor: DS.danger)
                            Divider().background(DS.surfaceAlt)
                            DetailRow(label: "821 risk", value: "Still on track ✓", valueColor: DS.accent)
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .background(DS.surface)
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                        .padding(.horizontal, 16)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    // --- Section divider ---
                    Rectangle()
                        .fill(DS.surfaceAlt)
                        .frame(height: 8)
                        .padding(.top, 16)

                    // --- Section 2: Reply to Front Desk ---
                    Text("Reply to Front Desk")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(DS.ink)
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 12)

                    VStack(alignment: .leading, spacing: 0) {
                        Text("\"Pillow request received. ETA ~20 min after I finish 814. Room 821 still on track before noon.\"")
                            .font(.system(size: 15))
                            .lineSpacing(4)
                            .foregroundColor(DS.ink)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(DS.surfaceAlt)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .strokeBorder(DS.inkMuted, style: StrokeStyle(lineWidth: 1, dash: [6]))
                    )
                    .padding(.horizontal, 16)

                    HStack(spacing: 8) {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 12))
                            .foregroundColor(DS.accent)
                        Text("Reply will be sent to Sarah when you accept")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(DS.deepGreen)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(DS.accentLight)
                    .cornerRadius(10)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)

                    Spacer().frame(height: 180)
                }
            }

            BottomBar {
                BigButton(title: "Accept & Update Route") {
                    state.navigate(to: .routeUpdated)
                }
                BigButton(title: "Ask Manager", style: .outline) {
                    state.showManagerChat = true
                }
            }
        }
        .sheet(isPresented: $state.showManagerChat) {
            ManagerChatSheet()
        }
    }
}

// MARK: - Manager Chat Sheet

struct ManagerChatSheet: View {
    @EnvironmentObject var state: AppState
    @State private var messageText = ""
    @State private var sentMessage: String? = nil
    @State private var showConfirmation = false

    private let quickMessages = [
        "I can't make this on time",
        "Can you help me with the new request?",
        "I need extra supplies for VIP room",
        "Room is occupied, what should I do?"
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Handle
            RoundedRectangle(cornerRadius: 2)
                .fill(DS.surfaceAlt)
                .frame(width: 36, height: 4)
                .frame(maxWidth: .infinity)
                .padding(.top, 12)

            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Ask Manager")
                        .font(.system(size: 20, weight: .bold))
                    Text("Maria · Floor 8 Supervisor")
                        .font(.system(size: 13))
                        .foregroundColor(DS.inkSoft)
                }
                Spacer()
                Circle()
                    .fill(DS.accent)
                    .frame(width: 10, height: 10)
                Text("Online")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(DS.accent)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 16)

            Divider().background(DS.surfaceAlt)

            if showConfirmation {
                // Sent confirmation
                VStack(spacing: 16) {
                    Spacer()

                    VStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 44))
                            .foregroundColor(DS.accent)
                        Text("Message sent to Maria")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(DS.ink)
                        if let msg = sentMessage {
                            Text("\"\(msg)\"")
                                .font(.system(size: 14))
                                .foregroundColor(DS.inkSoft)
                                .italic()
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                        }
                        Text("You'll get a notification when she replies")
                            .font(.system(size: 13))
                            .foregroundColor(DS.inkMuted)
                    }

                    Spacer()

                    BigButton(title: "Done", style: .secondary) {
                        state.showManagerChat = false
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 36)
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("QUICK MESSAGE")
                            .font(.system(size: 11, weight: .semibold))
                            .tracking(0.6)
                            .foregroundColor(DS.inkMuted)
                            .padding(.top, 16)
                            .padding(.horizontal, 16)

                        ForEach(quickMessages, id: \.self) { msg in
                            Button {
                                messageText = msg
                            } label: {
                                HStack(spacing: 12) {
                                    Text(msg)
                                        .font(.system(size: 15, weight: .medium))
                                        .foregroundColor(messageText == msg ? DS.accent : DS.ink)
                                        .multilineTextAlignment(.leading)
                                    Spacer()
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(messageText == msg ? DS.accentLight : DS.surface)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(messageText == msg ? DS.accent : .clear, lineWidth: 1.5)
                                )
                                .shadow(color: .black.opacity(0.03), radius: 2, y: 1)
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, 16)
                        }
                    }
                }

                // Custom message input
                VStack(spacing: 0) {
                    Divider().background(DS.surfaceAlt)
                    HStack(spacing: 10) {
                        TextField("Type a message...", text: $messageText)
                            .font(.system(size: 15))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(DS.surfaceAlt.opacity(0.6))
                            .cornerRadius(20)

                        Button {
                            if !messageText.trimmingCharacters(in: .whitespaces).isEmpty {
                                sentMessage = messageText
                                state.managerMessageSent = true
                                state.managerMessages.append(ChatMessage(messageText, isFromUser: true))
                                // Simulate manager reply
                                let replyDelay = DispatchTime.now() + 2
                                DispatchQueue.main.asyncAfter(deadline: replyDelay) {
                                    state.managerMessages.append(ChatMessage("Got it, I'll look into it and get back to you shortly.", isFromUser: false))
                                }
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    showConfirmation = true
                                }
                            }
                        } label: {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 32))
                                .foregroundColor(messageText.trimmingCharacters(in: .whitespaces).isEmpty ? DS.inkMuted : DS.accent)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 36)
                }
                .background(DS.surface)
            }
        }
        .background(DS.bg)
        .presentationDetents([.large])
    }
}

// MARK: - Chat Tab

struct ChatView: View {
    @EnvironmentObject var state: AppState
    @State private var messageText = ""

    private let quickMessages = [
        "I can't make this on time",
        "Can you help me with the new request?",
        "I need extra supplies for VIP room",
        "Room is occupied, what should I do?"
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Chat")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(DS.ink)
                    HStack(spacing: 6) {
                        Text("Maria · Floor 8 Supervisor")
                            .font(.system(size: 13))
                            .foregroundColor(DS.inkSoft)
                        Circle()
                            .fill(DS.accent)
                            .frame(width: 8, height: 8)
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 12)

            Divider().background(DS.surfaceAlt)

            if state.managerMessages.isEmpty {
                // Empty state with quick messages
                ScrollView {
                    VStack(spacing: 20) {
                        Spacer().frame(height: 40)

                        Image(systemName: "bubble.left.and.bubble.right")
                            .font(.system(size: 40))
                            .foregroundColor(DS.inkMuted.opacity(0.5))

                        Text("No messages yet")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(DS.inkSoft)

                        Text("Send a quick message to your manager")
                            .font(.system(size: 14))
                            .foregroundColor(DS.inkMuted)

                        VStack(spacing: 8) {
                            ForEach(quickMessages, id: \.self) { msg in
                                Button {
                                    messageText = msg
                                } label: {
                                    HStack {
                                        Text(msg)
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(messageText == msg ? DS.accent : DS.ink)
                                            .multilineTextAlignment(.leading)
                                        Spacer()
                                    }
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 12)
                                    .background(messageText == msg ? DS.accentLight : DS.surface)
                                    .cornerRadius(10)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(messageText == msg ? DS.accent : .clear, lineWidth: 1.5)
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                    }
                }
            } else {
                // Messages list
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 12) {
                            Spacer().frame(height: 12)
                            ForEach(state.managerMessages) { msg in
                                HStack {
                                    if msg.isFromUser { Spacer(minLength: 60) }
                                    Text(msg.text)
                                        .font(.system(size: 15))
                                        .foregroundColor(msg.isFromUser ? .white : DS.ink)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 10)
                                        .background(msg.isFromUser ? DS.accent : DS.surface)
                                        .cornerRadius(16)
                                        .shadow(color: .black.opacity(0.03), radius: 2, y: 1)
                                    if !msg.isFromUser { Spacer(minLength: 60) }
                                }
                                .padding(.horizontal, 16)
                                .id(msg.id)
                            }
                            Spacer().frame(height: 8)
                        }
                    }
                    .onChange(of: state.managerMessages.count) {
                        if let last = state.managerMessages.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }
            }

            // Input bar
            VStack(spacing: 0) {
                Divider().background(DS.surfaceAlt)
                HStack(spacing: 10) {
                    TextField("Type a message...", text: $messageText)
                        .font(.system(size: 15))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(DS.surfaceAlt.opacity(0.6))
                        .cornerRadius(20)

                    Button {
                        let trimmed = messageText.trimmingCharacters(in: .whitespaces)
                        if !trimmed.isEmpty {
                            state.managerMessages.append(ChatMessage(trimmed, isFromUser: true))
                            state.managerMessageSent = true
                            messageText = ""
                            // Simulate manager reply
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                state.managerMessages.append(ChatMessage("Got it, I'll look into it and get back to you shortly.", isFromUser: false))
                            }
                        }
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(messageText.trimmingCharacters(in: .whitespaces).isEmpty ? DS.inkMuted : DS.accent)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.top, 10)
                .padding(.bottom, 8)
            }
            .background(DS.surface)
        }
    }
}

// MARK: - Screen 5: Route Updated

struct RouteUpdatedView: View {
    @EnvironmentObject var state: AppState
    @State private var selectedTask: String? = nil

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Route Updated ✓")
                            .font(.system(size: 24, weight: .bold))
                        Text("Reply sent to Front Desk")
                            .font(.system(size: 14))
                            .foregroundColor(DS.inkSoft)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, 4)

                    // Confirmed banner
                    HStack(spacing: 10) {
                        Text("✓").font(.system(size: 22))
                        Text("**Sent:** \"Pillow request received. ETA ~20 min. 821 still on track.\"")
                            .font(.system(size: 14))
                            .foregroundColor(DS.deepGreen)
                            .lineSpacing(3)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(DS.accentLight)
                    .cornerRadius(16)
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    SectionLabel(text: "Updated Route")

                    VStack(spacing: 0) {
                        ForEach(displayedUpdatedTasks) { task in
                            VStack(spacing: 0) {
                                TaskCardView(task: task, isExpanded: selectedTask == task.id) {
                                    if !task.isBlocked && !task.isCompleted {
                                        withAnimation(.easeInOut(duration: 0.25)) {
                                            selectedTask = selectedTask == task.id ? nil : task.id
                                        }
                                    }
                                }

                                // Inline expanded detail
                                if selectedTask == task.id, let detail = taskDetails[task.id] {
                                    VStack(alignment: .leading, spacing: 0) {
                                        Text(detail.insight)
                                            .font(.system(size: 14))
                                            .foregroundColor(DS.deepGreen)
                                            .lineSpacing(5)
                                            .padding(14)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(DS.accentLight)
                                            .cornerRadius(10)

                                        VStack(spacing: 0) {
                                            DetailRow(label: "Supplies", value: detail.supplies)
                                            Divider().background(DS.surfaceAlt)
                                            DetailRow(label: "Est. time", value: detail.estTime)
                                            Divider().background(DS.surfaceAlt)
                                            DetailRow(label: "Last shift", value: detail.lastShift, valueColor: detail.lastShift.contains("✓") ? DS.accent : DS.ink)
                                        }
                                        .padding(.top, 14)

                                        HStack(spacing: 8) {
                                            Button {
                                                state.selectedTaskId = task.id
                                                state.showBlockedSheet = true
                                            } label: {
                                                Text("Blocked")
                                                    .font(.system(size: 14, weight: .semibold))
                                                    .foregroundColor(DS.inkSoft)
                                                    .frame(maxWidth: .infinity)
                                                    .frame(height: 44)
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 10)
                                                            .stroke(DS.surfaceAlt, lineWidth: 2)
                                                    )
                                            }
                                            Button {
                                                withAnimation(.easeInOut(duration: 0.25)) {
                                                    state.completedTaskIds.insert(task.id)
                                                    selectedTask = nil
                                                }
                                            } label: {
                                                Text("Done ✓")
                                                    .font(.system(size: 14, weight: .semibold))
                                                    .foregroundColor(.white)
                                                    .frame(maxWidth: .infinity)
                                                    .frame(height: 44)
                                                    .background(DS.accent)
                                                    .cornerRadius(10)
                                            }
                                        }
                                        .buttonStyle(.plain)
                                        .padding(.top, 16)
                                    }
                                    .padding(18)
                                    .background(DS.surface)
                                    .clipShape(
                                        .rect(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
                                    )
                                    .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                                    .padding(.horizontal, 16)
                                    .padding(.top, -3)
                                    .transition(.opacity)
                                }
                            }
                        }
                    }
                    .padding(.top, 6)

                    if allUpdatedTasksDone {
                        BigButton(title: "Complete Shift ✓") {
                            state.navigate(to: .endShift)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 20)
                    }

                    Spacer().frame(height: 40)
                }
            }
        }
        .sheet(isPresented: $state.showBlockedSheet) {
            BlockedSheet()
        }
    }

    private var allUpdatedTasksDone: Bool {
        let taskIds = displayedUpdatedTasks.filter { !$0.isBlocked && !$0.isCompleted }.map(\.id)
        return taskIds.isEmpty
    }

    private var displayedUpdatedTasks: [TaskItem] {
        var tasks = updatedTasks
        for i in tasks.indices {
            if state.completedTaskIds.contains(tasks[i].id) {
                tasks[i].isCompleted = true
                tasks[i].routeNumber = "✓"
                tasks[i].taskType = "Done ✓"
                tasks[i].estimatedTime = ""
            }
        }
        return tasks
    }
}

// MARK: - Screen 6: End Shift

struct EndShiftView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("2:15 PM")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(DS.inkMuted)
                        Text("Shift Complete")
                            .font(.system(size: 24, weight: .bold))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, 4)

                    // Celebration
                    VStack(spacing: 8) {
                        Text("🎉").font(.system(size: 56))
                            .padding(.top, 28)
                        Text("Nice work, Jackie")
                            .font(.system(size: 22, weight: .bold))
                        Text("All 7 tasks done. One urgent add handled.")
                            .font(.system(size: 14))
                            .foregroundColor(DS.inkSoft)
                            .padding(.bottom, 8)
                    }
                    .frame(maxWidth: .infinity)

                    SectionLabel(text: "How was today?")

                    FeedbackOption(emoji: "😊", text: "Fair and manageable", isSelected: state.selectedFeedback == "fair") {
                        state.selectedFeedback = "fair"
                    }
                    FeedbackOption(emoji: "😐", text: "A bit heavy but doable", isSelected: state.selectedFeedback == "heavy") {
                        state.selectedFeedback = "heavy"
                    }
                    FeedbackOption(emoji: "😓", text: "Too much — felt overloaded", isSelected: state.selectedFeedback == "overloaded") {
                        state.selectedFeedback = "overloaded"
                    }

                    SectionLabel(text: "Any issues?")

                    FeedbackOption(emoji: "🧺", text: "814 took longer — linen issue", isSelected: state.selectedIssues.contains("linen")) {
                        toggleIssue("linen")
                    }
                    FeedbackOption(emoji: "📦", text: "Missing supplies on cart", isSelected: state.selectedIssues.contains("supplies")) {
                        toggleIssue("supplies")
                    }

                    Spacer().frame(height: 120)
                }
            }

            BottomBar {
                BigButton(title: "Submit →") {
                    state.navigate(to: .tomorrow)
                }
            }
        }
    }

    private func toggleIssue(_ id: String) {
        if state.selectedIssues.contains(id) {
            state.selectedIssues.remove(id)
        } else {
            state.selectedIssues.insert(id)
        }
    }
}

// MARK: - Screen 7: Tomorrow

struct TomorrowView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("See You Tomorrow")
                            .font(.system(size: 24, weight: .bold))
                        Text("Today's data will improve your next shift.")
                            .font(.system(size: 14))
                            .foregroundColor(DS.inkSoft)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, 4)

                    AIHeroCard(
                        label: "Learned for tomorrow",
                        text: "We'll stock extra linen on Floor 8, ease your checkout load, and spread urgent requests more evenly."
                    )
                    .padding(.top, 16)

                    // Improvements card
                    VStack(spacing: 0) {
                        improvementRow(emoji: "🧺", title: "Extra linen at Closet B", sub: "814 had a restock issue today.")
                        Divider().background(DS.surfaceAlt).padding(.vertical, 4)
                        improvementRow(emoji: "⚖️", title: "Lighter load tomorrow", sub: "You were at 25 pts today. Target ≤22 tomorrow.")
                        Divider().background(DS.surfaceAlt).padding(.vertical, 4)
                        improvementRow(emoji: "🔔", title: "Urgent requests spread out", sub: "Next urgent goes to a lighter-loaded teammate first.")
                    }
                    .padding(18)
                    .background(DS.surface)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)

                    Text("Rest up, Jackie. 💚")
                        .font(.system(size: 14))
                        .foregroundColor(DS.inkMuted)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)

                    Spacer().frame(height: 120)
                }
            }

            BottomBar {
                BigButton(title: "← Restart Demo", style: .secondary) {
                    state.task812Completed = false
                    state.completedTaskIds = []
                    state.selectedTaskId = nil
                    state.task812Blocked = false
                    state.blockedReason = nil
                    state.selectedFeedback = nil
                    state.selectedIssues = []
                    state.showNotification = false
                    state.navigate(to: .startShift)
                }
            }
        }
    }

    private func improvementRow(emoji: String, title: String, sub: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(emoji).font(.system(size: 22))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                Text(sub)
                    .font(.system(size: 13))
                    .foregroundColor(DS.inkMuted)
            }
            Spacer()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
