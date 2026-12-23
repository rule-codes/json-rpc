import IETF_RFC_8259
import JSON_RPC
import Testing

@Suite
struct `JSONRPC Tests` {

    @Test
    func `a request with an id reads its method, params and id`() throws {
        let request = try JSONRPC.Request([
            "jsonrpc": "2.0", "id": 1, "method": "subtract", "params": [42, 23],
        ])
        #expect(request.method == "subtract")
        #expect(request.params == .byPosition(IETF.RFC.`8259`.Array([42, 23])))
        #expect(request.id == .number(IETF.RFC.`8259`.Number(1)))
        #expect(!request.isNotification)
    }

    @Test
    func `a request without an id is a notification, a null id is not`() throws {
        #expect(try JSONRPC.Request(["jsonrpc": "2.0", "method": "update"]).isNotification)
        #expect(
            try JSONRPC.Request(["jsonrpc": "2.0", "method": "update", "id": nil]).id == .null
        )
    }

    @Test(arguments: [
        IETF.RFC.`8259`.Value(arrayLiteral: 1, 2),
        ["jsonrpc": "2.0", "id": 1],
        ["jsonrpc": "1.0", "id": 1, "method": "m"],
        ["jsonrpc": "2.0", "id": 1, "method": 1],
        ["jsonrpc": "2.0", "id": 1, "method": "m", "params": "bar"],
        ["jsonrpc": "2.0", "id": [1], "method": "m"],
    ])
    func `malformed requests are invalid requests`(value: IETF.RFC.`8259`.Value) {
        #expect(throws: JSONRPC.Error(code: .invalidRequest, message: "Invalid Request")) {
            try JSONRPC.Request(value)
        }
    }

    @Test
    func `a request round-trips through its value`() throws {
        let request = JSONRPC.Request(method: "sum", params: .byName(["a": 1]), id: .string("x"))
        #expect(try JSONRPC.Request(request.value) == request)
    }

    @Test
    func `a request with positional params round-trips through its value`() throws {
        let request = JSONRPC.Request(
            method: "subtract",
            params: .byPosition(IETF.RFC.`8259`.Array([42, 23])),
            id: .number(IETF.RFC.`8259`.Number(1))
        )
        #expect(request.value == ["jsonrpc": "2.0", "method": "subtract", "params": [42, 23], "id": 1])
        #expect(try JSONRPC.Request(request.value) == request)
    }

    @Test(arguments: [IETF.RFC.`8259`.Value.null, "bar", 1, true])
    func `params that are neither an array nor an object are not parameters`(value: IETF.RFC.`8259`.Value) {
        #expect(JSONRPC.Parameters(value) == nil)
    }

    @Test
    func `a success response carries the result`() {
        let response = JSONRPC.Response(id: .string("x"), result: .success(19))
        #expect(response.value == ["jsonrpc": "2.0", "id": "x", "result": 19])
    }

    @Test
    func `an error response carries code, message and data`() {
        let error = JSONRPC.Error(code: .methodNotFound, message: "Method not found", data: "foo")
        let response = JSONRPC.Response(id: .null, result: .failure(error))
        #expect(
            response.value == [
                "jsonrpc": "2.0", "id": nil,
                "error": ["code": -32601, "message": "Method not found", "data": "foo"],
            ]
        )
    }

    @Test
    func `the predefined codes match the specification`() {
        #expect(
            [
                JSONRPC.Error.Code.parseError, .invalidRequest, .methodNotFound, .invalidParams,
                .internalError,
            ].map(\.rawValue) == [-32700, -32600, -32601, -32602, -32603]
        )
        #expect(JSONRPC.Error.Code(rawValue: -32050).isServerError)
        #expect(!JSONRPC.Error.Code.internalError.isServerError)
    }

    @Test
    func `a response with a result or an error round-trips through its value`() throws {
        let success = JSONRPC.Response(id: .number(IETF.RFC.`8259`.Number(1)), result: .success(["a": 1]))
        let failure = JSONRPC.Response(
            id: .null,
            result: .failure(JSONRPC.Error(code: .parseError, message: "Parse error", data: "x"))
        )
        #expect(try JSONRPC.Response(success.value) == success)
        #expect(try JSONRPC.Response(failure.value) == failure)
    }

    @Test(arguments: [
        IETF.RFC.`8259`.Value(arrayLiteral: 1),
        ["jsonrpc": "2.0", "result": 1],
        ["jsonrpc": "1.0", "id": 1, "result": 1],
        ["jsonrpc": "2.0", "id": 1],
        ["jsonrpc": "2.0", "id": 1, "result": 1, "error": ["code": 1, "message": "m"]],
        ["jsonrpc": "2.0", "id": 1, "error": ["message": "m"]],
    ])
    func `malformed responses are refused`(value: IETF.RFC.`8259`.Value) {
        #expect(throws: JSONRPC.Error(code: .invalidRequest, message: "Invalid Response")) {
            try JSONRPC.Response(value)
        }
    }
}
