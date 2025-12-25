import std/[strformat, math]

proc main() = 
    let file_name : string = "./output.ppm"
    let width     : int = 16*60
    let height    : int = 9*60
    let file = open(file_name, fmWrite)
    writeLine(file, "P6")
    writeLine(file, &"{width} {height}")
    writeLine(file, "255")

    for y in countup(0, height-1):
        for x in countup(0, width-1):
            if ((x div 60 + y div 60) mod 2) == 1:
                discard writeChars(file, ['\xFF', '\x00', '\x00'], 0, 3)
            else:
                discard writeChars(file, ['\x00', '\x00', '\x00'], 0, 3)

    file.close()
    echo &"Generated {file_name}"

if isMainModule:
    main()
