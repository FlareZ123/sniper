import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ChainJoint129

def aBit (s : Fin 4) : Int := Int.ofNat (s.val % 2)
def dBit (s : Fin 4) : Int := Int.ofNat (s.val / 2)

def j0 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => 12

def j1 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 12
  | _ => 0

def j2 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => j0 s8
  | 2 => 0
  | _ => j1 s8

def j3 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => j0 s8
  | 2 => 0
  | _ => 0

def j4 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 11
  | 2 => 12
  | _ => 0

def j5 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j4 s8
  | _ => 0

def j6 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j2 s7 s8
  | 1 => j2 s7 s8
  | 2 => j3 s7 s8
  | _ => j5 s7 s8

def j7 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => j1 s8

def j8 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => j7 s7 s8
  | 2 => 0
  | _ => 0

def j9 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 11
  | _ => 0

def j10 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j9 s8
  | 2 => j1 s8
  | _ => 0

def j11 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => 0
  | 2 => j10 s7 s8
  | _ => 0

def j12 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j6 s6 s7 s8
  | 1 => j6 s6 s7 s8
  | 2 => j8 s6 s7 s8
  | _ => j11 s6 s7 s8

def j13 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def j14 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j3 s7 s8
  | 1 => j3 s7 s8
  | 2 => j13 s7 s8
  | _ => j5 s7 s8

def j15 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j13 s7 s8
  | 2 => j13 s7 s8
  | _ => j5 s7 s8

def j16 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => j15 s6 s7 s8
  | 2 => 0
  | _ => 0

def j17 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j9 s8
  | _ => 0

def j18 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j1 s8
  | _ => 0

def j19 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => j17 s7 s8
  | 2 => j18 s7 s8
  | _ => 0

def j20 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j15 s6 s7 s8
  | 1 => 0
  | 2 => j19 s6 s7 s8
  | _ => 0

def j21 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j12 s5 s6 s7 s8
  | 1 => j12 s5 s6 s7 s8
  | 2 => j16 s5 s6 s7 s8
  | _ => j20 s5 s6 s7 s8

def j22 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j2 s7 s8
  | 1 => j2 s7 s8
  | 2 => j3 s7 s8
  | _ => 0

def j23 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def j24 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j22 s6 s7 s8
  | 1 => j22 s6 s7 s8
  | 2 => j23 s6 s7 s8
  | _ => j11 s6 s7 s8

def j25 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j2 s7 s8
  | 1 => 0
  | 2 => j3 s7 s8
  | _ => 0

def j26 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j25 s6 s7 s8
  | 1 => j25 s6 s7 s8
  | 2 => j23 s6 s7 s8
  | _ => j11 s6 s7 s8

def j27 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j3 s7 s8
  | 1 => j3 s7 s8
  | 2 => j13 s7 s8
  | _ => 0

def j28 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j13 s7 s8
  | 2 => j13 s7 s8
  | _ => 0

def j29 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => j28 s6 s7 s8
  | 2 => 0
  | _ => 0

def j30 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => j26 s5 s6 s7 s8
  | 2 => j29 s5 s6 s7 s8
  | _ => 0

def j31 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j3 s7 s8
  | 1 => 0
  | 2 => j13 s7 s8
  | _ => 0

def j32 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 10
  | 2 => 11
  | _ => 0

def j33 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j32 s8
  | _ => 0

def j34 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => 0
  | 2 => j33 s7 s8
  | _ => 0

def j35 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j18 s7 s8
  | _ => 0

def j36 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j31 s6 s7 s8
  | 1 => j34 s6 s7 s8
  | 2 => j35 s6 s7 s8
  | _ => 0

def j37 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j26 s5 s6 s7 s8
  | 1 => 0
  | 2 => j36 s5 s6 s7 s8
  | _ => 0

def j38 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j21 s4 s5 s6 s7 s8
  | 1 => j21 s4 s5 s6 s7 s8
  | 2 => j30 s4 s5 s6 s7 s8
  | _ => j37 s4 s5 s6 s7 s8

def j39 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j6 s6 s7 s8
  | 1 => j6 s6 s7 s8
  | 2 => j8 s6 s7 s8
  | _ => 0

def j40 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def j41 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j39 s5 s6 s7 s8
  | 1 => j39 s5 s6 s7 s8
  | 2 => j40 s5 s6 s7 s8
  | _ => j20 s5 s6 s7 s8

def j42 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j6 s6 s7 s8
  | 1 => 0
  | 2 => j8 s6 s7 s8
  | _ => 0

def j43 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j42 s5 s6 s7 s8
  | 1 => j42 s5 s6 s7 s8
  | 2 => j40 s5 s6 s7 s8
  | _ => j20 s5 s6 s7 s8

def j44 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j22 s6 s7 s8
  | 1 => j22 s6 s7 s8
  | 2 => j23 s6 s7 s8
  | _ => 0

def j45 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j25 s6 s7 s8
  | 1 => j25 s6 s7 s8
  | 2 => j23 s6 s7 s8
  | _ => 0

def j46 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def j47 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => j45 s5 s6 s7 s8
  | 2 => j46 s5 s6 s7 s8
  | _ => 0

def j48 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j41 s4 s5 s6 s7 s8
  | 1 => j43 s4 s5 s6 s7 s8
  | 2 => j47 s4 s5 s6 s7 s8
  | _ => 0

def j49 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j22 s6 s7 s8
  | 1 => 0
  | 2 => j23 s6 s7 s8
  | _ => 0

def j50 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 9
  | 2 => 10
  | _ => 0

def j51 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j50 s8
  | 2 => j9 s8
  | _ => 0

def j52 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => 0
  | 2 => j51 s7 s8
  | _ => 0

def j53 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j25 s6 s7 s8
  | 1 => 0
  | 2 => j52 s6 s7 s8
  | _ => 0

def j54 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => 0
  | 2 => j35 s6 s7 s8
  | _ => 0

def j55 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j49 s5 s6 s7 s8
  | 1 => j53 s5 s6 s7 s8
  | 2 => j54 s5 s6 s7 s8
  | _ => 0

def j56 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j43 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j55 s4 s5 s6 s7 s8
  | _ => 0

def j57 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j38 s3 s4 s5 s6 s7 s8
  | 1 => j38 s3 s4 s5 s6 s7 s8
  | 2 => j48 s3 s4 s5 s6 s7 s8
  | _ => j56 s3 s4 s5 s6 s7 s8

def j58 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j12 s5 s6 s7 s8
  | 1 => j12 s5 s6 s7 s8
  | 2 => j16 s5 s6 s7 s8
  | _ => 0

def j59 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => 0
  | 2 => j29 s5 s6 s7 s8
  | _ => 0

def j60 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j58 s4 s5 s6 s7 s8
  | 1 => j58 s4 s5 s6 s7 s8
  | 2 => j59 s4 s5 s6 s7 s8
  | _ => j37 s4 s5 s6 s7 s8

def j61 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j12 s5 s6 s7 s8
  | 1 => 0
  | 2 => j16 s5 s6 s7 s8
  | _ => 0

