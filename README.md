# json-rpc

Use this package when you need to read a JSON-RPC 2.0 request or build a JSON-RPC 2.0 response, working on parsed JSON as IETF.RFC.8259.Value.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/json-rpc", branch: "main")`
- `.product(name: "JSON RPC", package: "json-rpc")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `JSON RPC` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### JSON_RPC

- `JSONRPC` (enum)
- `JSONRPC.Error` (struct)
- `JSONRPC.Error.Code` (struct)
- `JSONRPC.ID` (enum)
- `JSONRPC.Parameters` (enum)
- `JSONRPC.Request` (struct)
- `JSONRPC.Response` (struct)
