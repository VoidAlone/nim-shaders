
# type
#     Vec[N: static[int]] = object
#         axes: array[N, float]
#
# proc `[]`*[N: static[int]](v: Vec[N], i: int): float =
#     return v.axes[i]
#
# # possibly rework this to take ambiguous values and convert
# proc `[]=`*[N: static[int]](v: Vec[N], i: int, val: float): float =
#     return v.axes[i] = val

    #
    # for i in 0..<n:
    #     members.add(
    #         nnkIdentDefs.newTree( 
    #             ident(components[i]),   # identifer for component eg x, y, z
    #             ident("float"),
    #             newEmptyNode()          # default state
    #         )
    #     )
    #
    # let objTy = 
    #     nnkObjectTy.newTree(
    #         newEmptyNode(),             # no inheritance
    #         newEmptyNode(),             # no pragmas
    #         nnkRecList.newTree(members) # inserts data members
    #     )
    #
    # result = nnkTypeSection.newTree(
    #     nnkTypeDef.newTree(
    #         name,                   # name of the new type
    #         newEmptyNode(),
    #         objTy,                  # the object ast we built above
    #     )
    # )

# macro defineVecOperators(name: typed): untyped =
#     result = newStmtList()
#     let ops = ["+", "-", "*", "/"]
#
#     for op in ops:
#         result.add(quote do:
#             proc `op`(a, b: `name`): `name`=
#                 var r: `name`
#                 for i in 0..<len(a.data):
#                     r.data[i] = a.data[i] `op` b.data[i]
#                 return r
#         )
