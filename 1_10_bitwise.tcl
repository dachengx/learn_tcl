set STATUS 0

# Count how many sensors are active

set message "Cooling system OK"

set error_count [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2 | ($STATUS & 2)>>1 | ($STATUS & 1)>>0]

if {$error_count} {
    set message "Cooling system ALARM"
}

# Check for errors in critical sensors

set critical_error [expr ($STATUS & 8)>>3 | ($STATUS & 4)>>2]

if {$critical_error} {
    set message "Cooling system ERROR"
}

puts $message
