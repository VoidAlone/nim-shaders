import macros
import std/sequtils

macro defineVectors(dim: untyped): untyped =
    dim.expectKind nnkIntLit
    let n = dim.intVal
    if n notin 2..4:
        error("dimension must be in range 2..4", dim)

    let components  = ["x", "y", "z", "w"] 
    let name        = ident("Vec" & $n)
    var members     = newNimNode(nnkRecList)

    for i in 0..<n:
        members.add(newIdentDefs(ident(components[i]), ident("float"), newEmptyNode()))

    echo repr(members)

    result = quote do:
        type `name` = tuple
            `members`

if isMainModule:
    defineVectors(4)
