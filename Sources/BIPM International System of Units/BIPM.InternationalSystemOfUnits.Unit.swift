import Radical
public import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Unit: Hashable, Sendable {
        public let factors: [Factor: Rational]

        internal init(factors: [Factor: Rational]) {
            self.factors = factors.values.contains(0) ? factors.filter { $0.value != 0 } : factors
        }
        public init(_ unit: BIPM.InternationalSystemOfUnits.Unit.Name) { self = Self.named[unit] }
        public init(_ unit: Brochure.Unit) { self = Self.brochure[unit] }
    }
}

extension BIPM.InternationalSystemOfUnits.Unit {
    public static let one = Self(factors: [:])

    private static let named = BIPM.InternationalSystemOfUnits.Table<BIPM.InternationalSystemOfUnits.Unit.Name, Self> { Self(factors: [Factor(.si($0)): 1]) }

    private static let brochure = BIPM.InternationalSystemOfUnits.Table<BIPM.InternationalSystemOfUnits.Brochure.Unit, Self> { Self(factors: [Factor(.brochure($0)): 1]) }

    public var dimension: BIPM.InternationalSystemOfUnits.Dimension {
        var exponents: [BIPM.InternationalSystemOfUnits.Base: Rational] = [:]
        for base in BIPM.InternationalSystemOfUnits.Base.allCases {
            let exponent = exponent(of: base)
            if exponent != 0 { exponents[base] = exponent }
        }
        return .init(exponents)
    }

    internal func exponent(of base: BIPM.InternationalSystemOfUnits.Base) -> Rational {
        factors.reduce(0) { $0 + $1.key.reference.dimension[base] * $1.value }
    }

    public var isSI: Bool {
        factors.keys.allSatisfy { if case .si = $0.reference { true } else { false } }
    }

    public var isCoherent: Bool {
        guard isSI, !contains(.degreeCelsius) else { return false }
        if factors.keys.allSatisfy({ $0.prefix == nil && $0.reference != .si(.gram) }) { return true }
        do { return try conversion(to: coherent).factor.rational == .one } catch { return false }
    }

    public var coherent: Self {
        var result = Self.one
        for (base, exponent) in dimension.exponents {
            result *= base.unit.expression.raised(to: exponent)
        }
        return result
    }

    public func contains(_ unit: BIPM.InternationalSystemOfUnits.Unit.Name) -> Bool {
        factors.keys.contains { $0.reference == .si(unit) }
    }
}
