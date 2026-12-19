public import IETF_RFC_8259

extension JSONRPC {
    public struct Request: Sendable, Hashable {
        public var method: String
        public var params: JSONRPC.Parameters?
        public var id: JSONRPC.ID?

        public init(method: String, params: JSONRPC.Parameters? = nil, id: JSONRPC.ID?) {
            self.method = method
            self.params = params
            self.id = id
        }
    }
}

extension JSONRPC.Request {
    public init(_ value: IETF.RFC.`8259`.Value) throws(JSONRPC.Error) {
        guard let object = value.object,
            object["jsonrpc"]?.string == JSONRPC.version,
            let method = object["method"]?.string
        else { throw JSONRPC.Error(code: .invalidRequest, message: "Invalid Request") }
        var params: JSONRPC.Parameters?
        if let member = object["params"] {
            guard let parsed = JSONRPC.Parameters(member) else {
                throw JSONRPC.Error(code: .invalidRequest, message: "Invalid Request")
            }
            params = parsed
        }
        var id: JSONRPC.ID?
        if let member = object["id"] {
            guard let parsed = JSONRPC.ID(member) else {
                throw JSONRPC.Error(code: .invalidRequest, message: "Invalid Request")
            }
            id = parsed
        }
        self.init(method: method, params: params, id: id)
    }

    public var isNotification: Bool { id == nil }

    public var value: IETF.RFC.`8259`.Value {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        members.reserveCapacity(4)
        members.append(("jsonrpc", .string(JSONRPC.version)))
        members.append(("method", .string(method)))
        if let params { members.append(("params", params.value)) }
        if let id { members.append(("id", id.value)) }
        return .object(IETF.RFC.`8259`.Object(members))
    }
}
