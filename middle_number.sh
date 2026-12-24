middle_number () {
    if  (($1 >= $2 && $1 <= $3)) || (($1 <= $2 && $1 >= $3)); then
        echo $1
    elif (($2 >= $1 && $2 <= $3)) || (($2 <= $1 && $2 >= $3)); then
        echo $2
    else
        echo $3
    fi
}

middle_number 1 2 3	
middle_number 3 2 1	
middle_number 2 3 1	
middle_number 3 1 2	
middle_number 1 3 2	
middle_number 2 1 3	
middle_number 5 5 3	
middle_number 5 5 5	
middle_number -5 0 -3