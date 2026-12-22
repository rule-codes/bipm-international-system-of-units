import BIPM_International_System_of_Units
import Radical
import Rational
import Testing

enum `BIPM.InternationalSystemOfUnits Tests` {}

extension `BIPM.InternationalSystemOfUnits Tests` {
    @Suite struct `BIPM.InternationalSystemOfUnits specification` {
        @Test func `seven defining values are exact in their prescribed units`() throws {
            let constants = BIPM.InternationalSystemOfUnits.Constant.allCases
            #expect(constants.count == 7)
            let ten = Rational(10)
            #expect(BIPM.InternationalSystemOfUnits.Constant.caesiumFrequency.numericalValue == 9_192_631_770)
            #expect(BIPM.InternationalSystemOfUnits.Constant.speedOfLight.numericalValue == 299_792_458)
            #expect(BIPM.InternationalSystemOfUnits.Constant.planck.numericalValue * (try ten.raised(to: 42)) == 662_607_015)
            #expect(BIPM.InternationalSystemOfUnits.Constant.elementaryCharge.numericalValue * (try ten.raised(to: 28)) == 1_602_176_634)
            #expect(BIPM.InternationalSystemOfUnits.Constant.boltzmann.numericalValue * (try ten.raised(to: 29)) == 1_380_649)
            #expect(BIPM.InternationalSystemOfUnits.Constant.avogadro.numericalValue == 602_214_076_000_000_000_000_000)
            #expect(BIPM.InternationalSystemOfUnits.Constant.luminousEfficacy.numericalValue == 683)
            #expect(BIPM.InternationalSystemOfUnits.Constant.photometricFrequency == 540_000_000_000_000)
            #expect(constants.allSatisfy { $0.unit.isSI && $0.unit.isCoherent })
            #expect(BIPM.InternationalSystemOfUnits.Constant.planck.unit.dimension == .init([.mass: 1, .length: 2, .time: -1]))
            #expect(BIPM.InternationalSystemOfUnits.Constant.boltzmann.unit.dimension == .init([.mass: 1, .length: 2, .time: -2, .thermodynamicTemperature: -1]))
        }

        @Test func `all twenty four decimal prefixes match table seven`() throws {
            let expected: [(String, String, Int)] = [
                ("quetta", "Q", 30), ("ronna", "R", 27), ("yotta", "Y", 24), ("zetta", "Z", 21),
                ("exa", "E", 18), ("peta", "P", 15), ("tera", "T", 12), ("giga", "G", 9),
                ("mega", "M", 6), ("kilo", "k", 3), ("hecto", "h", 2), ("deca", "da", 1),
                ("deci", "d", -1), ("centi", "c", -2), ("milli", "m", -3), ("micro", "µ", -6),
                ("nano", "n", -9), ("pico", "p", -12), ("femto", "f", -15), ("atto", "a", -18),
                ("zepto", "z", -21), ("yocto", "y", -24), ("ronto", "r", -27), ("quecto", "q", -30),
            ]
            #expect(BIPM.InternationalSystemOfUnits.Prefix.allCases.count == expected.count)
            for (name, symbol, exponent) in expected {
                let prefix = try #require(BIPM.InternationalSystemOfUnits.Prefix(rawValue: exponent))
                #expect(prefix.name == name)
                #expect(prefix.symbol == symbol)
                #expect(prefix.factor * (try Rational(10).raised(to: -exponent)) == 1)
            }
            #expect(BIPM.InternationalSystemOfUnits.Prefix.kilo.factor == 1000)
        }

