# Description

This project will search a character (case senitive or case insenitive), real, or interger array for a particular value and returns the index of where it is in the array.  No repeated values are allowed as only the first value is reported.  The data in the searched arrays must be in accending order as a binary search is used.  If the data is not in accending order, an index of -1 is returned.  A Character array or element can be converted to all lower case for a case insentive search.

There is a unique issue with strings in fortran (maybe just an Intel issue?).  `_` is not alphabetized well at all.  What I do when I use this project is to replace `_` with `!` in all strings that I use.  Then, things are alphabetized well and pass the accending order test.

# Objects Created

Objects created:
- Search_Data

Public functions:
- Search ( C, val )
   * C      - Char(LEN=*), dimen(:): the array to search
   * val    - Char(LEN=*): the value to search for in the array
   * Result - ikind: the array index where the value exists
- Search ( R, val )
   * R      - rkind, dimen(:): the array to search
   * val    - rkind: the value to search for in the array
   * Result - ikind: the array index where the value exists
- Search ( I, val )
   * I      - ikind, dimen(:): the array to search
   * val    - ikind: the value to search for in the array
   * Result - ikind: the array index where the value exists
- CI ( C )
   * C      - Char(LEN=*), dimen(:): a character array with some upper case letters
   * Result - Char(LEN=len(C)), dimen(Size(C)): a character array with all lower case letters (symbols are not converted)
- CI ( C )
   * C      - Char(LEN=*): a character scalar with some upper case letters
   * Result - Char(LEN=len(C)): a character scalar with all lower case letters (symbols are not converted)

Public subroutines:
- none

Public data:
- none

# Use

```fortran
Use kind_parameters_mod
Use search_data_mod
!
Integer(KIND=ikind)            :: indx
Character(LEN=2)               :: Value = 'CC'
Character(LEN=2), Dimension(3) :: Array = [ 'Aa', 'Bb', 'CC' ]
Type ( Search_Data )           :: SD
!
indx = SD%Search (       Array,        Value  )
indx = SD%Search ( SD%CI(Array), SD%CI(Value) )
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing needed

# Left to do

1. use other algorithms for non-accending arrays
2. allow for artrays with multiple repeating values