def j62 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j61 s4 s5 s6 s7 s8
  | 1 => j61 s4 s5 s6 s7 s8
  | 2 => j59 s4 s5 s6 s7 s8
  | _ => j37 s4 s5 s6 s7 s8

def j63 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j39 s5 s6 s7 s8
  | 1 => j39 s5 s6 s7 s8
  | 2 => j40 s5 s6 s7 s8
  | _ => 0

def j64 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j42 s5 s6 s7 s8
  | 1 => j42 s5 s6 s7 s8
  | 2 => j40 s5 s6 s7 s8
  | _ => 0

def j65 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => 0
  | 2 => j46 s5 s6 s7 s8
  | _ => 0

def j66 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j63 s4 s5 s6 s7 s8
  | 1 => j64 s4 s5 s6 s7 s8
  | 2 => j65 s4 s5 s6 s7 s8
  | _ => 0

def j67 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j60 s3 s4 s5 s6 s7 s8
  | 1 => j62 s3 s4 s5 s6 s7 s8
  | 2 => j66 s3 s4 s5 s6 s7 s8
  | _ => 0

def j68 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j39 s5 s6 s7 s8
  | 1 => 0
  | 2 => j40 s5 s6 s7 s8
  | _ => 0

def j69 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 9
  | _ => 0

def j70 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 10
  | _ => 0

def j71 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j69 s8
  | 2 => j70 s8
  | _ => 0

def j72 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => j71 s7 s8
  | 2 => j17 s7 s8
  | _ => 0

def j73 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => 0
  | 2 => j72 s6 s7 s8
  | _ => 0

def j74 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j42 s5 s6 s7 s8
  | 1 => 0
  | 2 => j73 s5 s6 s7 s8
  | _ => 0

def j75 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => 0
  | 2 => j54 s5 s6 s7 s8
  | _ => 0

def j76 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j68 s4 s5 s6 s7 s8
  | 1 => j74 s4 s5 s6 s7 s8
  | 2 => j75 s4 s5 s6 s7 s8
  | _ => 0

def j77 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j62 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j76 s3 s4 s5 s6 s7 s8
  | _ => 0

def j78 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => j57 s2 s3 s4 s5 s6 s7 s8
  | 1 => j57 s2 s3 s4 s5 s6 s7 s8
  | 2 => j67 s2 s3 s4 s5 s6 s7 s8
  | _ => j77 s2 s3 s4 s5 s6 s7 s8

def j79 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 3
  | _ => 0

def j80 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j79 s8
  | _ => j1 s8

def j81 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 4
  | _ => 0

def j82 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j81 s8
  | _ => 0

def j83 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => j80 s7 s8
  | 2 => j82 s7 s8
  | _ => 0

def j84 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j6 s6 s7 s8
  | 1 => 0
  | 2 => j83 s6 s7 s8
  | _ => 0

def j85 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | _ => 0

def j86 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 7
  | _ => 0

def j87 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j85 s8
  | 2 => j86 s8
  | _ => 0

def j88 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 8
  | _ => 0

def j89 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j88 s8
  | _ => 0

def j90 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => j87 s7 s8
  | 2 => j89 s7 s8
  | _ => 0

def j91 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => 0
  | 2 => j90 s6 s7 s8
  | _ => 0

def j92 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j42 s5 s6 s7 s8
  | 1 => j84 s5 s6 s7 s8
  | 2 => j91 s5 s6 s7 s8
  | _ => j20 s5 s6 s7 s8

def j93 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j69 s8
  | _ => 0

def j94 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j93 s7 s8
  | _ => 0

def j95 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => 0
  | 2 => j94 s6 s7 s8
  | _ => 0

def j96 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => j45 s5 s6 s7 s8
  | 2 => j95 s5 s6 s7 s8
  | _ => 0

def j97 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j41 s4 s5 s6 s7 s8
  | 1 => j92 s4 s5 s6 s7 s8
  | 2 => j96 s4 s5 s6 s7 s8
  | _ => 0

def j98 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j38 s3 s4 s5 s6 s7 s8
  | 1 => j38 s3 s4 s5 s6 s7 s8
  | 2 => j97 s3 s4 s5 s6 s7 s8
  | _ => j56 s3 s4 s5 s6 s7 s8

def j99 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 2
  | 2 => 3
  | _ => 0

def j100 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j99 s8
  | _ => 0

def j101 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j13 s7 s8
  | 2 => j100 s7 s8
  | _ => j5 s7 s8

def j102 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j82 s7 s8
  | _ => 0

def j103 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => j101 s6 s7 s8
  | 2 => j102 s6 s7 s8
  | _ => 0

def j104 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j12 s5 s6 s7 s8
  | 1 => 0
  | 2 => j103 s5 s6 s7 s8
  | _ => 0

def j105 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j85 s8
  | _ => 0

def j106 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 6
  | 2 => 7
  | _ => 0

def j107 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j106 s8
  | _ => 0

def j108 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j105 s7 s8
  | 2 => j107 s7 s8
  | _ => 0

def j109 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j89 s7 s8
  | _ => 0

def j110 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => j108 s6 s7 s8
  | 2 => j109 s6 s7 s8
  | _ => 0

def j111 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => 0
  | 2 => j110 s5 s6 s7 s8
  | _ => 0

def j112 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j61 s4 s5 s6 s7 s8
  | 1 => j104 s4 s5 s6 s7 s8
  | 2 => j111 s4 s5 s6 s7 s8
  | _ => j37 s4 s5 s6 s7 s8

def j113 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j81 s8
  | 2 => j88 s8
  | _ => j1 s8

def j114 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => j113 s7 s8
  | 2 => j93 s7 s8
  | _ => 0

def j115 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j6 s6 s7 s8
  | 1 => 0
  | 2 => j114 s6 s7 s8
  | _ => 0

def j116 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 5
  | _ => 0

def j117 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j116 s8
  | 2 => j69 s8
  | _ => 0

def j118 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => j70 s8
  | _ => 0

def j119 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => j117 s7 s8
  | 2 => j118 s7 s8
  | _ => 0

def j120 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => 0
  | 2 => j119 s6 s7 s8
  | _ => 0

def j121 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j42 s5 s6 s7 s8
  | 1 => j115 s5 s6 s7 s8
  | 2 => j120 s5 s6 s7 s8
  | _ => 0

def j122 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j17 s7 s8
  | _ => 0

def j123 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => 0
  | 2 => j122 s6 s7 s8
  | _ => 0

def j124 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => 0
  | 2 => j123 s5 s6 s7 s8
  | _ => 0

def j125 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j63 s4 s5 s6 s7 s8
  | 1 => j121 s4 s5 s6 s7 s8
  | 2 => j124 s4 s5 s6 s7 s8
  | _ => 0

def j126 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j60 s3 s4 s5 s6 s7 s8
  | 1 => j112 s3 s4 s5 s6 s7 s8
  | 2 => j125 s3 s4 s5 s6 s7 s8
  | _ => 0

