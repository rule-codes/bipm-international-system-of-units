internal import Rational

extension BIPM.InternationalSystemOfUnits {
    public struct Quantity: Hashable, Sendable {
        public let name: String
        public let unit: Unit
        public let dimension: Dimension

        public init(name: String, unit: Unit) {
            self.name = name
            self.unit = unit
            self.dimension = unit.dimension
        }
    }
}

extension BIPM.InternationalSystemOfUnits.Quantity {
    public func accepts(_ expression: BIPM.InternationalSystemOfUnits.Unit) -> Bool {
        guard BIPM.InternationalSystemOfUnits.Base.allCases.allSatisfy({ expression.exponent(of: $0) == dimension[$0] })
        else { return false }
        if self == .planeAngle || self == .phaseAngle {
            return expression.angular == (1, 0)
        }
        if self == .solidAngle { return expression.angular == (0, 1) }
        if self == .frequency && (expression.contains(.becquerel) || expression.angular != (0, 0)) { return false }
        if self == .activity && (expression.contains(.hertz) || expression.angular != (0, 0)) { return false }
        if self == .torque && expression.contains(.joule) { return false }
        if (self == .absorbedDose || self == .kerma) && expression.contains(.sievert) { return false }
        if self == .doseEquivalent && expression.contains(.gray) { return false }
        if self == .entityCount && expression.angular != (0, 0) { return false }
        if self == .angularVelocity || self == .angularFrequency || self == .angularAcceleration {
            return expression.angular == (1, 0) && !expression.contains(.hertz) && !expression.contains(.becquerel)
        }
        if self == .thermodynamicTemperature && expression.contains(.degreeCelsius) { return false }
        if self == .celsiusTemperature { return expression == BIPM.InternationalSystemOfUnits.Unit.Name.degreeCelsius.expression }
        return true
    }
}
