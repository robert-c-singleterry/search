Submodule ( search_data_mod ) binary_search_smod
!
  Implicit None
!
Contains
!
  Module Procedure Binary_Search_Char
    Integer :: mid
    mid = size(a)/2_ikind + 1_ikind
    If ( Size(a) .eq. 0_ikind ) Then
       bsind = 0_ikind
    Else If ( a(mid) .gt. val ) Then
       bsind = SD%Binary_Search ( a(:mid-1_ikind), val )
    Else If ( a(mid) .lt. val ) Then
       bsind = SD%Binary_Search ( a(mid+1_ikind:), val )
       If ( bsind .ne. 0_ikind ) Then
          bsind = mid + bsind
       End If
    Else
       bsind = mid
    End If
  End Procedure Binary_Search_Char
!
  Module Procedure Binary_Search_Real
    Integer :: mid
    mid = size(a)/2_ikind + 1_ikind
    If ( Size(a) .eq. 0_ikind ) Then
       bsind = 0_ikind
    Else If ( a(mid) .gt. val ) Then
       bsind = SD%Binary_Search ( a(:mid-1_ikind), val )
    Else If ( a(mid) .lt. val ) Then
       bsind = SD%Binary_Search ( a(mid+1_ikind:), val )
       If ( bsind .ne. 0_ikind ) Then
          bsind = mid + bsind
       End If
    Else
       bsind = mid
    End If
  End Procedure Binary_Search_Real
!
  Module Procedure Binary_Search_Int
    Integer :: mid
    mid = size(a)/2_ikind + 1_ikind
    If ( Size(a) .eq. 0_ikind ) Then
       bsind = 0_ikind
    Else If ( a(mid) .gt. val ) Then
       bsind = SD%Binary_Search ( a(:mid-1_ikind), val )
    Else If ( a(mid) .lt. val ) Then
       bsind = SD%Binary_Search ( a(mid+1_ikind:), val )
       If ( bsind .ne. 0_ikind ) Then
          bsind = mid + bsind
       End If
    Else
       bsind = mid
    End If
  End Procedure Binary_Search_Int
!
End Submodule binary_search_smod
