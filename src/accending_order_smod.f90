Submodule ( search_data_mod ) accending_order_smod
!
  Implicit None
!
Contains
!
  Module Procedure Accending_Order_Char
     Integer :: i
     passed = .true.
     Do i = 2, Size(a)
        If ( a(i-1) .gt. a(i) ) Then
           passed = .false.
           Exit
        End If
     End Do
  End Procedure Accending_Order_Char
!
  Module Procedure Accending_Order_Real
     Integer :: i
     passed = .true.
     Do i = 2, Size(a)
        If ( a(i-1) .gt. a(i) ) Then
           passed = .false.
           Exit
        End If
     End Do
  End Procedure Accending_Order_Real
!
  Module Procedure Accending_Order_Int
     Integer :: i
     passed = .true.
     Do i = 2, Size(a)
        If ( a(i-1) .gt. a(i) ) Then
           passed = .false.
           Exit
        End If
     End Do
  End Procedure Accending_Order_Int
!
End Submodule accending_order_smod
