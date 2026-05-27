import SwiftUI

// MARK: - App State

class AppState: ObservableObject {
    @Published var currentScreen: Screen = .startShift
    @Published var showNotification = false
    @Published var showBlockedSheet = false
    @Published var task812Completed = false
    @Published var completedTaskIds: Set<String> = []
    @Published var selectedTaskId: String? = nil
    @Published var cartExpanded = false
    @Published var detailsExpanded = false
    @Published var selectedFeedback: String? = nil
    @Published var selectedIssues: Set<String> = []
    @Published var task812Blocked = false
    @Published var blockedReason: String? = nil
    @Published var showCartSheet = false
    @Published var showManagerChat = false
    @Published var managerMessageSent = false
    @Published var selectedTab: Int = 0
    @Published var managerMessages: [ChatMessage] = []

    enum Screen: Hashable {
        case startShift
        case route
        case taskDetail
        case newRequest
        case routeUpdated
        case endShift
        case tomorrow
    }

    func navigate(to screen: Screen) {
        withAnimation(.easeInOut(duration: 0.25)) {
            currentScreen = screen
        }
    }

    func triggerNotification() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            withAnimation(.spring(response: 0.4)) {
                self.showNotification = true
            }
        }
    }
}

// MARK: - Data Models

struct TaskItem: Identifiable {
    let id: String
    let roomName: String
    var taskType: String
    let emoji: String
    let iconBg: Color
    var estimatedTime: String
    var isCompleted: Bool = false
    var isNew: Bool = false
    var isSupplyStop: Bool = false
    var isBlocked: Bool = false
    var highlight: Color? = nil
    var routeNumber: String
}

let originalTasks: [TaskItem] = [
    TaskItem(id: "812", roomName: "Room 812", taskType: "Stayover refresh", emoji: "🛏️", iconBg: Color(hex: "E0E7FF"), estimatedTime: "15 min", routeNumber: "1"),
    TaskItem(id: "814", roomName: "Room 814", taskType: "Checkout clean", emoji: "🧹", iconBg: Color(hex: "FEE2E2"), estimatedTime: "35 min", routeNumber: "2"),
    TaskItem(id: "818", roomName: "Room 818", taskType: "Extra towels", emoji: "🛁", iconBg: Color(hex: "FCE7F3"), estimatedTime: "10 min", routeNumber: "3"),
    TaskItem(id: "821", roomName: "Room 821", taskType: "VIP · Ready by noon", emoji: "⭐", iconBg: Color(hex: "FEF3C7"), estimatedTime: "45 min", routeNumber: "4"),
    TaskItem(id: "lobby", roomName: "Elevator Lobby", taskType: "Touch-up", emoji: "🪴", iconBg: Color(hex: "D1FAE5"), estimatedTime: "10 min", routeNumber: "5"),
]

let updatedTasks: [TaskItem] = [
    TaskItem(id: "812", roomName: "Room 812", taskType: "Done · 14 min", emoji: "🛏️", iconBg: Color(hex: "E0E7FF"), estimatedTime: "", isCompleted: true, routeNumber: "✓"),
    TaskItem(id: "814", roomName: "Room 814", taskType: "Checkout · Now", emoji: "🧹", iconBg: Color(hex: "FEE2E2"), estimatedTime: "35 min", highlight: DS.blue, routeNumber: "2"),
    TaskItem(id: "supply", roomName: "Supply Closet B", taskType: "Pick up pillows", emoji: "📦", iconBg: Color(hex: "FEF3C7"), estimatedTime: "3 min", isSupplyStop: true, routeNumber: "★"),
    TaskItem(id: "816", roomName: "Room 816", taskType: "Deliver pillows", emoji: "🛁", iconBg: Color(hex: "FCE7F3"), estimatedTime: "5 min", isNew: true, routeNumber: "3"),
    TaskItem(id: "818", roomName: "Room 818", taskType: "Extra towels", emoji: "🛁", iconBg: Color(hex: "FCE7F3"), estimatedTime: "10 min", routeNumber: "4"),
    TaskItem(id: "821", roomName: "Room 821", taskType: "VIP · Ready by noon", emoji: "⭐", iconBg: Color(hex: "FEF3C7"), estimatedTime: "45 min", routeNumber: "5"),
    TaskItem(id: "lobby", roomName: "Elevator Lobby", taskType: "Touch-up", emoji: "🪴", iconBg: Color(hex: "D1FAE5"), estimatedTime: "10 min", routeNumber: "6"),
]

