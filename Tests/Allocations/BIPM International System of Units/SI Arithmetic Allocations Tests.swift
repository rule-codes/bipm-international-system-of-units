#if (os(macOS) || os(Linux)) && !DEBUG
    import BIPM_International_System_of_Units
    import Benchmark
    import Rational
    import Testing

    extension Allocations {

        static let kelvin: Rational = 300
        static let square: Rational = 2
        static let force = BIPM.InternationalSystemOfUnits.Unit.Name.newton.dimension
        static let time = BIPM.InternationalSystemOfUnits.Unit.Name.second.dimension
        static let newton = BIPM.InternationalSystemOfUnits.Unit.Name.newton.expression
        static let metre = BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression
        static let second = BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
        static let radian = BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression
        static let hour = BIPM.InternationalSystemOfUnits.Brochure.Unit.hour.expression

        @Test
        func `a logarithmic conversion divides two Rational multipliers`() {
            Self.record("BIPM.InternationalSystemOfUnits.Brochure.Logarithm.conversion(to:)", expected: 20) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try BIPM.InternationalSystemOfUnits.Brochure.Logarithm.decibel.conversion(to: .bel))
                } catch {}
            }
        }

        @Test
        func `a Celsius value from kelvin subtracts two Rational values`() {
            Self.record("BIPM.InternationalSystemOfUnits.Celsius.fromKelvin(_:)", expected: 18) {
                Benchmark.consume(BIPM.InternationalSystemOfUnits.Celsius.fromKelvin(Self.kelvin))
            }
        }

        @Test
        func `a kelvin value from Celsius adds two Rational values`() {
            Self.record("BIPM.InternationalSystemOfUnits.Celsius.toKelvin(_:)", expected: 16) {
                Benchmark.consume(BIPM.InternationalSystemOfUnits.Celsius.toKelvin(Self.kelvin))
            }
        }

        @Test
        func `a dimension quotient builds a dictionary of Rational exponents`() {
            Self.record("BIPM.InternationalSystemOfUnits.Dimension./(_:_:)", expected: 32) {
                Benchmark.consume(Self.force / Self.time)
            }
        }

        @Test
        func `a raised dimension builds a dictionary of Rational exponents`() {
            Self.record("BIPM.InternationalSystemOfUnits.Dimension.raised(to:)", expected: 37) {
                Benchmark.consume(Self.force.raised(to: Self.square))
            }
        }

        @Test
        func `an absent dimension exponent is a new Rational zero`() {
            Self.record("BIPM.InternationalSystemOfUnits.Dimension.subscript(_:)", expected: 1) {
                Benchmark.consume(Self.force[.luminousIntensity])
            }
        }

        @Test
        func `a dimension symbol joins the symbol of each base`() {
            Self.record("BIPM.InternationalSystemOfUnits.Dimension.symbol", expected: 20) {
                Benchmark.consume(Self.force.symbol)
            }
        }

        @Test
        func `a unit quotient builds a dictionary of Rational powers`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit./(_:_:)", expected: 36) {
                Benchmark.consume(Self.metre / Self.second)
            }
        }

        @Test
        func `a prefixed unit name builds a unit of one factor`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.Name.prefixed(_:)", expected: 10) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try BIPM.InternationalSystemOfUnits.Unit.Name.gram.prefixed(.milli))
                } catch {}
            }
        }

        @Test
        func `the angular powers of a unit sum Rational values`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.angular", expected: 15) {
                Benchmark.consume(Self.radian.angular)
            }
        }

        @Test
        func `a coherent unit multiplies the base units by Rational powers`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.coherent", expected: 174) {
                Benchmark.consume(Self.newton.coherent)
            }
        }

        @Test
        func `a unit conversion reduces the quotient to a radical factor`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.conversion(to:)", expected: 356) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try Self.hour.conversion(to: Self.second))
                } catch {}
            }
        }

        @Test
        func `an interval conversion reduces the quotient to a radical factor`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.intervalConversion(to:)", expected: 356) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try Self.hour.intervalConversion(to: Self.second))
                } catch {}
            }
        }

        @Test
        func `a parsed unit symbol builds its factors`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.init(symbol:scope:)", expected: 46) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try BIPM.InternationalSystemOfUnits.Unit(symbol: "m/s"))
                } catch {}
            }
        }

        @Test
        func `a coherence check converts the unit to its coherent unit`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.isCoherent", expected: 54) {
                Benchmark.consume(Self.newton.isCoherent)
            }
        }

        @Test
        func `a definition unit holds one dictionary of Rational powers`() {
            let definition = BIPM.InternationalSystemOfUnits.Base.time.definition
            Self.record("BIPM.InternationalSystemOfUnits.Definition.unit", expected: 1) {
                Benchmark.consume(definition.unit)
            }
        }

        @Test
        func `a raised unit holds one dictionary of Rational powers`() {
            Self.record("BIPM.InternationalSystemOfUnits.Unit.raised(to: Rational)", expected: 1) {
                Benchmark.consume(Self.metre.raised(to: Self.square))
            }
        }

        @Test
        func `a value checks its unit against the quantity`() {
            Self.record("BIPM.InternationalSystemOfUnits.Value.init(_:quantity:unit:)", expected: 25) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try BIPM.InternationalSystemOfUnits.Value(Self.kelvin, quantity: .length, unit: Self.metre))
                } catch {}
            }
        }

        @Test
        func `a product of values holds one dictionary of Rational powers`() throws {
            let length = try BIPM.InternationalSystemOfUnits.Value(Self.kelvin, quantity: .length)
            Self.record("BIPM.InternationalSystemOfUnits.Value.multiplied(by:as:)", expected: 1) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try length.multiplied(by: length, as: .area))
                } catch {}
            }
        }

        @Test
        func `a quotient of values holds one dictionary of Rational powers`() throws {
            let length = try BIPM.InternationalSystemOfUnits.Value(Self.kelvin, quantity: .length)
            let duration = try BIPM.InternationalSystemOfUnits.Value(Self.square, quantity: .time)
            Self.record("BIPM.InternationalSystemOfUnits.Value.divided(by:as:)", expected: 1) {
                do throws(BIPM.InternationalSystemOfUnits.Error) {
                    Benchmark.consume(try length.divided(by: duration, as: .speed))
                } catch {}
            }
        }
    }
#endif
