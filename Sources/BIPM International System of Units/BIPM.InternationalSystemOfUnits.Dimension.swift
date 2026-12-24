public import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Dimension: Hashable, Sendable {
        public let exponents: [Base: Rational]

        public init(_ exponents: [Base: Rational] = [:]) {
            self.exponents = exponents.values.contains(.zero) ? exponents.filter { $0.value != .zero } : exponents
        }
    }
}

extension BIPM.InternationalSystemOfUnits.Dimension {
    public static let one = Self()
    public subscript(_ base: BIPM.InternationalSystemOfUnits.Base) -> Rational { exponents[base, default: .zero] }
    public static func * (lhs: Self, rhs: Self) -> Self {
        var exponents = lhs.exponents
        for (base, exponent) in rhs.exponents {
            exponents[base] = exponents[base, default: .zero] + exponent
        }
        return Self(exponents)
    }
    public static func / (lhs: Self, rhs: Self) -> Self { lhs * rhs.raised(to: -1) }
    public func raised(to power: Rational) -> Self {
        Self(exponents.mapValues { $0 * power })
    }
    public var symbol: String {
        let factors = BIPM.InternationalSystemOfUnits.Base.allCases.compactMap { base -> String? in
            let exponent = self[base]
            guard exponent != .zero else { return nil }
            return base.symbol + (exponent == .one ? "" : "^(\(exponent))")
        }
        return factors.isEmpty ? "1" : factors.joined(separator: " ")
    }
}
