internal import IETF_RFC_8259

extension JSONRPC.Error {
    public struct Code: RawRepresentable, Sendable, Hashable {
        public var rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension JSONRPC.Error.Code {
    public static let parseError = Self(rawValue: -32700)
    public static let invalidRequest = Self(rawValue: -32600)
    public static let methodNotFound = Self(rawValue: -32601)
    public static let invalidParams = Self(rawValue: -32602)
    public static let internalError = Self(rawValue: -32603)

    public var isServerError: Bool { (-32099)...(-32000) ~= rawValue }
}

extension JSONRPC.Error.Code {
    internal var value: IETF.RFC.`8259`.Value {
        .number(IETF.RFC.`8259`.Number(self.rawValue))
    }
}
