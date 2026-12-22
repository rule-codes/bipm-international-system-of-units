extension BIPM.InternationalSystemOfUnits {
    public enum Notation {}
}

extension BIPM.InternationalSystemOfUnits.Notation {
    public static func decimal(_ text: String, marker: Marker = .point) throws(BIPM.InternationalSystemOfUnits.Error) -> String {
        var body = Substring(text)
        if body.first == "-" || body.first == "+" { body = body.dropFirst() }
        guard !body.isEmpty else { throw .syntax }
        let separator = Character(marker.rawValue)
        var markers = 0
        var digits = 0
        for character in body {
            if character == separator {
                guard digits > 0, markers == 0 else { throw .syntax }
                markers += 1
                digits = 0
            } else {
                guard character.isASCII, character.isNumber else { throw .syntax }
                digits += 1
            }
        }
        guard digits > 0 else { throw .syntax }
        return text
    }
}
