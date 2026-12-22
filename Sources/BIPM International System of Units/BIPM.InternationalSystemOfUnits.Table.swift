extension BIPM.InternationalSystemOfUnits {
    internal struct Table<Key: CaseIterable & Hashable & Sendable, Value: Sendable>: Sendable {
        private let values: [Key: Value]

        internal init(_ value: (Key) -> Value) {
            values = Dictionary(uniqueKeysWithValues: Key.allCases.map { ($0, value($0)) })
        }
    }
}

extension BIPM.InternationalSystemOfUnits.Table {
    internal subscript(_ key: Key) -> Value {
        guard let value = values[key] else { preconditionFailure() }
        return value
    }
}
