public import Rational

extension BIPM.InternationalSystemOfUnits {
    public enum Constant: String, CaseIterable, Hashable, Sendable {
        case caesiumFrequency
        case speedOfLight
        case planck
        case elementaryCharge
        case boltzmann
        case avogadro
        case luminousEfficacy
    }
}

extension BIPM.InternationalSystemOfUnits.Constant {
    public var symbol: String {
        switch self {
        case .caesiumFrequency: "ΔνCs"
        case .speedOfLight: "c"
        case .planck: "h"
        case .elementaryCharge: "e"
        case .boltzmann: "k"
        case .avogadro: "NA"
        case .luminousEfficacy: "Kcd"
        }
    }

    public var name: String {
        switch self {
        case .caesiumFrequency: "unperturbed ground-state hyperfine transition frequency of the caesium 133 atom"
        case .speedOfLight: "speed of light in vacuum"
        case .planck: "Planck constant"
        case .elementaryCharge: "elementary charge"
        case .boltzmann: "Boltzmann constant"
        case .avogadro: "Avogadro constant"
        case .luminousEfficacy: "luminous efficacy of monochromatic radiation of frequency 540 × 10¹² Hz"
        }
    }

    public var significand: Rational { Self.significands[self, default: .one] }

    private static let significands: [Self: Rational] = Dictionary(uniqueKeysWithValues: allCases.map { ($0, $0.definedSignificand) })

    private var definedSignificand: Rational {
        do {
            return switch self {
            case .caesiumFrequency: 9_192_631_770
            case .speedOfLight: 299_792_458
            case .planck: try Rational(numerator: 662_607_015, denominator: 100_000_000)
            case .elementaryCharge: try Rational(numerator: 1_602_176_634, denominator: 1_000_000_000)
            case .boltzmann: try Rational(numerator: 1_380_649, denominator: 1_000_000)
            case .avogadro: try Rational(numerator: 602_214_076, denominator: 100_000_000)
            case .luminousEfficacy: 683
            }
        } catch {
            preconditionFailure("The fixed definition must be representable and have a nonzero divisor")
        }
    }

    public var exponent: Int {
        switch self {
        case .planck: -34
        case .elementaryCharge: -19
        case .boltzmann: -23
        case .avogadro: 23
        default: 0
        }
    }

    public var numericalValue: Rational { Self.numericalValues[self, default: .one] }

    private static let numericalValues: [Self: Rational] = Dictionary(uniqueKeysWithValues: allCases.map { ($0, $0.definedValue) })

    private var definedValue: Rational {
        do {
            return significand * (try Rational(10).raised(to: exponent))
        } catch {
            preconditionFailure("The fixed definition must be representable and have a nonzero divisor")
        }
    }

    public var unit: BIPM.InternationalSystemOfUnits.Unit { Self.units[self, default: .one] }

    private static let units: [Self: BIPM.InternationalSystemOfUnits.Unit] = Dictionary(uniqueKeysWithValues: allCases.map { ($0, $0.definedUnit) })

    private var definedUnit: BIPM.InternationalSystemOfUnits.Unit {
        switch self {
        case .caesiumFrequency: BIPM.InternationalSystemOfUnits.Unit.Name.hertz.expression
        case .speedOfLight: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
        case .planck: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression * BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
        case .elementaryCharge: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression
        case .boltzmann: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
        case .avogadro: BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression.raised(to: -1)
        case .luminousEfficacy: BIPM.InternationalSystemOfUnits.Unit.Name.lumen.expression / BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression
        }
    }

    public static let photometricFrequency: Rational = 540_000_000_000_000
}
