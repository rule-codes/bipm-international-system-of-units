import Rational

extension BIPM.InternationalSystemOfUnits.Unit {
    public func conversion(to other: Self) throws(BIPM.InternationalSystemOfUnits.Error) -> BIPM.InternationalSystemOfUnits.Conversion {
        guard measuresSame(as: other) else { throw .dimension }
        if contains(.degreeCelsius) || other.contains(.degreeCelsius) { throw .affine }
        if self == other { return .init() }
        return try (self / other).reduction()
    }
    public func intervalConversion(to other: Self) throws(BIPM.InternationalSystemOfUnits.Error) -> BIPM.InternationalSystemOfUnits.Conversion {
        guard measuresSame(as: other) else { throw .dimension }
        if self == other { return .init() }
        return try (self / other).reduction()
    }
    private func measuresSame(as other: Self) -> Bool {
        BIPM.InternationalSystemOfUnits.Base.allCases.allSatisfy { exponent(of: $0) == other.exponent(of: $0) }
    }
    internal func reduction() throws(BIPM.InternationalSystemOfUnits.Error) -> BIPM.InternationalSystemOfUnits.Conversion {
        var result = BIPM.InternationalSystemOfUnits.Conversion()
        for (factor, power) in factors {
            let value: BIPM.InternationalSystemOfUnits.Conversion
            switch factor.reference {
            case .si(let unit):
                value = BIPM.InternationalSystemOfUnits.Conversion(unit == .gram ? BIPM.InternationalSystemOfUnits.Prefix.milli.factor : .one)

            case .brochure(let unit): value = try unit.conversion
            }
            let prefixed = try value.multiplied(by: BIPM.InternationalSystemOfUnits.Conversion(factor.prefix?.factor ?? .one))
            result = try result.multiplied(by: prefixed.raised(to: power))
        }
        return result
    }
}
