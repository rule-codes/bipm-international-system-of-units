import Radical
public import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Unit: Hashable, Sendable {
        public let factors: [Factor: Rational]

        internal init(factors: [Factor: Rational]) {
            self.factors = factors.filter { $0.value != 0 }
        }
        public init(_ unit: BIPM.InternationalSystemOfUnits.Unit.Name) { self = Self.named[unit, default: .one] }
        public init(_ unit: Brochure.Unit) { self = Self.brochure[unit, default: .one] }
    }
}

extension BIPM.InternationalSystemOfUnits.Unit {
    public static let one = Self(factors: [:])

    private static let named: [BIPM.InternationalSystemOfUnits.Unit.Name: Self] = Dictionary(
        uniqueKeysWithValues: BIPM.InternationalSystemOfUnits.Unit.Name.allCases.map { ($0, Self(factors: [Factor(.si($0)): 1])) }
    )

    private static let brochure: [BIPM.InternationalSystemOfUnits.Brochure.Unit: Self] = Dictionary(
        uniqueKeysWithValues: BIPM.InternationalSystemOfUnits.Brochure.Unit.allCases.map { ($0, Self(factors: [Factor(.brochure($0)): 1])) }
    )

    public var dimension: BIPM.InternationalSystemOfUnits.Dimension {
        factors.reduce(.one) { $0 * $1.key.reference.dimension.raised(to: $1.value) }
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
