public import Rational

extension BIPM.InternationalSystemOfUnits.Unit {
    public static func * (lhs: Self, rhs: Self) -> Self {
        var factors = lhs.factors
        for (factor, power) in rhs.factors { factors[factor, default: 0] += power }
        return Self(factors: factors)
    }
    public static func / (lhs: Self, rhs: Self) -> Self {
        var factors = lhs.factors
        for (factor, power) in rhs.factors { factors[factor] = factors[factor, default: 0] - power }
        return Self(factors: factors)
    }
    public func raised(to power: some BinaryInteger) -> Self { raised(to: Rational(power)) }
    public func raised(to power: Rational) -> Self { factors.isEmpty ? self : Self(factors: factors.mapValues { $0 * power }) }

    public func prefixed(_ prefix: BIPM.InternationalSystemOfUnits.Prefix) throws(BIPM.InternationalSystemOfUnits.Error) -> Self {
        guard factors.count == 1, let (factor, power) = factors.first,
            power == 1, factor.prefix == nil
        else { throw .prefix }
        switch factor.reference {
        case .si(.kilogram): throw .prefix
        case .si(.gram) where prefix == .kilo: return Self(.kilogram)
        case .si: break

        case .brochure(let unit):
            guard unit.permitsPrefix else { throw .prefix }
            if unit == .arcsecond && factor.spelling != "as" { throw .prefix }
        }
        return Self(factors: [Factor(factor.reference, prefix: prefix, spelling: factor.spelling): 1])
    }
    public func spelled(_ symbol: String) throws(BIPM.InternationalSystemOfUnits.Error) -> Self {
        guard factors.count == 1, let (factor, power) = factors.first,
            power == 1, factor.reference.symbols.contains(symbol)
        else { throw .syntax }
        return Self(factors: [Factor(factor.reference, prefix: factor.prefix, spelling: symbol): 1])
    }
}

extension BIPM.InternationalSystemOfUnits.Unit {
    public func multiplied(by other: Self) -> Self {
        var factors = self.factors
        for (factor, exponent) in other.factors {
            factors[factor] = factors[factor, default: 0].adding(exponent)
        }
        return Self(factors: factors)
    }
    public func power(_ exponent: Rational) -> Self {
        var factors: [Factor: Rational] = [:]
        for (factor, power) in self.factors {
            factors[factor] = power.multiplied(by: exponent)
        }
        return Self(factors: factors)
    }
    public static func *= (lhs: inout Self, rhs: Self) { lhs = lhs * rhs }
}
