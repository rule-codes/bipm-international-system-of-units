public import Radical
public import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Conversion: Hashable, Sendable {
        public let factor: Radical
        public let piExponent: Rational

        public init(_ coefficient: Rational = .one) {
            self.init(coefficient, piExponent: 0)
        }

        internal init(_ coefficient: Rational, piExponent: Rational) {
            self.factor = .init(coefficient)
            self.piExponent = piExponent
        }
        internal init(factor: Radical, piExponent: Rational) {
            self.factor = factor
            self.piExponent = piExponent
        }
    }
}

extension BIPM.InternationalSystemOfUnits.Conversion {
    public func applying(to value: Rational) throws(BIPM.InternationalSystemOfUnits.Error) -> Rational {
        if value == .zero { return .zero }
        guard piExponent == .zero, let coefficient = factor.rational else { throw .irrational }
        return value * coefficient
    }

    public var approximation: Double {
        var base = piExponent < .zero ? 1 / Double.pi : Double.pi
        var count = piExponent.numerator.absolute.clamped(UInt.self)
        var result = 1.0
        while count != 0 {
            if count & 1 == 1 { result *= base }
            count >>= 1
            if count != 0 { base *= base }
        }
        guard let degree = piExponent.denominator.exactly(Int.self) else {
            preconditionFailure()
        }
        return factor.approximation * Radical.root(result, degree: degree)
    }

    internal func multiplied(by other: Self) throws(BIPM.InternationalSystemOfUnits.Error) -> Self {
        do {
            let exponent = piExponent.adding(other.piExponent)
            guard exponent.denominator.exactly(Int.self) != nil else { throw BIPM.InternationalSystemOfUnits.Error.exponent }
            return Self(factor: try factor.multiplied(by: other.factor), piExponent: exponent)
        } catch { throw .exponent }
    }

    internal func raised(to power: Rational) throws(BIPM.InternationalSystemOfUnits.Error) -> Self {
        do {
            let exponent = piExponent.multiplied(by: power)
            guard exponent.denominator.exactly(Int.self) != nil else { throw BIPM.InternationalSystemOfUnits.Error.exponent }
            return Self(factor: try factor.raised(to: power), piExponent: exponent)
        } catch { throw .exponent }
    }
}
