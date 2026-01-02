Program test
!
  Use kind_parameters_mod
  Use search_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)                :: i_find  = 37_ikind
  Real(KIND=rkind)                   :: r_find  = 37.0_rkind
  Character(LEN=8)                   :: c_find  = '37'
  Character(LEN=8)                   :: ci_find = 'dD'
!
  Integer(KIND=ikind)                :: found = 4, err = -1
!
  Integer(KIND=ikind), Dimension(10) :: ni = [ 9_ikind,   5_ikind,   20_ikind,   37_ikind,   47_ikind,   60_ikind,   70_ikind,   80_ikind,   90_ikind,   99_ikind   ]
  Real(KIND=rkind),    Dimension(10) :: nr = [ 9.0_rkind, 5.0_rkind, 20.0_rkind, 37.0_rkind, 47.0_rkind, 60.0_rkind, 70.0_rkind, 80.0_rkind, 90.0_rkind, 99.0_rkind ]
  Character(LEN=8),    Dimension(10) :: nc = [ '9 ',      '5 ',      '20',       '37',       '47',       '60',       '70',       '80',       '90',       '99'       ]
!
  Integer(KIND=ikind), Dimension(10) :: i  = [ 1_ikind,   5_ikind,   20_ikind,   37_ikind,   47_ikind,   60_ikind,   70_ikind,   80_ikind,   90_ikind,   99_ikind   ]
  Real(KIND=rkind),    Dimension(10) :: r  = [ 1.0_rkind, 5.0_rkind, 20.0_rkind, 37.0_rkind, 47.0_rkind, 60.0_rkind, 70.0_rkind, 80.0_rkind, 90.0_rkind, 99.0_rkind ]
  Character(LEN=8),    Dimension(10) :: c  = [ '01',      '05',      '20',       '37',       '47',       '60',       '70',       '80',       '90',       '99'       ]
  Character(LEN=8),    Dimension(10) :: ci = [ 'Aa',      'bB',      'Cc',       'Dd',       'eE',       'fF',       'Gg',       'Hh',       'II',       'jj'       ]
!
  Type ( Search_Data )               :: SD
!
  If ( SD%Search ( ni, i_find ) .ne. err   ) Error Stop "Non-orderd Integer Search Failed"
  If ( SD%Search ( nr, r_find ) .ne. err   ) Error Stop "Non-orderd Real Search Failed"
  If ( SD%Search ( nc, c_find ) .ne. err   ) Error Stop "Non-orderd Character Search Failed"
!
  If ( SD%Search ( i,  i_find ) .ne. found ) Error Stop "Integer Search Failed"
  If ( SD%Search ( r,  r_find ) .ne. found ) Error Stop "Real Search Failed"
  If ( SD%Search ( c,  c_find ) .ne. found ) Error Stop "Character Search Failed"
!
  If ( SD%Search ( SD%CI(ci), SD%CI(ci_find) ) .ne. found ) Error Stop "Case Insensitive Character Search Failed"
!
  Print *, "Test passed."
!
End Program test
