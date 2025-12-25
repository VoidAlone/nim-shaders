import std/[strformat, math]

proc main() = 
    let width     : int = 16*60
    let height    : int = 9*60

    # generate file names dynamically and iteratively print to those files
    # using i, generate the file names, and also create offsets
    for i in countup(0, 60-1):
        let file_name   : string = &"./output/checkers-{i:02}.ppm"
        let file        : File   = open(file_name, fmWrite)

        writeLine(file, "P6")
        writeLine(file, &"{width} {height}")
        writeLine(file, "255")

        #y is rows, x is columns ie pixels per row
        for y in countup(0, height-1):
            for x in countup(0, width-1):
                if (((x + i) div 60 + (y + i) div 60) mod 2) == 1:
                    discard writeChars(file, ['\xFF', '\x00', '\x00'], 0, 3)
                else:
                    discard writeChars(file, ['\x00', '\x00', '\x00'], 0, 3)

        file.close()
        echo &"Generated {file_name}"

if isMainModule:
    main()
