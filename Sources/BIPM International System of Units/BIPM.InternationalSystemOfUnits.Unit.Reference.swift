extension BIPM.InternationalSystemOfUnits.Unit {
    public enum Reference: Hashable, Sendable {
        case si(BIPM.InternationalSystemOfUnits.Unit.Name)
        case brochure(BIPM.InternationalSystemOfUnits.Brochure.Unit)
    }
}

extension BIPM.InternationalSystemOfUnits.Unit.Reference {
    public var name: String {
        switch self {
        case .si(let unit): unit.name
        case .brochure(let unit): unit.name
        }
    }

    public var symbols: [String] {
        switch self {
        case .si(let unit): [unit.symbol]
        case .brochure(let unit): unit.symbols
        }
    }

    public var dimension: BIPM.InternationalSystemOfUnits.Dimension {
        switch self {
        case .si(let unit): unit.dimension
        case .brochure(let unit): unit.dimension
        }
    }
}