struct TaskDetail {
    let insight: String
    let supplies: String
    let estTime: String
    let lastShift: String
    let badge: String
    let badgeColor: Color
    let badgeBg: Color
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isFromUser: Bool
    let timestamp: Date

    init(_ text: String, isFromUser: Bool = true) {
        self.text = text
        self.isFromUser = isFromUser
        self.timestamp = Date()
    }
}

let taskDetails: [String: TaskDetail] = [
    "812": TaskDetail(insight: "Standard refresh. Guest at breakfast — make bed, replace towels, restock toiletries, empty trash.",
                      supplies: "Fresh towels, toiletries", estTime: "15 min", lastShift: "No issues ✓",
                      badge: "Stayover", badgeColor: DS.blue, badgeBg: DS.blueLight),
    "814": TaskDetail(insight: "Full checkout clean. Strip bed, deep clean bathroom, vacuum, restock all amenities for next guest.",
                      supplies: "Full linen set, cleaning kit", estTime: "35 min", lastShift: "No issues ✓",
                      badge: "Checkout", badgeColor: DS.danger, badgeBg: DS.dangerLight),
    "818": TaskDetail(insight: "Guest requested extra towels. Quick drop-off — knock, deliver, done.",
                      supplies: "Extra towel set ×2", estTime: "10 min", lastShift: "No issues ✓",
                      badge: "Request", badgeColor: DS.warn, badgeBg: DS.warnLight),
    "821": TaskDetail(insight: "VIP guest arriving at noon. Full deep clean, premium amenities, triple-check everything.",
                      supplies: "VIP amenity kit, premium linens", estTime: "45 min", lastShift: "VIP complaint last week",
                      badge: "VIP", badgeColor: DS.warn, badgeBg: DS.warnLight),
    "lobby": TaskDetail(insight: "Quick touch-up of elevator lobby. Wipe surfaces, check plants, tidy seating area.",
                        supplies: "Spray, cloth", estTime: "10 min", lastShift: "No issues ✓",
                        badge: "Common Area", badgeColor: DS.accent, badgeBg: DS.accentLight),
    "816": TaskDetail(insight: "Guest needs hypoallergenic pillows ASAP. Swap standard pillows and confirm with guest.",
                      supplies: "Hypoallergenic pillows ×2", estTime: "5 min", lastShift: "N/A",
                      badge: "Request", badgeColor: DS.warn, badgeBg: DS.warnLight),
    "supply": TaskDetail(insight: "Pick up extra pillows from Supply Closet B before heading to Room 816.",
                         supplies: "Hypoallergenic pillows", estTime: "3 min", lastShift: "N/A",
                         badge: "Supply Stop", badgeColor: DS.warn, badgeBg: DS.warnLight),
    "812-retry": TaskDetail(insight: "Room 812 was blocked earlier. Issue should be resolved — complete the stayover refresh now.",
                            supplies: "Fresh towels, toiletries", estTime: "15 min", lastShift: "Blocked earlier today",
                            badge: "Retry", badgeColor: DS.blue, badgeBg: DS.blueLight),
]

func blockedRouteTasks(reason: String) -> [TaskItem] {
    [
        TaskItem(id: "812", roomName: "Room 812", taskType: "Blocked · \(reason)", emoji: "🛏️", iconBg: Color(hex: "E0E7FF"), estimatedTime: "", isBlocked: true, routeNumber: "⚠️"),
        TaskItem(id: "814", roomName: "Room 814", taskType: "Checkout clean · Now", emoji: "🧹", iconBg: Color(hex: "FEE2E2"), estimatedTime: "35 min", highlight: DS.blue, routeNumber: "1"),
        TaskItem(id: "818", roomName: "Room 818", taskType: "Extra towels", emoji: "🛁", iconBg: Color(hex: "FCE7F3"), estimatedTime: "10 min", routeNumber: "2"),
        TaskItem(id: "821", roomName: "Room 821", taskType: "VIP · Ready by noon", emoji: "⭐", iconBg: Color(hex: "FEF3C7"), estimatedTime: "45 min", routeNumber: "3"),
        TaskItem(id: "lobby", roomName: "Elevator Lobby", taskType: "Touch-up", emoji: "🪴", iconBg: Color(hex: "D1FAE5"), estimatedTime: "10 min", routeNumber: "4"),
        TaskItem(id: "812-retry", roomName: "Room 812", taskType: "Retry after resolved", emoji: "🛏️", iconBg: Color(hex: "E0E7FF"), estimatedTime: "15 min", isNew: true, routeNumber: "5"),
    ]
}