        @Test func `all base and special named units match tables two and four`() throws {
            let unit = BIPM.InternationalSystemOfUnits.Unit.Name.self
            #expect(unit.base.count == 7)
            #expect(unit.special.count == 22)
            #expect(Set(unit.base.map(\.symbol)) == Set(["s", "m", "kg", "A", "K", "mol", "cd"]))
            let expected: [(BIPM.InternationalSystemOfUnits.Unit.Name, String, [Int])] = [
                (.radian, "rad", [0, 0, 0, 0, 0, 0, 0]), (.steradian, "sr", [0, 0, 0, 0, 0, 0, 0]),
                (.hertz, "Hz", [-1, 0, 0, 0, 0, 0, 0]), (.newton, "N", [-2, 1, 1, 0, 0, 0, 0]),
                (.pascal, "Pa", [-2, -1, 1, 0, 0, 0, 0]), (.joule, "J", [-2, 2, 1, 0, 0, 0, 0]),
                (.watt, "W", [-3, 2, 1, 0, 0, 0, 0]), (.coulomb, "C", [1, 0, 0, 1, 0, 0, 0]),
                (.volt, "V", [-3, 2, 1, -1, 0, 0, 0]), (.farad, "F", [4, -2, -1, 2, 0, 0, 0]),
                (.ohm, "Ω", [-3, 2, 1, -2, 0, 0, 0]), (.siemens, "S", [3, -2, -1, 2, 0, 0, 0]),
                (.weber, "Wb", [-2, 2, 1, -1, 0, 0, 0]), (.tesla, "T", [-2, 0, 1, -1, 0, 0, 0]),
                (.henry, "H", [-2, 2, 1, -2, 0, 0, 0]), (.degreeCelsius, "°C", [0, 0, 0, 0, 1, 0, 0]),
                (.lumen, "lm", [0, 0, 0, 0, 0, 0, 1]), (.lux, "lx", [0, -2, 0, 0, 0, 0, 1]),
                (.becquerel, "Bq", [-1, 0, 0, 0, 0, 0, 0]), (.gray, "Gy", [-2, 2, 0, 0, 0, 0, 0]),
                (.sievert, "Sv", [-2, 2, 0, 0, 0, 0, 0]), (.katal, "kat", [-1, 0, 0, 0, 0, 1, 0]),
            ]
            #expect(Set(expected.map { $0.0 }) == Set(unit.special))
            for (named, symbol, exponents) in expected {
                #expect(named.symbol == symbol)
                #expect(BIPM.InternationalSystemOfUnits.Base.allCases.map { named.dimension[$0] } == exponents.map { Rational(Int128($0)) })
                #expect(try named.expression.intervalConversion(to: named.expression.coherent).factor.radicand == 1)
            }
        }

        @Test func `derived units satisfy coherent physical relationships`() throws {
            let metre = BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression
            let second = BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
            let newton = BIPM.InternationalSystemOfUnits.Unit.Name.newton.expression
            let joule = BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression
            let watt = BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression
            let ampere = BIPM.InternationalSystemOfUnits.Unit.Name.ampere.expression
            let volt = BIPM.InternationalSystemOfUnits.Unit.Name.volt.expression
            let pairs: [(BIPM.InternationalSystemOfUnits.Unit.Name, BIPM.InternationalSystemOfUnits.Unit)] = [
                (.newton, BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression * metre / second.raised(to: 2)),
                (.pascal, newton / metre.raised(to: 2)), (.joule, newton * metre), (.watt, joule / second),
                (.coulomb, ampere * second), (.volt, watt / ampere),
                (.farad, BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression / volt), (.ohm, volt / ampere),
                (.siemens, ampere / volt), (.weber, volt * second),
                (.tesla, BIPM.InternationalSystemOfUnits.Unit.Name.weber.expression / metre.raised(to: 2)),
                (.henry, BIPM.InternationalSystemOfUnits.Unit.Name.weber.expression / ampere),
                (.lumen, BIPM.InternationalSystemOfUnits.Unit.Name.candela.expression * BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression),
                (.lux, BIPM.InternationalSystemOfUnits.Unit.Name.lumen.expression / metre.raised(to: 2)),
                (.gray, joule / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression),
                (.sievert, joule / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression),
                (.katal, BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression / second),
            ]
            for (name, expression) in pairs {
                #expect(try name.expression.conversion(to: expression).factor.radicand == 1)
                #expect(expression.isCoherent)
            }
            #expect(metre * second == second * metre)
            #expect((metre / second) * second == metre)
            #expect((metre * second).raised(to: 3) == metre.raised(to: 3) * second.raised(to: 3))
            #expect(metre.raised(to: 0) == .one)
        }

