public import IETF_RFC_8259

extension JSONRPC {
    public struct Error: Swift::Error, Hashable {
        public var code: JSONRPC.Error.Code
        public var message: String
        public var data: IETF.RFC.`8259`.Value?

        public init(code: JSONRPC.Error.Code, message: String, data: IETF.RFC.`8259`.Value? = nil) {
            self.code = code
            self.message = message
            self.data = data
        }
    }
}

extension JSONRPC.Error {
    public init?(_ value: IETF.RFC.`8259`.Value) {
        guard let code = value["code"]?.number?.int, let message = value["message"]?.string else { return nil }
        self.init(code: JSONRPC.Error.Code(rawValue: code), message: message, data: value["data"])
    }

    public var value: IETF.RFC.`8259`.Value {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        members.reserveCapacity(3)
        members.append(("code", code.value))
        members.append(("message", .string(message)))
        if let data { members.append(("data", data)) }
        return .object(IETF.RFC.`8259`.Object(members))
    }
}
