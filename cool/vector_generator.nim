import macros

macro defineVectors(dim: untyped): untyped =
    dim.expectKind nnkIntLit
    let n = dim.intVal
    if n notin 2..4:
        error("dimension must be in range 2..4", dim)

    let components  = ["x", "y", "z", "w"] 
    let name        = ident("Vec" & $n)
    var tupleTy     = newTree(nnkTupleTy)

    for i in 0..<n:
        tupleTy.add(newIdentDefs(ident(components[i]), ident("float"), newEmptyNode()))

    result = newTree(nnkTypeSection, newTree(nnkTypeDef, name, newEmptyNode(), tupleTy))

macro defineVecOps(dim: untyped): untyped =
    let operators   = ["+", "-"]
    let un_sub      = "-"
    let abs         = "abs"
    let dot         = "dot"
    let len         = "len"

    result = newStmtList()
    
    for op in operators:
        result.add

if isMainModule:
    defineVectors(2)
    var v2 : Vec2 = (x:1.0, y:2.0)
    echo typeof(v2)