        @Test func `radian and steradian keep angular roles without new BIPM.InternationalSystemOfUnits dimensions`() throws {
            let radian = BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression
            let steradian = BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression
            #expect(radian.dimension == .one)
            #expect(steradian.dimension == .one)
            #expect(radian != steradian && radian != .one)
            #expect(BIPM.InternationalSystemOfUnits.Quantity.planeAngle.accepts(radian))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.planeAngle.accepts(.one))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.planeAngle.accepts(steradian))
            #expect(BIPM.InternationalSystemOfUnits.Quantity.solidAngle.accepts(steradian))
            let degree = BIPM.InternationalSystemOfUnits.Brochure.Unit.degree.expression
            #expect(!degree.isSI)
            #expect(BIPM.InternationalSystemOfUnits.Quantity.planeAngle.accepts(degree))
            let conversion = try degree.conversion(to: radian)
            #expect(conversion.piExponent == 1)
            #expect(conversion.factor.radicand * 180 == 1)
            #expect(try (degree.raised(to: 2)).conversion(to: radian.raised(to: 2)).piExponent == 2)
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.irrational) { try conversion.applying(to: 180) }
            #expect(abs(conversion.approximation * 180 - Double.pi) < 1e-14)
        }

        @Test func `prefixes are inseparable and kilogram prefixes attach to gram`() throws {
            let metre = BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression
            let centimetre = try metre.prefixed(.centi)
            #expect(try centimetre.raised(to: 3).conversion(to: metre.raised(to: 3)).factor.radicand == BIPM.InternationalSystemOfUnits.Prefix.micro.factor)
            #expect(try centimetre.raised(to: -1).conversion(to: metre.raised(to: -1)).factor.radicand == 100)
            let milligram = try BIPM.InternationalSystemOfUnits.Unit.Name.gram.prefixed(.milli)
            #expect(milligram.symbol == "mg")
            #expect(try milligram.conversion(to: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression).factor.radicand == BIPM.InternationalSystemOfUnits.Prefix.micro.factor)
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.prefix) { try BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.prefixed(.micro) }
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.prefix) { try centimetre.prefixed(.milli) }
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.prefix) { try BIPM.InternationalSystemOfUnits.Unit.one.prefixed(.kilo) }
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.prefix) { try metre.raised(to: 2).prefixed(.centi) }
            #expect(!centimetre.isCoherent)
            #expect(BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression.isCoherent)
        }

        @Test func `Celsius coordinates and intervals have distinct laws`() throws {
            #expect(try BIPM.InternationalSystemOfUnits.Celsius.toKelvin(0) == Rational(numerator: 27315, denominator: 100))
            for value: Rational in [-100, 0, 37, 100] {
                #expect(BIPM.InternationalSystemOfUnits.Celsius.fromKelvin(BIPM.InternationalSystemOfUnits.Celsius.toKelvin(value)) == value)
            }
            let celsius = BIPM.InternationalSystemOfUnits.Unit.Name.degreeCelsius.expression
            let kelvin = BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.affine) { try celsius.conversion(to: kelvin) }
            #expect(try celsius.intervalConversion(to: kelvin).applying(to: 10) == 10)
            #expect(!celsius.isCoherent)
            let interval = try BIPM.InternationalSystemOfUnits.Value(10, quantity: .temperatureInterval, unit: celsius)
            #expect(try interval.converted(to: kelvin).numericalValue == 10)
        }

        @Test func `quantity descriptors reject dimensionally equal semantic substitutions`() throws {
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.frequency.accepts(BIPM.InternationalSystemOfUnits.Unit.Name.becquerel.expression))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.activity.accepts(BIPM.InternationalSystemOfUnits.Unit.Name.hertz.expression))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.torque.accepts(BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.absorbedDose.accepts(BIPM.InternationalSystemOfUnits.Unit.Name.sievert.expression))
            #expect(!BIPM.InternationalSystemOfUnits.Quantity.doseEquivalent.accepts(BIPM.InternationalSystemOfUnits.Unit.Name.gray.expression))
            for quantity in BIPM.InternationalSystemOfUnits.Quantity.brochure { #expect(quantity.accepts(quantity.unit)) }
            let energy = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .energy)
            let torque = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .torque)
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.quantity) { try energy.adding(torque) }
            let kilometre = try BIPM.InternationalSystemOfUnits.Unit.Name.metre.prefixed(.kilo)
            let distance = try BIPM.InternationalSystemOfUnits.Value(3, quantity: .length, unit: kilometre)
            let metres = try BIPM.InternationalSystemOfUnits.Value(20, quantity: .length)
            #expect(try distance.adding(metres).converted(to: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression).numericalValue == 3020)
            let duration = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .time)
            #expect(try distance.divided(by: duration, as: .speed).converted(to: BIPM.InternationalSystemOfUnits.Quantity.speed.unit).numericalValue == 1500)
        }
    }
}

