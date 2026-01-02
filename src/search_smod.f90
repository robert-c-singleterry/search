Submodule ( search_data_mod ) search_smod
!
  Implicit None
!
Contains
!
  Module Procedure Search_Char
     If ( SD%Accending_Order ( a ) ) Then
        ind = SD%Binary_Search ( a, val )
     Else
        ind = -1_ikind
     End If
  End Procedure Search_Char
!
  Module Procedure Search_Real
     If ( SD%Accending_Order ( a ) ) Then
        ind = SD%Binary_Search ( a, val )
     Else
        ind = -1_ikind
     End If
  End Procedure Search_Real
!
  Module Procedure Search_Int
     If ( SD%Accending_Order ( a ) ) Then
        ind = SD%Binary_Search ( a, val )
     Else
        ind = -1_ikind
     End If
  End Procedure Search_Int
!
End Submodule search_smod
