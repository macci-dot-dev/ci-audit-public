import Foundation
import OrderedCollections

public struct BuildQueueStore: Equatable {
    public private(set) var items: OrderedSet<String>
    public private(set) var completedCount: Int

    public init(items: [String] = ["Compile SwiftPM", "Run Unit Tests"], completedCount: Int = 0) {
        self.items = OrderedSet(items)
        self.completedCount = completedCount
    }

    @discardableResult
    public mutating func enqueue(_ title: String) -> Bool {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return false }
        return items.append(trimmed).inserted
    }

    @discardableResult
    public mutating func completeNext() -> String? {
        guard !items.isEmpty else { return nil }
        let next = items.removeFirst()
        completedCount += 1
        return next
    }
}