extension `BIPM.InternationalSystemOfUnits Tests` {
    @Suite struct `BIPM.InternationalSystemOfUnits names and symbols` {
        @Test func `the defining constants carry the names and symbols of table one`() {
            let expected: [(BIPM.InternationalSystemOfUnits.Constant, String, String)] = [
                (.caesiumFrequency, "ΔνCs", "unperturbed ground-state hyperfine transition frequency of the caesium 133 atom"),
                (.speedOfLight, "c", "speed of light in vacuum"), (.planck, "h", "Planck constant"),
                (.elementaryCharge, "e", "elementary charge"), (.boltzmann, "k", "Boltzmann constant"),
                (.avogadro, "NA", "Avogadro constant"),
                (.luminousEfficacy, "Kcd", "luminous efficacy of monochromatic radiation of frequency 540 × 10¹² Hz"),
            ]
            #expect(expected.map(\.0) == BIPM.InternationalSystemOfUnits.Constant.allCases)
            for (constant, symbol, name) in expected {
                #expect(constant.symbol == symbol)
                #expect(constant.name == name)
            }
        }

        @Test func `a dimension is a product of powers of the base symbols of table three`() {
            #expect(BIPM.InternationalSystemOfUnits.Base.allCases.map(\.symbol) == ["T", "L", "M", "I", "Θ", "N", "J"])
            let length = BIPM.InternationalSystemOfUnits.Dimension([.length: 1])
            let time = BIPM.InternationalSystemOfUnits.Dimension([.time: 1])
            #expect((length / time).symbol == "T^(-1) L")
            #expect((length / time) * time == length)
            #expect((length / length).symbol == "1")
        }

