#
# Random number for the semaphore light
#

set rand [expr rand()]

if {$rand < 0.33} {
    set semaphore "red"
} elseif {$rand < 0.66} {
    set semaphore "yellow"
} else {
    set semaphore "green"
}

puts "Semaphore is $semaphore"

#
# Random number for the distance
#
set distance [expr rand() * 100]

puts "Distance = $distance m"

#
# Car behavior
#

set too_close 20.0; # Distance where we decide to continue if light is yellow.
if {$semaphore == "green"} {
    set brakes 0
} elseif {$semaphore == "yellow"} {
    if {$distance < $too_close} {
        set brakes 0
    } else {
        set brakes 1
    }
} else {
    # If we reach this point, semaphore must be red
    set brakes 1
}

#
# Simulate command to car CPU
#

if {$brakes} {
    puts ">> APPLY BRAKES TO STOP VEHICLE"
} else {
    puts ">> CONTINUE AT GIVEN SPEED"
}
