public import Rational

extension BIPM.InternationalSystemOfUnits {
    public enum Convention {
    }
}

extension BIPM.InternationalSystemOfUnits.Convention {
    public static var gravity: Rational {
        do {
            return try Rational(numerator: 980_665, denominator: 100_000)
        } catch {
            preconditionFailure("The fixed definition must be representable and have a nonzero divisor")
        }
    }

    public static var gravityUnit: BIPM.InternationalSystemOfUnits.Unit {
        BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression.raised(to: 2)
    }
}