def j127 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => j57 s2 s3 s4 s5 s6 s7 s8
  | 1 => j98 s2 s3 s4 s5 s6 s7 s8
  | 2 => j126 s2 s3 s4 s5 s6 s7 s8
  | _ => j77 s2 s3 s4 s5 s6 s7 s8

def j128 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j21 s4 s5 s6 s7 s8
  | 1 => j21 s4 s5 s6 s7 s8
  | 2 => j30 s4 s5 s6 s7 s8
  | _ => 0

def j129 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j41 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j47 s4 s5 s6 s7 s8
  | _ => 0

def j130 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j128 s3 s4 s5 s6 s7 s8
  | 1 => j128 s3 s4 s5 s6 s7 s8
  | 2 => j129 s3 s4 s5 s6 s7 s8
  | _ => j56 s3 s4 s5 s6 s7 s8

def j131 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j30 s4 s5 s6 s7 s8
  | _ => 0

def j132 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 3
  | _ => 12

def j133 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => j132 s8
  | 2 => j81 s8
  | _ => 0

def j134 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j2 s7 s8
  | 1 => 0
  | 2 => j133 s7 s8
  | _ => 0

def j135 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 1
  | 2 => 7
  | _ => 0

def j136 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j135 s8
  | 2 => j88 s8
  | _ => 0

def j137 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => 0
  | 2 => j136 s7 s8
  | _ => 0

def j138 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j25 s6 s7 s8
  | 1 => j134 s6 s7 s8
  | 2 => j137 s6 s7 s8
  | _ => j11 s6 s7 s8

def j139 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => j28 s6 s7 s8
  | 2 => j94 s6 s7 s8
  | _ => 0

def j140 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => j138 s5 s6 s7 s8
  | 2 => j139 s5 s6 s7 s8
  | _ => 0

def j141 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j140 s4 s5 s6 s7 s8
  | _ => 0

def j142 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 4
  | 2 => 8
  | _ => 12

def j143 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => j142 s8
  | 2 => j69 s8
  | _ => 0

def j144 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j2 s7 s8
  | 1 => 0
  | 2 => j143 s7 s8
  | _ => 0

def j145 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 5
  | 2 => 9
  | _ => 0

def j146 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => j145 s8
  | 2 => j70 s8
  | _ => 0

def j147 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j7 s7 s8
  | 1 => 0
  | 2 => j146 s7 s8
  | _ => 0

def j148 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j25 s6 s7 s8
  | 1 => j144 s6 s7 s8
  | 2 => j147 s6 s7 s8
  | _ => 0

def j149 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j44 s5 s6 s7 s8
  | 1 => j148 s5 s6 s7 s8
  | 2 => j123 s5 s6 s7 s8
  | _ => 0

def j150 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j41 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j149 s4 s5 s6 s7 s8
  | _ => 0

def j151 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j131 s3 s4 s5 s6 s7 s8
  | 1 => j141 s3 s4 s5 s6 s7 s8
  | 2 => j150 s3 s4 s5 s6 s7 s8
  | _ => j56 s3 s4 s5 s6 s7 s8

def j152 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j58 s4 s5 s6 s7 s8
  | 1 => j58 s4 s5 s6 s7 s8
  | 2 => j59 s4 s5 s6 s7 s8
  | _ => 0

def j153 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 3
  | 2 => 4
  | _ => 0

def j154 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j153 s8
  | _ => 0

def j155 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 7
  | 2 => 8
  | _ => 0

def j156 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j155 s8
  | _ => 0

def j157 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j154 s7 s8
  | 2 => j156 s7 s8
  | _ => j5 s7 s8

def j158 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j14 s6 s7 s8
  | 1 => j157 s6 s7 s8
  | 2 => j94 s6 s7 s8
  | _ => 0

def j159 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j12 s5 s6 s7 s8
  | 1 => 0
  | 2 => j158 s5 s6 s7 s8
  | _ => 0

def j160 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 4
  | 2 => 5
  | _ => 0

def j161 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j160 s8
  | _ => 0

def j162 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 8
  | 2 => 9
  | _ => 0

def j163 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j162 s8
  | _ => 0

def j164 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j161 s7 s8
  | 2 => j163 s7 s8
  | _ => 0

def j165 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => j118 s7 s8
  | _ => 0

def j166 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => j164 s6 s7 s8
  | 2 => j165 s6 s7 s8
  | _ => 0

def j167 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => 0
  | 2 => j166 s5 s6 s7 s8
  | _ => 0

def j168 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j61 s4 s5 s6 s7 s8
  | 1 => j159 s4 s5 s6 s7 s8
  | 2 => j167 s4 s5 s6 s7 s8
  | _ => 0

def j169 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j63 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j75 s4 s5 s6 s7 s8
  | _ => 0

def j170 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j152 s3 s4 s5 s6 s7 s8
  | 1 => j168 s3 s4 s5 s6 s7 s8
  | 2 => j169 s3 s4 s5 s6 s7 s8
  | _ => 0

def j171 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => j130 s2 s3 s4 s5 s6 s7 s8
  | 1 => j151 s2 s3 s4 s5 s6 s7 s8
  | 2 => j170 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def j172 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j131 s3 s4 s5 s6 s7 s8
  | 1 => j131 s3 s4 s5 s6 s7 s8
  | 2 => j129 s3 s4 s5 s6 s7 s8
  | _ => j56 s3 s4 s5 s6 s7 s8

def j173 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j58 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j59 s4 s5 s6 s7 s8
  | _ => 0

def j174 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => j0 s8
  | 1 => 0
  | 2 => j50 s8
  | _ => 0

def j175 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => j13 s7 s8
  | 1 => j163 s7 s8
  | 2 => j174 s7 s8
  | _ => 0

def j176 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => j27 s6 s7 s8
  | 1 => j175 s6 s7 s8
  | 2 => j122 s6 s7 s8
  | _ => 0

def j177 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => j24 s5 s6 s7 s8
  | 1 => 0
  | 2 => j176 s5 s6 s7 s8
  | _ => 0

def j178 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => j61 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j177 s4 s5 s6 s7 s8
  | _ => 0

def j179 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => j173 s3 s4 s5 s6 s7 s8
  | 1 => j178 s3 s4 s5 s6 s7 s8
  | 2 => j169 s3 s4 s5 s6 s7 s8
  | _ => 0

