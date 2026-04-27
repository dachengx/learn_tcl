
proc phoneMatch {phoneNumber} {
	# Regular expression pattern
	set pattern {^\(\d{1,3}\)\s\d{3,4}-\d{4}|^\d{3,4}-\d{4}}

	# Check if the phone number matches the pattern
	set isMatch [regexp $pattern $phoneNumber]

	# Output the result
	if {$isMatch} {
		puts "The phone number $phoneNumber matches the pattern."
	} else {
		puts "The phone number $phoneNumber does not match the pattern."
	}
}

set phoneNumber "(123) 456-7890"
phoneMatch $phoneNumber


proc urlMatch {url} {
	# Regular expression pattern
	set pattern {^(http|https)://[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/?[a-zA-Z0-9./]*$}

	# Check if the URL matches the pattern
	set isMatch [regexp $pattern $url]

	# Output the result
	if {$isMatch} {
		puts "The URL $url matches the pattern."
	} else {
		puts "The URL $url does not match the pattern."
	}
}

set url "http://www.example.com"
urlMatch $url
