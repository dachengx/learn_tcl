# Create a list called "grades" containing the following student grades: 80, 95, 70, 85, 90, 92, 80, 75, 82, 78

set grades [list 80 95 70 85 90 92 88 75 82 78]

# Write TCL commands to perform the following tasks:
# a) Calculate and print the total number of students

set total [llength $grades]
puts "There are $total students"

# b) Calculate and print the average grade.

set sum 0.0
foreach grade $grades {
    set sum [expr $sum + $grade]
}

set average [expr $sum / $total]
puts "Average: $average"

# c) Find and print the highest and lowest grades.

set lowest 100
set highest 0

foreach grade $grades {
    if {$grade > $highest} {
        set highest $grade
    }

    if {$grade < $lowest} [
        set lowest $grade
    ]
}

puts "Highest: $highest"
puts "Lowest:  $lowest"

# d) Create a new list called "passed" containing only the grades of the students who scored 80 or above

set passed ""

foreach grade $grades {
    if {$grade >= 80} {
        lappend passed $grade
    }
}

# e) Print the number of students who passes
puts "There are [llength $passed] students who passed"