def j180 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => j172 s2 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => j179 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def j181 (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s0.val with
  | 0 => j78 s1 s2 s3 s4 s5 s6 s7 s8
  | 1 => j127 s1 s2 s3 s4 s5 s6 s7 s8
  | 2 => j171 s1 s2 s3 s4 s5 s6 s7 s8
  | _ => j180 s1 s2 s3 s4 s5 s6 s7 s8

def jointPotential (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int := j181 s0 s1 s2 s3 s4 s5 s6 s7 s8

def d0 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => 26

def d1 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 25
  | _ => 0

def d2 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => d0 s8
  | 2 => 0
  | _ => d1 s8

def d3 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => d0 s8
  | 2 => 0
  | _ => 0

def d4 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 24
  | 2 => 24
  | _ => 0

def d5 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d4 s8
  | _ => 0

def d6 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d2 s7 s8
  | 1 => d2 s7 s8
  | 2 => d3 s7 s8
  | _ => d5 s7 s8

def d7 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => d1 s8

def d8 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => d7 s7 s8
  | 2 => 0
  | _ => 0

def d9 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 23
  | _ => 0

def d10 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d9 s8
  | 2 => d9 s8
  | _ => 0

def d11 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => 0
  | 2 => d10 s7 s8
  | _ => 0

def d12 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d6 s6 s7 s8
  | 1 => d6 s6 s7 s8
  | 2 => d8 s6 s7 s8
  | _ => d11 s6 s7 s8

def d13 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def d14 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d3 s7 s8
  | 1 => d3 s7 s8
  | 2 => d13 s7 s8
  | _ => d5 s7 s8

def d15 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d13 s7 s8
  | 2 => d13 s7 s8
  | _ => d5 s7 s8

def d16 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => d15 s6 s7 s8
  | 2 => 0
  | _ => 0

def d17 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 22
  | _ => 0

def d18 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d17 s8
  | _ => 0

def d19 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => d18 s7 s8
  | 2 => d18 s7 s8
  | _ => 0

def d20 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d15 s6 s7 s8
  | 1 => 0
  | 2 => d19 s6 s7 s8
  | _ => 0

def d21 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d12 s5 s6 s7 s8
  | 1 => d12 s5 s6 s7 s8
  | 2 => d16 s5 s6 s7 s8
  | _ => d20 s5 s6 s7 s8

def d22 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d2 s7 s8
  | 1 => d2 s7 s8
  | 2 => d3 s7 s8
  | _ => 0

def d23 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def d24 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d22 s6 s7 s8
  | 1 => d22 s6 s7 s8
  | 2 => d23 s6 s7 s8
  | _ => d11 s6 s7 s8

def d25 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d2 s7 s8
  | 1 => 0
  | 2 => d3 s7 s8
  | _ => 0

def d26 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d25 s6 s7 s8
  | 1 => d25 s6 s7 s8
  | 2 => d23 s6 s7 s8
  | _ => d11 s6 s7 s8

def d27 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d3 s7 s8
  | 1 => d3 s7 s8
  | 2 => d13 s7 s8
  | _ => 0

def d28 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d13 s7 s8
  | 2 => d13 s7 s8
  | _ => 0

def d29 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => d28 s6 s7 s8
  | 2 => 0
  | _ => 0

def d30 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => d26 s5 s6 s7 s8
  | 2 => d29 s5 s6 s7 s8
  | _ => 0

def d31 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d3 s7 s8
  | 1 => 0
  | 2 => d13 s7 s8
  | _ => 0

def d32 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 21
  | 2 => 21
  | _ => 0

def d33 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d32 s8
  | _ => 0

def d34 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => 0
  | 2 => d33 s7 s8
  | _ => 0

def d35 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 21
  | _ => 0

def d36 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d35 s8
  | _ => 0

def d37 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d36 s7 s8
  | _ => 0

def d38 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d31 s6 s7 s8
  | 1 => d34 s6 s7 s8
  | 2 => d37 s6 s7 s8
  | _ => 0

def d39 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d26 s5 s6 s7 s8
  | 1 => 0
  | 2 => d38 s5 s6 s7 s8
  | _ => 0

def d40 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d21 s4 s5 s6 s7 s8
  | 1 => d21 s4 s5 s6 s7 s8
  | 2 => d30 s4 s5 s6 s7 s8
  | _ => d39 s4 s5 s6 s7 s8

def d41 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d6 s6 s7 s8
  | 1 => d6 s6 s7 s8
  | 2 => d8 s6 s7 s8
  | _ => 0

def d42 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def d43 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d41 s5 s6 s7 s8
  | 1 => d41 s5 s6 s7 s8
  | 2 => d42 s5 s6 s7 s8
  | _ => d20 s5 s6 s7 s8

def d44 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d6 s6 s7 s8
  | 1 => 0
  | 2 => d8 s6 s7 s8
  | _ => 0

def d45 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d44 s5 s6 s7 s8
  | 1 => d44 s5 s6 s7 s8
  | 2 => d42 s5 s6 s7 s8
  | _ => d20 s5 s6 s7 s8

def d46 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d22 s6 s7 s8
  | 1 => d22 s6 s7 s8
  | 2 => d23 s6 s7 s8
  | _ => 0

def d47 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d25 s6 s7 s8
  | 1 => d25 s6 s7 s8
  | 2 => d23 s6 s7 s8
  | _ => 0

def d48 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def d49 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => d47 s5 s6 s7 s8
  | 2 => d48 s5 s6 s7 s8
  | _ => 0

def d50 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d43 s4 s5 s6 s7 s8
  | 1 => d45 s4 s5 s6 s7 s8
  | 2 => d49 s4 s5 s6 s7 s8
  | _ => 0

def d51 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d22 s6 s7 s8
  | 1 => 0
  | 2 => d23 s6 s7 s8
  | _ => 0

def d52 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 20
  | 2 => 20
  | _ => 0

def d53 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 20
  | _ => 0

def d54 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d52 s8
  | 2 => d53 s8
  | _ => 0

def d55 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => 0
  | 2 => d54 s7 s8
  | _ => 0

def d56 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d25 s6 s7 s8
  | 1 => 0
  | 2 => d55 s6 s7 s8
  | _ => 0

def d57 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d53 s8
  | _ => 0

def d58 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d57 s7 s8
  | _ => 0

def d59 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d58 s6 s7 s8
  | _ => 0

def d60 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d51 s5 s6 s7 s8
  | 1 => d56 s5 s6 s7 s8
  | 2 => d59 s5 s6 s7 s8
  | _ => 0

def d61 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d45 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d60 s4 s5 s6 s7 s8
  | _ => 0

def d62 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d40 s3 s4 s5 s6 s7 s8
  | 1 => d40 s3 s4 s5 s6 s7 s8
  | 2 => d50 s3 s4 s5 s6 s7 s8
  | _ => d61 s3 s4 s5 s6 s7 s8

def d63 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d12 s5 s6 s7 s8
  | 1 => d12 s5 s6 s7 s8
  | 2 => d16 s5 s6 s7 s8
  | _ => 0

def d64 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => 0
  | 2 => d29 s5 s6 s7 s8
  | _ => 0

def d65 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d63 s4 s5 s6 s7 s8
  | 1 => d63 s4 s5 s6 s7 s8
  | 2 => d64 s4 s5 s6 s7 s8
  | _ => d39 s4 s5 s6 s7 s8

def d66 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d12 s5 s6 s7 s8
  | 1 => 0
  | 2 => d16 s5 s6 s7 s8
  | _ => 0

def d67 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d66 s4 s5 s6 s7 s8
  | 1 => d66 s4 s5 s6 s7 s8
  | 2 => d64 s4 s5 s6 s7 s8
  | _ => d39 s4 s5 s6 s7 s8

def d68 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d41 s5 s6 s7 s8
  | 1 => d41 s5 s6 s7 s8
  | 2 => d42 s5 s6 s7 s8
  | _ => 0

def d69 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d44 s5 s6 s7 s8
  | 1 => d44 s5 s6 s7 s8
  | 2 => d42 s5 s6 s7 s8
  | _ => 0

def d70 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => 0
  | 2 => d48 s5 s6 s7 s8
  | _ => 0

def d71 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d68 s4 s5 s6 s7 s8
  | 1 => d69 s4 s5 s6 s7 s8
  | 2 => d70 s4 s5 s6 s7 s8
  | _ => 0

def d72 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d65 s3 s4 s5 s6 s7 s8
  | 1 => d67 s3 s4 s5 s6 s7 s8
  | 2 => d71 s3 s4 s5 s6 s7 s8
  | _ => 0

def d73 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d41 s5 s6 s7 s8
  | 1 => 0
  | 2 => d42 s5 s6 s7 s8
  | _ => 0

def d74 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 19
  | _ => 0

def d75 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d74 s8
  | 2 => d74 s8
  | _ => 0

def d76 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d74 s8
  | _ => 0

def d77 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => d75 s7 s8
  | 2 => d76 s7 s8
  | _ => 0

def d78 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => 0
  | 2 => d77 s6 s7 s8
  | _ => 0

def d79 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d44 s5 s6 s7 s8
  | 1 => 0
  | 2 => d78 s5 s6 s7 s8
  | _ => 0

def d80 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d76 s7 s8
  | _ => 0

def d81 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d80 s6 s7 s8
  | _ => 0

def d82 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => 0
  | 2 => d81 s5 s6 s7 s8
  | _ => 0

def d83 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d73 s4 s5 s6 s7 s8
  | 1 => d79 s4 s5 s6 s7 s8
  | 2 => d82 s4 s5 s6 s7 s8
  | _ => 0

def d84 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d67 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d83 s3 s4 s5 s6 s7 s8
  | _ => 0

def d85 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => d62 s2 s3 s4 s5 s6 s7 s8
  | 1 => d62 s2 s3 s4 s5 s6 s7 s8
  | 2 => d72 s2 s3 s4 s5 s6 s7 s8
  | _ => d84 s2 s3 s4 s5 s6 s7 s8

def d86 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 4
  | _ => 0

def d87 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d86 s8
  | _ => d1 s8

def d88 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d86 s8
  | _ => 0

def d89 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => d87 s7 s8
  | 2 => d88 s7 s8
  | _ => 0

def d90 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d6 s6 s7 s8
  | 1 => 0
  | 2 => d89 s6 s7 s8
  | _ => 0

def d91 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | _ => 0

def d92 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 13
  | _ => 0

def d93 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d91 s8
  | 2 => d92 s8
  | _ => 0

def d94 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d92 s8
  | _ => 0

def d95 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => d93 s7 s8
  | 2 => d94 s7 s8
  | _ => 0

def d96 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => 0
  | 2 => d95 s6 s7 s8
  | _ => 0

def d97 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d44 s5 s6 s7 s8
  | 1 => d90 s5 s6 s7 s8
  | 2 => d96 s5 s6 s7 s8
  | _ => d20 s5 s6 s7 s8

def d98 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d94 s7 s8
  | _ => 0

def d99 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d98 s6 s7 s8
  | _ => 0

def d100 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => d47 s5 s6 s7 s8
  | 2 => d99 s5 s6 s7 s8
  | _ => 0

def d101 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d43 s4 s5 s6 s7 s8
  | 1 => d97 s4 s5 s6 s7 s8
  | 2 => d100 s4 s5 s6 s7 s8
  | _ => 0

def d102 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d40 s3 s4 s5 s6 s7 s8
  | 1 => d40 s3 s4 s5 s6 s7 s8
  | 2 => d101 s3 s4 s5 s6 s7 s8
  | _ => d61 s3 s4 s5 s6 s7 s8

def d103 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 3
  | 2 => 3
  | _ => 0

def d104 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d103 s8
  | _ => 0

def d105 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d13 s7 s8
  | 2 => d104 s7 s8
  | _ => d5 s7 s8

def d106 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 3
  | _ => 0

def d107 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d106 s8
  | _ => 0

def d108 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d107 s7 s8
  | _ => 0

def d109 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => d105 s6 s7 s8
  | 2 => d108 s6 s7 s8
  | _ => 0

def d110 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d12 s5 s6 s7 s8
  | 1 => 0
  | 2 => d109 s5 s6 s7 s8
  | _ => 0

def d111 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 12
  | 2 => 12
  | _ => 0

def d112 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d111 s8
  | _ => 0

def d113 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d13 s7 s8
  | 2 => d112 s7 s8
  | _ => 0

def d114 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 12
  | _ => 0

def d115 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d114 s8
  | _ => 0

def d116 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d115 s7 s8
  | _ => 0

def d117 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => d113 s6 s7 s8
  | 2 => d116 s6 s7 s8
  | _ => 0

def d118 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => 0
  | 2 => d117 s5 s6 s7 s8
  | _ => 0

def d119 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d66 s4 s5 s6 s7 s8
  | 1 => d110 s4 s5 s6 s7 s8
  | 2 => d118 s4 s5 s6 s7 s8
  | _ => d39 s4 s5 s6 s7 s8

def d120 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 7
  | _ => 0

def d121 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 16
  | _ => 0

def d122 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d120 s8
  | 2 => d121 s8
  | _ => d1 s8

def d123 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d121 s8
  | _ => 0

def d124 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => d122 s7 s8
  | 2 => d123 s7 s8
  | _ => 0

def d125 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d6 s6 s7 s8
  | 1 => 0
  | 2 => d124 s6 s7 s8
  | _ => 0

def d126 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 10
  | _ => 0

def d127 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d126 s8
  | 2 => d121 s8
  | _ => 0

def d128 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => d127 s7 s8
  | 2 => d123 s7 s8
  | _ => 0

def d129 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => 0
  | 2 => d128 s6 s7 s8
  | _ => 0

def d130 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d44 s5 s6 s7 s8
  | 1 => d125 s5 s6 s7 s8
  | 2 => d129 s5 s6 s7 s8
  | _ => 0

def d131 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d123 s7 s8
  | _ => 0

def d132 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d131 s6 s7 s8
  | _ => 0

def d133 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => 0
  | 2 => d132 s5 s6 s7 s8
  | _ => 0

def d134 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d68 s4 s5 s6 s7 s8
  | 1 => d130 s4 s5 s6 s7 s8
  | 2 => d133 s4 s5 s6 s7 s8
  | _ => 0

def d135 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d65 s3 s4 s5 s6 s7 s8
  | 1 => d119 s3 s4 s5 s6 s7 s8
  | 2 => d134 s3 s4 s5 s6 s7 s8
  | _ => 0

def d136 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => d62 s2 s3 s4 s5 s6 s7 s8
  | 1 => d102 s2 s3 s4 s5 s6 s7 s8
  | 2 => d135 s2 s3 s4 s5 s6 s7 s8
  | _ => d84 s2 s3 s4 s5 s6 s7 s8

def d137 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d21 s4 s5 s6 s7 s8
  | 1 => d21 s4 s5 s6 s7 s8
  | 2 => d30 s4 s5 s6 s7 s8
  | _ => 0

def d138 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d43 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d49 s4 s5 s6 s7 s8
  | _ => 0

def d139 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d137 s3 s4 s5 s6 s7 s8
  | 1 => d137 s3 s4 s5 s6 s7 s8
  | 2 => d138 s3 s4 s5 s6 s7 s8
  | _ => d61 s3 s4 s5 s6 s7 s8

def d140 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d30 s4 s5 s6 s7 s8
  | _ => 0

def d141 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 5
  | _ => 26

def d142 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 5
  | _ => 0

def d143 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => d141 s8
  | 2 => d142 s8
  | _ => 0

def d144 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d2 s7 s8
  | 1 => 0
  | 2 => d143 s7 s8
  | _ => 0

def d145 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 2
  | 2 => 14
  | _ => 0

def d146 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 14
  | _ => 0

def d147 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d145 s8
  | 2 => d146 s8
  | _ => 0

def d148 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => 0
  | 2 => d147 s7 s8
  | _ => 0

def d149 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d25 s6 s7 s8
  | 1 => d144 s6 s7 s8
  | 2 => d148 s6 s7 s8
  | _ => d11 s6 s7 s8

def d150 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d146 s8
  | _ => 0

def d151 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d150 s7 s8
  | _ => 0

def d152 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => d28 s6 s7 s8
  | 2 => d151 s6 s7 s8
  | _ => 0

def d153 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => d149 s5 s6 s7 s8
  | 2 => d152 s5 s6 s7 s8
  | _ => 0

def d154 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d153 s4 s5 s6 s7 s8
  | _ => 0

def d155 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 8
  | 2 => 17
  | _ => 26

def d156 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 17
  | _ => 0

def d157 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => d155 s8
  | 2 => d156 s8
  | _ => 0

def d158 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d2 s7 s8
  | 1 => 0
  | 2 => d157 s7 s8
  | _ => 0

def d159 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 11
  | 2 => 17
  | _ => 0

def d160 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => d159 s8
  | 2 => d156 s8
  | _ => 0

def d161 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d7 s7 s8
  | 1 => 0
  | 2 => d160 s7 s8
  | _ => 0

def d162 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d25 s6 s7 s8
  | 1 => d158 s6 s7 s8
  | 2 => d161 s6 s7 s8
  | _ => 0

def d163 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d156 s8
  | _ => 0

def d164 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d163 s7 s8
  | _ => 0

def d165 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d164 s6 s7 s8
  | _ => 0

def d166 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => d162 s5 s6 s7 s8
  | 2 => d165 s5 s6 s7 s8
  | _ => 0

def d167 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d43 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d166 s4 s5 s6 s7 s8
  | _ => 0

def d168 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d140 s3 s4 s5 s6 s7 s8
  | 1 => d154 s3 s4 s5 s6 s7 s8
  | 2 => d167 s3 s4 s5 s6 s7 s8
  | _ => d61 s3 s4 s5 s6 s7 s8

def d169 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d63 s4 s5 s6 s7 s8
  | 1 => d63 s4 s5 s6 s7 s8
  | 2 => d64 s4 s5 s6 s7 s8
  | _ => 0

def d170 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 6
  | 2 => 6
  | _ => 0

def d171 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d170 s8
  | _ => 0

def d172 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 15
  | 2 => 15
  | _ => 0

def d173 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d172 s8
  | _ => 0

def d174 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d171 s7 s8
  | 2 => d173 s7 s8
  | _ => d5 s7 s8

def d175 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 15
  | _ => 0

def d176 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d175 s8
  | _ => 0

def d177 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d176 s7 s8
  | _ => 0

def d178 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d14 s6 s7 s8
  | 1 => d174 s6 s7 s8
  | 2 => d177 s6 s7 s8
  | _ => 0

def d179 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d12 s5 s6 s7 s8
  | 1 => 0
  | 2 => d178 s5 s6 s7 s8
  | _ => 0

def d180 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 9
  | 2 => 9
  | _ => 0

def d181 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d180 s8
  | _ => 0

def d182 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d181 s7 s8
  | 2 => d173 s7 s8
  | _ => 0

def d183 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => d182 s6 s7 s8
  | 2 => d177 s6 s7 s8
  | _ => 0

def d184 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => 0
  | 2 => d183 s5 s6 s7 s8
  | _ => 0

def d185 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d66 s4 s5 s6 s7 s8
  | 1 => d179 s4 s5 s6 s7 s8
  | 2 => d184 s4 s5 s6 s7 s8
  | _ => 0

def d186 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => 0
  | 2 => d165 s5 s6 s7 s8
  | _ => 0

def d187 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d68 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d186 s4 s5 s6 s7 s8
  | _ => 0

def d188 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d169 s3 s4 s5 s6 s7 s8
  | 1 => d185 s3 s4 s5 s6 s7 s8
  | 2 => d187 s3 s4 s5 s6 s7 s8
  | _ => 0

def d189 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => d139 s2 s3 s4 s5 s6 s7 s8
  | 1 => d168 s2 s3 s4 s5 s6 s7 s8
  | 2 => d188 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def d190 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d140 s3 s4 s5 s6 s7 s8
  | 1 => d140 s3 s4 s5 s6 s7 s8
  | 2 => d138 s3 s4 s5 s6 s7 s8
  | _ => d61 s3 s4 s5 s6 s7 s8

def d191 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d63 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d64 s4 s5 s6 s7 s8
  | _ => 0

def d192 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 18
  | 2 => 18
  | _ => 0

def d193 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => d0 s8
  | 1 => 0
  | 2 => d192 s8
  | _ => 0

def d194 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => d13 s7 s8
  | 1 => d193 s7 s8
  | 2 => d193 s7 s8
  | _ => 0

def d195 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 18
  | _ => 0

def d196 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => d195 s8
  | _ => 0

def d197 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => d196 s7 s8
  | _ => 0

def d198 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => d194 s6 s7 s8
  | 2 => d197 s6 s7 s8
  | _ => 0

def d199 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d24 s5 s6 s7 s8
  | 1 => 0
  | 2 => d198 s5 s6 s7 s8
  | _ => 0

def d200 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d66 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d199 s4 s5 s6 s7 s8
  | _ => 0

def d201 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => d27 s6 s7 s8
  | 1 => 0
  | 2 => d197 s6 s7 s8
  | _ => 0

def d202 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => d46 s5 s6 s7 s8
  | 1 => 0
  | 2 => d201 s5 s6 s7 s8
  | _ => 0

def d203 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => d68 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d202 s4 s5 s6 s7 s8
  | _ => 0

def d204 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => d191 s3 s4 s5 s6 s7 s8
  | 1 => d200 s3 s4 s5 s6 s7 s8
  | 2 => d203 s3 s4 s5 s6 s7 s8
  | _ => 0

def d205 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => d190 s2 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => d204 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def d206 (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s0.val with
  | 0 => d85 s1 s2 s3 s4 s5 s6 s7 s8
  | 1 => d136 s1 s2 s3 s4 s5 s6 s7 s8
  | 2 => d189 s1 s2 s3 s4 s5 s6 s7 s8
  | _ => d205 s1 s2 s3 s4 s5 s6 s7 s8

def densityPotential (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int := d206 s0 s1 s2 s3 s4 s5 s6 s7 s8

def Legal (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Prop :=
  aBit s1 * (dBit s1 + dBit s0) <= 1 ∧
  aBit s2 * (dBit s2 + dBit s1) <= 1 ∧
  aBit s3 * (dBit s3 + dBit s2 + dBit s0) <= 1 ∧
  aBit s4 * (dBit s4 + dBit s3 + dBit s1) <= 1 ∧
  aBit s5 * (dBit s5 + dBit s4 + dBit s2) <= 1 ∧
  aBit s6 * (dBit s6 + dBit s5 + dBit s3) <= 1 ∧
  aBit s7 * (dBit s7 + dBit s6 + dBit s4) <= 1 ∧
  aBit s8 * (dBit s8 + dBit s7 + dBit s5) <= 1 ∧
  aBit s9 * (dBit s9 + dBit s8 + dBit s6 + dBit s0) <= 1 ∧
  dBit s0 * (aBit s0 + aBit s1 + aBit s3 + aBit s9) <= 1 ∧
  dBit s1 * (aBit s1 + aBit s2 + aBit s4) <= 1 ∧
  dBit s2 * (aBit s2 + aBit s3 + aBit s5) <= 1 ∧
  dBit s3 * (aBit s3 + aBit s4 + aBit s6) <= 1 ∧
  dBit s4 * (aBit s4 + aBit s5 + aBit s7) <= 1 ∧
  dBit s5 * (aBit s5 + aBit s6 + aBit s8) <= 1 ∧
  dBit s6 * (aBit s6 + aBit s7 + aBit s9) <= 1 ∧
  dBit s7 * (aBit s7 + aBit s8) <= 1 ∧
  dBit s8 * (aBit s8 + aBit s9) <= 1

def Claim (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Prop :=
  Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 →
    (12 * (aBit s9 + dBit s9 - 1) - aBit s9 * (dBit s8 + dBit s6)
       + jointPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= jointPotential s1 s2 s3 s4 s5 s6 s7 s8 s9) ∧
    (27 * (aBit s9 + dBit s9 - 1) - 1
       + densityPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= densityPotential s1 s2 s3 s4 s5 s6 s7 s8 s9)

instance (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Decidable (Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :=
  inferInstanceAs (Decidable (aBit s1 * (dBit s1 + dBit s0) <= 1 ∧ aBit s2 * (dBit s2 + dBit s1) <= 1 ∧ aBit s3 * (dBit s3 + dBit s2 + dBit s0) <= 1 ∧ aBit s4 * (dBit s4 + dBit s3 + dBit s1) <= 1 ∧ aBit s5 * (dBit s5 + dBit s4 + dBit s2) <= 1 ∧ aBit s6 * (dBit s6 + dBit s5 + dBit s3) <= 1 ∧ aBit s7 * (dBit s7 + dBit s6 + dBit s4) <= 1 ∧ aBit s8 * (dBit s8 + dBit s7 + dBit s5) <= 1 ∧ aBit s9 * (dBit s9 + dBit s8 + dBit s6 + dBit s0) <= 1 ∧ dBit s0 * (aBit s0 + aBit s1 + aBit s3 + aBit s9) <= 1 ∧ dBit s1 * (aBit s1 + aBit s2 + aBit s4) <= 1 ∧ dBit s2 * (aBit s2 + aBit s3 + aBit s5) <= 1 ∧ dBit s3 * (aBit s3 + aBit s4 + aBit s6) <= 1 ∧ dBit s4 * (aBit s4 + aBit s5 + aBit s7) <= 1 ∧ dBit s5 * (aBit s5 + aBit s6 + aBit s8) <= 1 ∧ dBit s6 * (aBit s6 + aBit s7 + aBit s9) <= 1 ∧ dBit s7 * (aBit s7 + aBit s8) <= 1 ∧ dBit s8 * (aBit s8 + aBit s9) <= 1))

instance (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Decidable (Claim s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :=
  inferInstanceAs (Decidable (Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 → _))

theorem forall_fin4 {P : Fin 4 → Prop}
    (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) : ∀ x, P x := by
  exact Fin.cases h0 (Fin.cases h1 (Fin.cases h2 (Fin.cases h3 Fin.elim0)))

theorem block_0000 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0001 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0002 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0003 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0010 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0011 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0012 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0013 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0020 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0021 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0022 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0023 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0030 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0031 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0032 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0033 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 0 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0100 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0101 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0102 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0103 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0110 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0111 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0112 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0113 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0120 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0121 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0122 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0123 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0130 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0131 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0132 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0133 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 1 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0200 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0201 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0202 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0203 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0210 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0211 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0212 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0213 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0220 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0221 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0222 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0223 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0230 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0231 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0232 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0233 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 2 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0300 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0301 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0302 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0303 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0310 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0311 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0312 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0313 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0320 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0321 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0322 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0323 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0330 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0331 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0332 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_0333 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 0 3 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1000 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1001 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1002 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1003 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1010 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1011 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1012 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1013 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1020 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1021 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1022 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1023 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1030 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1031 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1032 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1033 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 0 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1100 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1101 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1102 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1103 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1110 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1111 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1112 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1113 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1120 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1121 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1122 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1123 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1130 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1131 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1132 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1133 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 1 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1200 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1201 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1202 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1203 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1210 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1211 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1212 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1213 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1220 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1221 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1222 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1223 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1230 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1231 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1232 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1233 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 2 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1300 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1301 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1302 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1303 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1310 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1311 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1312 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1313 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1320 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1321 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1322 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1323 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1330 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1331 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1332 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_1333 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 1 3 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2000 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2001 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2002 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2003 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2010 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2011 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2012 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2013 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2020 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2021 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2022 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2023 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2030 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2031 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2032 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2033 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 0 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2100 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2101 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2102 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2103 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2110 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2111 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2112 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2113 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2120 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2121 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2122 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2123 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2130 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2131 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2132 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2133 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 1 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2200 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2201 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2202 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2203 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2210 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2211 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2212 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2213 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2220 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2221 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2222 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2223 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2230 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2231 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2232 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2233 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 2 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2300 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2301 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2302 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2303 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2310 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2311 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2312 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2313 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2320 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2321 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2322 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2323 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2330 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2331 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2332 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_2333 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 2 3 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3000 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3001 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3002 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3003 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3010 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3011 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3012 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3013 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3020 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3021 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3022 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3023 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3030 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3031 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3032 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3033 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 0 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3100 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3101 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3102 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3103 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3110 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3111 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3112 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3113 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3120 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3121 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3122 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3123 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3130 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3131 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3132 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3133 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 1 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3200 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3201 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3202 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3203 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3210 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3211 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3212 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3213 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3220 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3221 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3222 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3223 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3230 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3231 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3232 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3233 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 2 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3300 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 0 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3301 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 0 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3302 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 0 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3303 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 0 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3310 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 1 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3311 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 1 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3312 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 1 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3313 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 1 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3320 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 2 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3321 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 2 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3322 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 2 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3323 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 2 3 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3330 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 3 0 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3331 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 3 1 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3332 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 3 2 s4 s5 s6 s7 s8 s9 := by decide

theorem block_3333 : ∀ s4 s5 s6 s7 s8 s9 : Fin 4,
    Claim 3 3 3 3 s4 s5 s6 s7 s8 s9 := by decide

theorem local_certificate : ∀ s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4, Claim s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (forall_fin4 (forall_fin4 (forall_fin4 (forall_fin4 block_0000 block_0001 block_0002 block_0003) (forall_fin4 block_0010 block_0011 block_0012 block_0013) (forall_fin4 block_0020 block_0021 block_0022 block_0023) (forall_fin4 block_0030 block_0031 block_0032 block_0033)) (forall_fin4 (forall_fin4 block_0100 block_0101 block_0102 block_0103) (forall_fin4 block_0110 block_0111 block_0112 block_0113) (forall_fin4 block_0120 block_0121 block_0122 block_0123) (forall_fin4 block_0130 block_0131 block_0132 block_0133)) (forall_fin4 (forall_fin4 block_0200 block_0201 block_0202 block_0203) (forall_fin4 block_0210 block_0211 block_0212 block_0213) (forall_fin4 block_0220 block_0221 block_0222 block_0223) (forall_fin4 block_0230 block_0231 block_0232 block_0233)) (forall_fin4 (forall_fin4 block_0300 block_0301 block_0302 block_0303) (forall_fin4 block_0310 block_0311 block_0312 block_0313) (forall_fin4 block_0320 block_0321 block_0322 block_0323) (forall_fin4 block_0330 block_0331 block_0332 block_0333))) (forall_fin4 (forall_fin4 (forall_fin4 block_1000 block_1001 block_1002 block_1003) (forall_fin4 block_1010 block_1011 block_1012 block_1013) (forall_fin4 block_1020 block_1021 block_1022 block_1023) (forall_fin4 block_1030 block_1031 block_1032 block_1033)) (forall_fin4 (forall_fin4 block_1100 block_1101 block_1102 block_1103) (forall_fin4 block_1110 block_1111 block_1112 block_1113) (forall_fin4 block_1120 block_1121 block_1122 block_1123) (forall_fin4 block_1130 block_1131 block_1132 block_1133)) (forall_fin4 (forall_fin4 block_1200 block_1201 block_1202 block_1203) (forall_fin4 block_1210 block_1211 block_1212 block_1213) (forall_fin4 block_1220 block_1221 block_1222 block_1223) (forall_fin4 block_1230 block_1231 block_1232 block_1233)) (forall_fin4 (forall_fin4 block_1300 block_1301 block_1302 block_1303) (forall_fin4 block_1310 block_1311 block_1312 block_1313) (forall_fin4 block_1320 block_1321 block_1322 block_1323) (forall_fin4 block_1330 block_1331 block_1332 block_1333))) (forall_fin4 (forall_fin4 (forall_fin4 block_2000 block_2001 block_2002 block_2003) (forall_fin4 block_2010 block_2011 block_2012 block_2013) (forall_fin4 block_2020 block_2021 block_2022 block_2023) (forall_fin4 block_2030 block_2031 block_2032 block_2033)) (forall_fin4 (forall_fin4 block_2100 block_2101 block_2102 block_2103) (forall_fin4 block_2110 block_2111 block_2112 block_2113) (forall_fin4 block_2120 block_2121 block_2122 block_2123) (forall_fin4 block_2130 block_2131 block_2132 block_2133)) (forall_fin4 (forall_fin4 block_2200 block_2201 block_2202 block_2203) (forall_fin4 block_2210 block_2211 block_2212 block_2213) (forall_fin4 block_2220 block_2221 block_2222 block_2223) (forall_fin4 block_2230 block_2231 block_2232 block_2233)) (forall_fin4 (forall_fin4 block_2300 block_2301 block_2302 block_2303) (forall_fin4 block_2310 block_2311 block_2312 block_2313) (forall_fin4 block_2320 block_2321 block_2322 block_2323) (forall_fin4 block_2330 block_2331 block_2332 block_2333))) (forall_fin4 (forall_fin4 (forall_fin4 block_3000 block_3001 block_3002 block_3003) (forall_fin4 block_3010 block_3011 block_3012 block_3013) (forall_fin4 block_3020 block_3021 block_3022 block_3023) (forall_fin4 block_3030 block_3031 block_3032 block_3033)) (forall_fin4 (forall_fin4 block_3100 block_3101 block_3102 block_3103) (forall_fin4 block_3110 block_3111 block_3112 block_3113) (forall_fin4 block_3120 block_3121 block_3122 block_3123) (forall_fin4 block_3130 block_3131 block_3132 block_3133)) (forall_fin4 (forall_fin4 block_3200 block_3201 block_3202 block_3203) (forall_fin4 block_3210 block_3211 block_3212 block_3213) (forall_fin4 block_3220 block_3221 block_3222 block_3223) (forall_fin4 block_3230 block_3231 block_3232 block_3233)) (forall_fin4 (forall_fin4 block_3300 block_3301 block_3302 block_3303) (forall_fin4 block_3310 block_3311 block_3312 block_3313) (forall_fin4 block_3320 block_3321 block_3322 block_3323) (forall_fin4 block_3330 block_3331 block_3332 block_3333))))

theorem joint_certificate (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4)
    (h : Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :
    12 * (aBit s9 + dBit s9 - 1) - aBit s9 * (dBit s8 + dBit s6)
      + jointPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= jointPotential s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (local_certificate s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 h).1

theorem density_certificate (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4)
    (h : Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :
    27 * (aBit s9 + dBit s9 - 1) - 1
      + densityPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= densityPotential s1 s2 s3 s4 s5 s6 s7 s8 s9 :=
  (local_certificate s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 h).2

def left27 : List Nat := [2, 3, 5, 6, 8, 11, 12, 14, 15, 17, 20, 21, 23, 26]
def right27 : List Nat := [0, 1, 4, 7, 9, 10, 13, 15, 16, 18, 19, 22, 24, 25]
def labels27 : List Nat := [0,1,3,9]

def sharpCheck : Bool :=
  decide (left27.length + right27.length = 28) &&
  left27.all (fun a => decide
    ((right27.filter (fun d => labels27.contains ((a+27-d)%27))).length <= 1)) &&
  right27.all (fun d => decide
    ((left27.filter (fun a => labels27.contains ((a+27-d)%27))).length <= 1)) &&
  decide ((left27.filter (fun a => right27.contains ((a+26)%27))).length +
    (left27.filter (fun a => right27.contains ((a+24)%27))).length = 12)

theorem sharp_witness : sharpCheck = true := by decide

#print axioms local_certificate
#print axioms joint_certificate
#print axioms density_certificate
#print axioms sharp_witness

end ChainJoint129
