# Parse command-line options
proc parseOptions {} {
    global argv
    array set options {}

    set i 0
    while {$i < [llength $argv]} {
        set arg [lindex $argv $i]
        if {[string equal $arg "-l"] || [string equal $arg "--length"]} {
            set options(length) [lindex $argv [incr i]]
			# puts "Length set to $options(length)"
        } elseif {[string equal $arg "-w"] || [string equal $arg "--width"]} {
            set options(width) [lindex $argv [incr i]]
			# puts "Width set to $options(width)"
        } else {
            puts "Unknown option: $arg"
            usage
            exit 1
        }
        incr i
    }

    return [array get options]
}

# Calculate area and perimeter
proc calculateRectangle {length width} {
    set area [expr {$length * $width}]
    set perimeter [expr {2 * ($length + $width)}]

    return [list $area $perimeter]
}

# Display usage information
proc usage {} {
    puts "Usage: tclsh rectangle.tcl <options>"
    puts "Options:"
    puts "  -l, --length    Specify the length of the rectangle"
    puts "  -w, --width     Specify the width of the rectangle"
}

# Main script execution
proc main {} {
    # Parse command-line options
	array set options {}
    array set options [parseOptions]

    # Check if required options are provided
    if {[info exists options(length)] && [info exists options(width)]} {
        set length $options(length)
        set width $options(width)

        # Calculate area and perimeter
        set result [calculateRectangle $length $width]
        set area [format "%.2f" [lindex $result 0]]
        set perimeter [format "%.2f" [lindex $result 1]]

        # Display results
        puts "Rectangle Dimensions:"
        puts "  Length: $length"
        puts "  Width: $width"
        puts ""
        puts "Area: $area"
        puts "Perimeter: $perimeter"
    } else {
        usage
        exit 1
    }
}

# Execute the main script
main
