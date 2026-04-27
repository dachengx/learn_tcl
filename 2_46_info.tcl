proc whatever {switch input} {
    set validSwitches {"-int" "-float" "-digit" "-alpha" "-alnum" "-command"}

    if {[llength [info level 0] ] != 3} {
        puts "Error: Two arguments are required. User provided [info level 0]"
        return false
    }

    if {$switch ni $validSwitches} {
        puts "Error: Invalid switch. Supported switches are: $validSwitches"
        return false
    }

    switch -- $switch {
        "-int" {
            return [string is integer $input]
        }
        "-float" {
            return [string is double $input]
        }
        "-digit" {
            return [string is digit $input]
        }
        "-alpha" {
            return [string is alpha $input]
        }
        "-alnum" {
            return [string is alnum $input]
        }
        "-command" {
            set command_name [info command $input]
			if {$command_name eq ""} {
				return false
			} else {
				return true
			}
        }
    }
}

puts "Example usage"
puts "set switch \"-int\""
puts "input \"1234\""
puts "whatever \$switch \$input"
