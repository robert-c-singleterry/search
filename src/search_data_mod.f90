Module search_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Search_Data
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Type Search_Data
  Contains
!
     Procedure, Private ::                    Accending_Order_Char, Accending_Order_Real, Accending_Order_Int
     Generic,   Private :: Accending_Order => Accending_Order_Char, Accending_Order_Real, Accending_Order_Int
!
     Procedure, Private ::                    Binary_Search_Char,   Binary_Search_Real,   Binary_Search_Int
     Generic,   Private :: Binary_Search   => Binary_Search_Char,   Binary_Search_Real,   Binary_Search_Int
!
     Procedure, Private ::                    Search_Char,          Search_Real,          Search_Int
     Generic,   Public  :: Search          => Search_Char,          Search_Real,          Search_Int
!
     Procedure, Private ::                    Case_Insensitive_array, Case_Insensitive_element
     Generic,   Public  :: CI              => Case_Insensitive_array, Case_Insensitive_element
!
  End Type Search_Data
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Interface
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Search_Char ( SD, a, val ) Result ( ind )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Character(LEN=*), Dimension(:), Intent(in)    :: a
       Character(LEN=*),               Intent(in)    :: val
       Integer(KIND=ikind)                           :: ind
     End Function Search_Char
!
     Module Function Search_Real ( SD, a, val ) Result ( ind )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: a
       Real(KIND=rkind),               Intent(in)    :: val
       Integer(KIND=ikind)                           :: ind
     End Function Search_Real
!
     Module Function Search_Int ( SD, a, val ) Result ( ind )
       Implicit None
       Class ( Search_Data ),             Intent(inout) :: SD
       Integer(KIND=ikind), Dimension(:), Intent(in)    :: a
       Integer(KIND=ikind),               Intent(in)    :: val
       Integer(KIND=ikind)                              :: ind
     End Function Search_Int
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Recursive Function Binary_Search_Char ( SD, a, val ) Result ( bsind )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Character(LEN=*), Dimension(:), Intent(in)    :: a
       Character(LEN=*),               Intent(in)    :: val
       Integer(KIND=ikind)                           :: bsind
     End Function Binary_Search_Char
!
     Module Recursive Function Binary_Search_Real ( SD, a, val ) Result ( bsind )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: a
       Real(KIND=rkind),               Intent(in)    :: val
       Integer(KIND=ikind)                           :: bsind
     End Function Binary_Search_Real
!
     Module Recursive Function Binary_Search_Int ( SD, a, val ) Result ( bsind )
       Implicit None
       Class ( Search_Data ),             Intent(inout) :: SD
       Integer(KIND=ikind), Dimension(:), Intent(in)    :: a
       Integer(KIND=ikind),               Intent(in)    :: val
       Integer(KIND=ikind)                              :: bsind
     End Function Binary_Search_Int
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Accending_Order_Char ( SD, a ) Result ( passed )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Character(LEN=*), Dimension(:), Intent(in)    :: a
       Logical                                       :: passed
     End Function Accending_Order_Char
!
     Module Function Accending_Order_Real ( SD, a ) Result ( passed )
       Implicit None
       Class ( Search_Data ),          Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: a
       Logical                                       :: passed
     End Function Accending_Order_Real
!
     Module Function Accending_Order_Int ( SD, a ) Result ( passed )
       Implicit None
       Class ( Search_Data ),             Intent(inout) :: SD
       Integer(KIND=ikind), Dimension(:), Intent(in)    :: a
       Logical                                          :: passed
     End Function Accending_Order_Int
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
     Module Function Case_Insensitive_array ( SD, a ) Result ( b )
       Implicit None
       Class ( Search_Data ),               Intent(in) :: SD
       Character(LEN=*),      Dimension(:), Intent(in) :: a
       Character(LEN=len(a)), Dimension(size(a))       :: b
     End Function Case_Insensitive_array
!
     Pure Module Function Case_Insensitive_element ( SD, a ) Result ( b )
       Implicit None
       Class ( Search_Data ), Intent(in) :: SD
       Character(LEN=*),      Intent(in) :: a
       Character(LEN=len(a))             :: b
     End Function Case_Insensitive_element
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  End Interface
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Module search_data_mod
