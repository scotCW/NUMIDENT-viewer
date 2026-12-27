import Foundation

/// A value guarded by a lock. Same API as `OSAllocatedUnfairLock`, which needs macOS 13;
/// this one also runs on macOS 12.
final class Locked<State>: @unchecked Sendable {
    private var state: State
    private let lock = NSLock()

    init(initialState: State) { state = initialState }

    func withLock<R>(_ body: (inout State) throws -> R) rethrows -> R {
        lock.lock()
        defer { lock.unlock() }
        return try body(&state)
    }
}
