public import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Definition: Hashable, Sendable {
        public let constants: [Constant: Int]
        public let steradianExponent: Int

        internal init(_ constants: [Constant: Int], steradianExponent: Int = 0) {
            self.constants = constants
            self.steradianExponent = steradianExponent
        }
    }
}

extension BIPM.InternationalSystemOfUnits.Definition {
    public var coefficient: Rational {
        do {
            let product = try constants.reduce(Rational.one) {
                $0 * (try $1.key.numericalValue.raised(to: $1.value))
            }
            return try Rational.one.divided(by: product)
        } catch {
            preconditionFailure()
        }
    }

    public var unit: BIPM.InternationalSystemOfUnits.Unit {
        var factors: [BIPM.InternationalSystemOfUnits.Unit.Factor: Rational] = [:]
        factors.reserveCapacity(2 * constants.count + 1)
        if steradianExponent != 0 {
            for (factor, power) in BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression.factors {
                factors[factor] = power * Rational(steradianExponent)
            }
        }
        for (constant, exponent) in constants {
            for (factor, power) in constant.unit.factors {
                factors[factor, default: 0] += power * Rational(exponent)
            }
        }
        return BIPM.InternationalSystemOfUnits.Unit(factors: factors)
    }
}