        @Test func `a prefix name is joined to the unit name without a space`() throws {
            func names(_ unit: BIPM.InternationalSystemOfUnits.Unit) -> [String] { unit.factors.keys.map(\.name) }
            #expect(names(try BIPM.InternationalSystemOfUnits.Unit.Name.metre.prefixed(.kilo)) == ["kilometre"])
            #expect(names(try BIPM.InternationalSystemOfUnits.Brochure.Unit.litre.expression.prefixed(.hecto)) == ["hectolitre"])
            #expect(names(BIPM.InternationalSystemOfUnits.Unit.Name.degreeCelsius.expression) == ["degree Celsius"])
            for unit in BIPM.InternationalSystemOfUnits.Unit.Name.allCases where unit != .degreeCelsius { #expect(unit.name == unit.rawValue) }
        }

        @Test func `the brochure's units are named as in table eight`() {
            let spelled: [BIPM.InternationalSystemOfUnits.Brochure.Unit: String] = [
                .arcminute: "minute", .arcsecond: "second", .astronomicalUnit: "astronomical unit", .nauticalMile: "nautical mile",
                .atmosphere: "standard atmosphere", .enzymeUnit: "unit",
            ]
            for unit in BIPM.InternationalSystemOfUnits.Brochure.Unit.allCases { #expect(unit.name == spelled[unit] ?? unit.rawValue) }
            #expect(BIPM.InternationalSystemOfUnits.Brochure.Ratio.percent.symbol == "%")
            #expect(BIPM.InternationalSystemOfUnits.Brochure.Ratio.partsPerMillion.symbol == "ppm")
        }
    }

    @Suite struct `BIPM.InternationalSystemOfUnits value arithmetic` {
        @Test func `values that differ only in their unit are equal and hash alike`() throws {
            let kilometre = try BIPM.InternationalSystemOfUnits.Unit.Name.metre.prefixed(.kilo)
            let far = try BIPM.InternationalSystemOfUnits.Value(1, quantity: .length, unit: kilometre)
            let same = try BIPM.InternationalSystemOfUnits.Value(1000, quantity: .length)
            #expect(far == same && far.hashValue == same.hashValue)
            #expect(try far != BIPM.InternationalSystemOfUnits.Value(1001, quantity: .length))
            let degree = BIPM.InternationalSystemOfUnits.Brochure.Unit.degree.expression
            let turned = try BIPM.InternationalSystemOfUnits.Value(180, quantity: .planeAngle, unit: degree)
            #expect(try turned != BIPM.InternationalSystemOfUnits.Value(1, quantity: .planeAngle))
            #expect(try abs(turned.approximation(in: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression) - Double.pi) < 1e-14)
        }

        @Test func `values in a unit without an exact conversion are equal when unit and number are`() throws {
            let dalton = BIPM.InternationalSystemOfUnits.Brochure.Unit.dalton.expression
            let two = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .mass, unit: dalton)
            let again = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .mass, unit: dalton)
            #expect(two == again && two.hashValue == again.hashValue)
            #expect(try two != BIPM.InternationalSystemOfUnits.Value(3, quantity: .mass, unit: dalton))
            #expect(try two != BIPM.InternationalSystemOfUnits.Value(2, quantity: .mass))
        }

        @Test func `a difference is in the first unit, and between temperatures it is an interval`() throws {
            let kilometre = try BIPM.InternationalSystemOfUnits.Unit.Name.metre.prefixed(.kilo)
            let far = try BIPM.InternationalSystemOfUnits.Value(3, quantity: .length, unit: kilometre)
            let near = try BIPM.InternationalSystemOfUnits.Value(500, quantity: .length)
            #expect(try far.subtracting(near).numericalValue == Rational(numerator: 5, denominator: 2))
            let celsius = BIPM.InternationalSystemOfUnits.Unit.Name.degreeCelsius.expression
            let warm = try BIPM.InternationalSystemOfUnits.Value(37, quantity: .celsiusTemperature, unit: celsius)
            let cold = try BIPM.InternationalSystemOfUnits.Value(-3, quantity: .celsiusTemperature, unit: celsius)
            let interval = try warm.subtracting(cold)
            #expect(interval.quantity == .temperatureInterval && interval.numericalValue == 40)
            #expect(try interval.approximation(in: BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression) == 40)
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.quantity) { try far.subtracting(warm) }
        }

        @Test func `a product has the product of the units, and a Celsius temperature is refused`() throws {
            let force = try BIPM.InternationalSystemOfUnits.Value(3, quantity: .force)
            let way = try BIPM.InternationalSystemOfUnits.Value(2, quantity: .length)
            #expect(try force.multiplied(by: way, as: .energy) == BIPM.InternationalSystemOfUnits.Value(6, quantity: .energy))
            let warm = try BIPM.InternationalSystemOfUnits.Value(1, quantity: .celsiusTemperature)
            #expect(throws: BIPM.InternationalSystemOfUnits.Error.affine) { try warm.multiplied(by: way, as: .length) }
        }
    }
}
