extension BIPM.InternationalSystemOfUnits.Brochure.Unit {
    public var admission: String? {
        switch self {
        case .litre: "16th CGPM, 1979 Resolution 6: admitted for general use with BIPM.InternationalSystemOfUnits"
        case .curie: "12th CGPM, 1964 Resolution 7: retained outside BIPM.InternationalSystemOfUnits"
        default: nil
        }
    }
}
