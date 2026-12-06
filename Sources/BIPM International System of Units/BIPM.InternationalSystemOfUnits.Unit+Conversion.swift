import Rational

extension BIPM.InternationalSystemOfUnits.Unit {
    public func conversion(to other: Self) throws(BIPM.InternationalSystemOfUnits.Error) -> BIPM.InternationalSystemOfUnits.Conversion {
        guard dimension == other.dimension else { throw .dimension }
        if contains(.degreeCelsius) || other.contains(.degreeCelsius) { throw .affine }
        return try (self / other).reduction()
    }
    public func intervalConversion(to other: Self) throws(BIPM.InternationalSystemOfUnits.Error) -> BIPM.InternationalSystemOfUnits.Conversion {
        guard dimension == other.dimension else { throw .dimension }
        return try (self / other).reduction()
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
