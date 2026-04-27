proc controlDroneHeight {heights} {
    # Print the list of obstacle heights
    puts "List of obstacle heights: $heights"
    
    # Find the maximum obstacle height using the max function
    set maxHeight 0
	foreach obstacle $heights {
		set maxHeight [expr max($maxHeight, $obstacle)]
	}
    puts "Maximum obstacle height: $maxHeight"
    
    # Calculate the target height for the drone by adding 30 cm to the maximum height
    set targetHeight [expr {$maxHeight * 100 + 30}]
    
    # Round the target height to the nearest whole number using the ceil function
    set roundedHeight [expr ceil($targetHeight)]
    puts "Target height for the drone: [expr $roundedHeight / 100]"
}

# Generate a list of 5 random obstacle heights between 1m and 5m
set obstacleHeights {}
for {set i 0} {$i < 5} {incr i} {
    lappend obstacleHeights [expr {1 + rand() * 4}]
}

# Call the controlDroneHeight procedure with the generated obstacle heights
controlDroneHeight $obstacleHeights
