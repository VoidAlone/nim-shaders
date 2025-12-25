import std/[strformat, math]

proc main() = 
    let width     : int = 16*60
    let height    : int = 9*60

    # generate file names dynamically and iteratively print to those files
    # using i, generate the file names, and also create offsets
    for i in countup(0, 60-1):
        let file_name   : string = &"../output/checkers-{i:02}.ppm"
        let file        : File   = open(file_name, fmWrite)

        writeLine(file, "P6")
        writeLine(file, &"{width} {height}")
        writeLine(file, "255")

        #y is rows, x is columns ie pixels per row
        for y in countup(0, height-1):
            for x in countup(0, width-1):
                vec2 p = (FC.xy*2.-r)/r.y,l,i,v=p*(l+=4.-4.*abs(.7-dot(p,p)));
                for(;i.y++<8.;o+=(sin(v.xyyx)+1.)*abs(v.x-v.y))
                    v+=cos(v.yx*i.y+i+t)/i.y+.7;
                o=tanh(5.*exp(l.x-4.-p.y*vec4(-1,1,2,0))/o);

        file.close()
        echo &"Generated {file_name}"

if isMainModule:
    main()
