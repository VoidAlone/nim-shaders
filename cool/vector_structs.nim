type Vec2 = ref object
    x : float
    y : float

type Vec3 = object
    x : float
    y : float
    z : float

type Vec4 = object
    x : float
    y : float
    z : float
    w : float

# if isMainModule:
#     var v2 = Vec2.init(1.0, 2.0)
