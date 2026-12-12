public import Rational

extension BIPM.InternationalSystemOfUnits.Brochure {
    public struct Estimate: Hashable, Sendable {
        public let numericalValue: Rational
        public let standardUncertainty: Rational
        public let unit: BIPM.InternationalSystemOfUnits.Unit
        public let source: String
    }
}

extension BIPM.InternationalSystemOfUnits.Brochure.Estimate {
    public static let dalton: Self = {
        do {
            return Self(
                numericalValue: 166_053_906_892 * (try Rational(10).raised(to: -38)),
                standardUncertainty: 52 * (try Rational(10).raised(to: -38)),
                unit: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression,
                source: "CODATA 2022; BIPM.InternationalSystemOfUnits Brochure v4.01, Table 8(i)"
            )
        } catch {
            preconditionFailure("The fixed definition must be representable and have a nonzero divisor")
        }
    }()
}
