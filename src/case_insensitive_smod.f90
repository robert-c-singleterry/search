Submodule ( search_data_mod ) case_insensitive_mod
!
  Implicit None
!
Contains
!
  Module Procedure Case_Insensitive_array
     Character(LEN=26), Parameter :: LOWER_CASE = 'abcdefghijklmnopqrstuvwxyz'
     Character(LEN=26), Parameter :: UPPER_CASE = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
     Integer                      :: i, j, n
     b = a
     Do j = 1, size(a)
        Do i = 1, len_trim(a(j))
           n = index ( UPPER_CASE, a(j)(i:i) )
           If ( n .ne. 0_ikind ) Then
              b(j)(i:i) = LOWER_CASE(n:n)
           End If
        End Do
     End Do
  End Procedure Case_Insensitive_array
!
  Module Procedure Case_Insensitive_element
     Character(LEN=26), Parameter :: LOWER_CASE = 'abcdefghijklmnopqrstuvwxyz'
     Character(LEN=26), Parameter :: UPPER_CASE = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
     Integer                      :: i, n
     b = a
     Do i = 1, len_trim(a)
        n = index ( UPPER_CASE, a(i:i) )
        If ( n .ne. 0_ikind ) Then
           b(i:i) = LOWER_CASE(n:n)
        End If
     End Do
  End Procedure Case_Insensitive_element
!
End Submodule case_insensitive_mod
