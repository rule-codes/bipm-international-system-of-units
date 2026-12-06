extension BIPM.InternationalSystemOfUnits.Quantity {
    public static let time = Self(name: "time", unit: BIPM.InternationalSystemOfUnits.Unit.Name.second.expression)
    public static let length = Self(name: "length", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression)
    public static let mass = Self(name: "mass", unit: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression)
    public static let electricCurrent = Self(name: "electric current", unit: BIPM.InternationalSystemOfUnits.Unit.Name.ampere.expression)
    public static let thermodynamicTemperature = Self(name: "thermodynamic temperature", unit: BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression)
    public static let amountOfSubstance = Self(name: "amount of substance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression)
    public static let luminousIntensity = Self(name: "luminous intensity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.candela.expression)
    public static let planeAngle = Self(name: "plane angle", unit: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression)
    public static let phaseAngle = Self(name: "phase angle", unit: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression)
    public static let solidAngle = Self(name: "solid angle", unit: BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression)
    public static let frequency = Self(name: "frequency", unit: BIPM.InternationalSystemOfUnits.Unit.Name.hertz.expression)
    public static let force = Self(name: "force", unit: BIPM.InternationalSystemOfUnits.Unit.Name.newton.expression)
    public static let pressure = Self(name: "pressure", unit: BIPM.InternationalSystemOfUnits.Unit.Name.pascal.expression)
    public static let stress = Self(name: "stress", unit: BIPM.InternationalSystemOfUnits.Unit.Name.pascal.expression)
    public static let energy = Self(name: "energy", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression)
    public static let work = Self(name: "work", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression)
    public static let heat = Self(name: "amount of heat", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression)
    public static let power = Self(name: "power", unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression)
    public static let radiantFlux = Self(name: "radiant flux", unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression)
    public static let electricCharge = Self(name: "electric charge", unit: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression)
    public static let potentialDifference = Self(name: "electric potential difference", unit: BIPM.InternationalSystemOfUnits.Unit.Name.volt.expression)
    public static let capacitance = Self(name: "capacitance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.farad.expression)
    public static let resistance = Self(name: "electric resistance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.ohm.expression)
    public static let conductance = Self(name: "electric conductance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.siemens.expression)
    public static let magneticFlux = Self(name: "magnetic flux", unit: BIPM.InternationalSystemOfUnits.Unit.Name.weber.expression)
    public static let magneticFluxDensity = Self(name: "magnetic flux density", unit: BIPM.InternationalSystemOfUnits.Unit.Name.tesla.expression)
    public static let inductance = Self(name: "inductance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.henry.expression)
    public static let celsiusTemperature = Self(name: "Celsius temperature", unit: BIPM.InternationalSystemOfUnits.Unit.Name.degreeCelsius.expression)
    public static let temperatureInterval = Self(name: "temperature interval", unit: BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression)
    public static let luminousFlux = Self(name: "luminous flux", unit: BIPM.InternationalSystemOfUnits.Unit.Name.lumen.expression)
    public static let illuminance = Self(name: "illuminance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.lux.expression)
    public static let activity = Self(name: "activity referred to a radionuclide", unit: BIPM.InternationalSystemOfUnits.Unit.Name.becquerel.expression)
    public static let absorbedDose = Self(name: "absorbed dose", unit: BIPM.InternationalSystemOfUnits.Unit.Name.gray.expression)
    public static let kerma = Self(name: "kerma", unit: BIPM.InternationalSystemOfUnits.Unit.Name.gray.expression)
    public static let doseEquivalent = Self(name: "dose equivalent", unit: BIPM.InternationalSystemOfUnits.Unit.Name.sievert.expression)
    public static let catalyticActivity = Self(name: "catalytic activity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.katal.expression)
    public static let area = Self(name: "area", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2))
    public static let volume = Self(name: "volume", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3))
    public static let speed = Self(name: "speed", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression)
    public static let velocity = Self(name: "velocity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression)
    public static let acceleration = Self(
        name: "acceleration",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression.raised(to: 2)
    )
    public static let wavenumber = Self(name: "wavenumber", unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: -1))
    public static let density = Self(
        name: "mass density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let surfaceDensity = Self(
        name: "surface density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
    )
    public static let specificVolume = Self(
        name: "specific volume",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3) / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression
    )
    public static let currentDensity = Self(
        name: "current density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.ampere.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
    )
    public static let magneticFieldStrength = Self(
        name: "magnetic field strength",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.ampere.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression
    )
    public static let amountConcentration = Self(
        name: "amount-of-substance concentration",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let massConcentration = Self(
        name: "mass concentration",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let luminance = Self(name: "luminance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.candela.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2))
    public static let dynamicViscosity = Self(
        name: "dynamic viscosity",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.pascal.expression * BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
    )
    public static let torque = Self(name: "moment of force, torque", unit: BIPM.InternationalSystemOfUnits.Unit.Name.newton.expression * BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression)
    public static let surfaceTension = Self(name: "surface tension", unit: BIPM.InternationalSystemOfUnits.Unit.Name.newton.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression)
    public static let angularVelocity = Self(name: "angular velocity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression)
    public static let angularFrequency = Self(
        name: "angular frequency",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression
    )
    public static let angularAcceleration = Self(
        name: "angular acceleration",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.radian.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression.raised(to: 2)
    )
    public static let heatFluxDensity = Self(
        name: "heat flux density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
    )
    public static let irradiance = Self(name: "irradiance", unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2))
    public static let heatCapacity = Self(name: "heat capacity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression)
    public static let entropy = Self(name: "entropy", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression)
    public static let specificHeatCapacity = Self(
        name: "specific heat capacity",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
    )
    public static let specificEntropy = Self(
        name: "specific entropy",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
    )
    public static let specificEnergy = Self(name: "specific energy", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression)
    public static let thermalConductivity = Self(
        name: "thermal conductivity",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
    )
    public static let energyDensity = Self(
        name: "energy density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let electricFieldStrength = Self(
        name: "electric field strength",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.volt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression
    )
    public static let chargeDensity = Self(
        name: "electric charge density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let surfaceChargeDensity = Self(
        name: "surface charge density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
    )
    public static let electricFluxDensity = Self(
        name: "electric flux density",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
    )
    public static let permittivity = Self(name: "permittivity", unit: BIPM.InternationalSystemOfUnits.Unit.Name.farad.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression)
    public static let permeability = Self(name: "permeability", unit: BIPM.InternationalSystemOfUnits.Unit.Name.henry.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression)
    public static let molarEnergy = Self(name: "molar energy", unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression)
    public static let molarEntropy = Self(
        name: "molar entropy",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
    )
    public static let molarHeatCapacity = Self(
        name: "molar heat capacity",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.joule.expression / BIPM.InternationalSystemOfUnits.Unit.Name.mole.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kelvin.expression
    )
    public static let exposure = Self(
        name: "exposure (x- and gamma-rays)",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.coulomb.expression / BIPM.InternationalSystemOfUnits.Unit.Name.kilogram.expression
    )
    public static let absorbedDoseRate = Self(name: "absorbed dose rate", unit: BIPM.InternationalSystemOfUnits.Unit.Name.gray.expression / BIPM.InternationalSystemOfUnits.Unit.Name.second.expression)
    public static let radiantIntensity = Self(
        name: "radiant intensity",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression
    )
    public static let radiance = Self(
        name: "radiance",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.watt.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 2)
            / BIPM.InternationalSystemOfUnits.Unit.Name.steradian.expression
    )
    public static let catalyticConcentration = Self(
        name: "catalytic activity concentration",
        unit: BIPM.InternationalSystemOfUnits.Unit.Name.katal.expression / BIPM.InternationalSystemOfUnits.Unit.Name.metre.expression.raised(to: 3)
    )
    public static let entityCount = Self(name: "number of specified entities", unit: BIPM.InternationalSystemOfUnits.Unit.one)
    public static let refractiveIndex = Self(name: "refractive index", unit: BIPM.InternationalSystemOfUnits.Unit.one)
    public static let relativePermittivity = Self(name: "relative permittivity", unit: BIPM.InternationalSystemOfUnits.Unit.one)
    public static let reactivePower = Self(name: "reactive power", unit: BIPM.InternationalSystemOfUnits.Unit.Name.volt.expression * BIPM.InternationalSystemOfUnits.Unit.Name.ampere.expression)
    public static let brochure: [Self] = [
        .time,
        .length,
        .mass,
        .electricCurrent,
        .thermodynamicTemperature,
        .amountOfSubstance,
        .luminousIntensity,
        .planeAngle,
        .phaseAngle,
        .solidAngle,
        .frequency,
        .force,
        .pressure,
        .stress,
        .energy,
        .work,
        .heat,
        .power,
        .radiantFlux,
        .electricCharge,
        .potentialDifference,
        .capacitance,
        .resistance,
        .conductance,
        .magneticFlux,
        .magneticFluxDensity,
        .inductance,
        .celsiusTemperature,
        .temperatureInterval,
        .luminousFlux,
        .illuminance,
        .activity,
        .absorbedDose,
        .kerma,
        .doseEquivalent,
        .catalyticActivity,
        .area,
        .volume,
        .speed,
        .velocity,
        .acceleration,
        .wavenumber,
        .density,
        .surfaceDensity,
        .specificVolume,
        .currentDensity,
        .magneticFieldStrength,
        .amountConcentration,
        .massConcentration,
        .luminance,
        .dynamicViscosity,
        .torque,
        .surfaceTension,
        .angularVelocity,
        .angularFrequency,
        .angularAcceleration,
        .heatFluxDensity,
        .irradiance,
        .heatCapacity,
        .entropy,
        .specificHeatCapacity,
        .specificEntropy,
        .specificEnergy,
        .thermalConductivity,
        .energyDensity,
        .electricFieldStrength,
        .chargeDensity,
        .surfaceChargeDensity,
        .electricFluxDensity,
        .permittivity,
        .permeability,
        .molarEnergy,
        .molarEntropy,
        .molarHeatCapacity,
        .exposure,
        .absorbedDoseRate,
        .radiantIntensity,
        .radiance,
        .catalyticConcentration,
        .entityCount,
        .refractiveIndex,
        .relativePermittivity,
        .reactivePower,
    ]
}
