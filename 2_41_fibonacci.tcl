proc fibonacci {n} {
    if {$n <= 0} {
        error "invalid input: n must be a positive integer."
    }

    set fibSeq [list]

    for {set i 1} {$i <= $n} {incr i} {
        if {$i == 1 || $i == 2} {
            lappend fibSeq 1
        } else {
            set a [lindex $fibSeq [expr {$i - 2}]]
            set b [lindex $fibSeq [expr {$i - 3}]]
            lappend fibSeq [expr {$a + $b}]
        }
    }

    return $fibSeq
}

# Example usage
set n 10
set result [fibonacci $n]
puts "Fibonacci sequence up to position $n:"
puts $result
