import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ChainFirst129

def aBit (s : Fin 4) : Int := Int.ofNat (s.val % 2)
def dBit (s : Fin 4) : Int := Int.ofNat (s.val / 2)

def f0 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => 9

def f1 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 9
  | _ => 0

def f2 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => f0 s8
  | 2 => 0
  | _ => f1 s8

def f3 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => f0 s8
  | 2 => 0
  | _ => 0

def f4 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 8
  | 2 => 9
  | _ => 0

def f5 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f4 s8
  | _ => 0

def f6 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f2 s7 s8
  | 1 => f2 s7 s8
  | 2 => f3 s7 s8
  | _ => f5 s7 s8

def f7 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => 0
  | _ => f1 s8

def f8 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => f7 s7 s8
  | 2 => 0
  | _ => 0

def f9 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 8
  | _ => 0

def f10 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f9 s8
  | 2 => f1 s8
  | _ => 0

def f11 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => 0
  | 2 => f10 s7 s8
  | _ => 0

def f12 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f6 s6 s7 s8
  | 1 => f6 s6 s7 s8
  | 2 => f8 s6 s7 s8
  | _ => f11 s6 s7 s8

def f13 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def f14 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f3 s7 s8
  | 1 => f3 s7 s8
  | 2 => f13 s7 s8
  | _ => f5 s7 s8

def f15 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f13 s7 s8
  | 2 => f13 s7 s8
  | _ => f5 s7 s8

def f16 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => f15 s6 s7 s8
  | 2 => 0
  | _ => 0

def f17 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f9 s8
  | _ => 0

def f18 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f1 s8
  | _ => 0

def f19 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => f17 s7 s8
  | 2 => f18 s7 s8
  | _ => 0

def f20 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f15 s6 s7 s8
  | 1 => 0
  | 2 => f19 s6 s7 s8
  | _ => 0

def f21 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f12 s5 s6 s7 s8
  | 1 => f12 s5 s6 s7 s8
  | 2 => f16 s5 s6 s7 s8
  | _ => f20 s5 s6 s7 s8

def f22 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f2 s7 s8
  | 1 => f2 s7 s8
  | 2 => f3 s7 s8
  | _ => 0

def f23 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def f24 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f22 s6 s7 s8
  | 1 => f22 s6 s7 s8
  | 2 => f23 s6 s7 s8
  | _ => f11 s6 s7 s8

def f25 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f2 s7 s8
  | 1 => 0
  | 2 => f3 s7 s8
  | _ => 0

def f26 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f25 s6 s7 s8
  | 1 => f25 s6 s7 s8
  | 2 => f23 s6 s7 s8
  | _ => f11 s6 s7 s8

def f27 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f3 s7 s8
  | 1 => f3 s7 s8
  | 2 => f13 s7 s8
  | _ => 0

def f28 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f13 s7 s8
  | 2 => f13 s7 s8
  | _ => 0

def f29 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => f28 s6 s7 s8
  | 2 => 0
  | _ => 0

def f30 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => f26 s5 s6 s7 s8
  | 2 => f29 s5 s6 s7 s8
  | _ => 0

def f31 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f3 s7 s8
  | 1 => 0
  | 2 => f13 s7 s8
  | _ => 0

def f32 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 7
  | 2 => 8
  | _ => 0

def f33 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f32 s8
  | _ => 0

def f34 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => 0
  | 2 => f33 s7 s8
  | _ => 0

def f35 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => f18 s7 s8
  | _ => 0

def f36 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f31 s6 s7 s8
  | 1 => f34 s6 s7 s8
  | 2 => f35 s6 s7 s8
  | _ => 0

def f37 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f26 s5 s6 s7 s8
  | 1 => 0
  | 2 => f36 s5 s6 s7 s8
  | _ => 0

def f38 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f21 s4 s5 s6 s7 s8
  | 1 => f21 s4 s5 s6 s7 s8
  | 2 => f30 s4 s5 s6 s7 s8
  | _ => f37 s4 s5 s6 s7 s8

def f39 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f6 s6 s7 s8
  | 1 => f6 s6 s7 s8
  | 2 => f8 s6 s7 s8
  | _ => 0

def f40 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def f41 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f39 s5 s6 s7 s8
  | 1 => f39 s5 s6 s7 s8
  | 2 => f40 s5 s6 s7 s8
  | _ => f20 s5 s6 s7 s8

def f42 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f6 s6 s7 s8
  | 1 => 0
  | 2 => f8 s6 s7 s8
  | _ => 0

def f43 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f42 s5 s6 s7 s8
  | 1 => f42 s5 s6 s7 s8
  | 2 => f40 s5 s6 s7 s8
  | _ => f20 s5 s6 s7 s8

def f44 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f22 s6 s7 s8
  | 1 => f22 s6 s7 s8
  | 2 => f23 s6 s7 s8
  | _ => 0

def f45 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f25 s6 s7 s8
  | 1 => f25 s6 s7 s8
  | 2 => f23 s6 s7 s8
  | _ => 0

def f46 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => 0
  | 2 => 0
  | _ => 0

def f47 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => f45 s5 s6 s7 s8
  | 2 => f46 s5 s6 s7 s8
  | _ => 0

def f48 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f41 s4 s5 s6 s7 s8
  | 1 => f43 s4 s5 s6 s7 s8
  | 2 => f47 s4 s5 s6 s7 s8
  | _ => 0

def f49 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f22 s6 s7 s8
  | 1 => 0
  | 2 => f23 s6 s7 s8
  | _ => 0

def f50 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 7
  | 2 => 7
  | _ => 0

def f51 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f50 s8
  | 2 => f9 s8
  | _ => 0

def f52 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => 0
  | 2 => f51 s7 s8
  | _ => 0

def f53 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f25 s6 s7 s8
  | 1 => 0
  | 2 => f52 s6 s7 s8
  | _ => 0

def f54 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => 0
  | 2 => f35 s6 s7 s8
  | _ => 0

def f55 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f49 s5 s6 s7 s8
  | 1 => f53 s5 s6 s7 s8
  | 2 => f54 s5 s6 s7 s8
  | _ => 0

def f56 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f43 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f55 s4 s5 s6 s7 s8
  | _ => 0

def f57 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f38 s3 s4 s5 s6 s7 s8
  | 1 => f38 s3 s4 s5 s6 s7 s8
  | 2 => f48 s3 s4 s5 s6 s7 s8
  | _ => f56 s3 s4 s5 s6 s7 s8

def f58 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f12 s5 s6 s7 s8
  | 1 => f12 s5 s6 s7 s8
  | 2 => f16 s5 s6 s7 s8
  | _ => 0

def f59 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => 0
  | 2 => f29 s5 s6 s7 s8
  | _ => 0

def f60 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f58 s4 s5 s6 s7 s8
  | 1 => f58 s4 s5 s6 s7 s8
  | 2 => f59 s4 s5 s6 s7 s8
  | _ => f37 s4 s5 s6 s7 s8

def f61 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f12 s5 s6 s7 s8
  | 1 => 0
  | 2 => f16 s5 s6 s7 s8
  | _ => 0

def f62 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f61 s4 s5 s6 s7 s8
  | 1 => f61 s4 s5 s6 s7 s8
  | 2 => f59 s4 s5 s6 s7 s8
  | _ => f37 s4 s5 s6 s7 s8

def f63 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f39 s5 s6 s7 s8
  | 1 => f39 s5 s6 s7 s8
  | 2 => f40 s5 s6 s7 s8
  | _ => 0

def f64 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f42 s5 s6 s7 s8
  | 1 => f42 s5 s6 s7 s8
  | 2 => f40 s5 s6 s7 s8
  | _ => 0

def f65 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => 0
  | 2 => f46 s5 s6 s7 s8
  | _ => 0

def f66 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f63 s4 s5 s6 s7 s8
  | 1 => f64 s4 s5 s6 s7 s8
  | 2 => f65 s4 s5 s6 s7 s8
  | _ => 0

def f67 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f60 s3 s4 s5 s6 s7 s8
  | 1 => f62 s3 s4 s5 s6 s7 s8
  | 2 => f66 s3 s4 s5 s6 s7 s8
  | _ => 0

def f68 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f39 s5 s6 s7 s8
  | 1 => 0
  | 2 => f40 s5 s6 s7 s8
  | _ => 0

def f69 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 7
  | _ => 0

def f70 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f69 s8
  | 2 => f69 s8
  | _ => 0

def f71 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => f70 s7 s8
  | 2 => f17 s7 s8
  | _ => 0

def f72 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => 0
  | 2 => f71 s6 s7 s8
  | _ => 0

def f73 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f42 s5 s6 s7 s8
  | 1 => 0
  | 2 => f72 s5 s6 s7 s8
  | _ => 0

def f74 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => 0
  | 2 => f54 s5 s6 s7 s8
  | _ => 0

def f75 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f68 s4 s5 s6 s7 s8
  | 1 => f73 s4 s5 s6 s7 s8
  | 2 => f74 s4 s5 s6 s7 s8
  | _ => 0

def f76 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f62 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f75 s3 s4 s5 s6 s7 s8
  | _ => 0

def f77 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => f57 s2 s3 s4 s5 s6 s7 s8
  | 1 => f57 s2 s3 s4 s5 s6 s7 s8
  | 2 => f67 s2 s3 s4 s5 s6 s7 s8
  | _ => f76 s2 s3 s4 s5 s6 s7 s8

def f78 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 2
  | _ => 0

def f79 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f78 s8
  | _ => f1 s8

def f80 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 3
  | _ => 0

def f81 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f80 s8
  | _ => 0

def f82 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => f79 s7 s8
  | 2 => f81 s7 s8
  | _ => 0

def f83 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f6 s6 s7 s8
  | 1 => 0
  | 2 => f82 s6 s7 s8
  | _ => 0

def f84 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | _ => 0

def f85 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 5
  | _ => 0

def f86 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f84 s8
  | 2 => f85 s8
  | _ => 0

def f87 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 6
  | _ => 0

def f88 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f87 s8
  | _ => 0

def f89 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => f86 s7 s8
  | 2 => f88 s7 s8
  | _ => 0

def f90 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => 0
  | 2 => f89 s6 s7 s8
  | _ => 0

def f91 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f42 s5 s6 s7 s8
  | 1 => f83 s5 s6 s7 s8
  | 2 => f90 s5 s6 s7 s8
  | _ => f20 s5 s6 s7 s8

def f92 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => 0
  | 2 => f69 s8
  | _ => 0

def f93 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => f92 s7 s8
  | _ => 0

def f94 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => 0
  | 2 => f93 s6 s7 s8
  | _ => 0

def f95 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => f45 s5 s6 s7 s8
  | 2 => f94 s5 s6 s7 s8
  | _ => 0

def f96 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f41 s4 s5 s6 s7 s8
  | 1 => f91 s4 s5 s6 s7 s8
  | 2 => f95 s4 s5 s6 s7 s8
  | _ => 0

def f97 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f38 s3 s4 s5 s6 s7 s8
  | 1 => f38 s3 s4 s5 s6 s7 s8
  | 2 => f96 s3 s4 s5 s6 s7 s8
  | _ => f56 s3 s4 s5 s6 s7 s8

def f98 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | _ => 0

def f99 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f98 s8
  | _ => 0

def f100 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f13 s7 s8
  | 2 => f99 s7 s8
  | _ => f5 s7 s8

def f101 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => f81 s7 s8
  | _ => 0

def f102 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => f100 s6 s7 s8
  | 2 => f101 s6 s7 s8
  | _ => 0

def f103 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f12 s5 s6 s7 s8
  | 1 => 0
  | 2 => f102 s5 s6 s7 s8
  | _ => 0

def f104 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f84 s8
  | _ => 0

def f105 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 4
  | 2 => 5
  | _ => 0

def f106 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f105 s8
  | _ => 0

def f107 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f104 s7 s8
  | 2 => f106 s7 s8
  | _ => 0

def f108 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => f88 s7 s8
  | _ => 0

def f109 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => f107 s6 s7 s8
  | 2 => f108 s6 s7 s8
  | _ => 0

def f110 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => 0
  | 2 => f109 s5 s6 s7 s8
  | _ => 0

def f111 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f61 s4 s5 s6 s7 s8
  | 1 => f103 s4 s5 s6 s7 s8
  | 2 => f110 s4 s5 s6 s7 s8
  | _ => f37 s4 s5 s6 s7 s8

def f112 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f80 s8
  | 2 => f87 s8
  | _ => f1 s8

def f113 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => f112 s7 s8
  | 2 => f92 s7 s8
  | _ => 0

def f114 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f6 s6 s7 s8
  | 1 => 0
  | 2 => f113 s6 s7 s8
  | _ => 0

def f115 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 4
  | _ => 0

def f116 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f115 s8
  | 2 => f87 s8
  | _ => 0

def f117 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => f116 s7 s8
  | 2 => f92 s7 s8
  | _ => 0

def f118 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => 0
  | 2 => f117 s6 s7 s8
  | _ => 0

def f119 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f42 s5 s6 s7 s8
  | 1 => f114 s5 s6 s7 s8
  | 2 => f118 s5 s6 s7 s8
  | _ => 0

def f120 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => 0
  | 1 => 0
  | 2 => f17 s7 s8
  | _ => 0

def f121 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => 0
  | 2 => f120 s6 s7 s8
  | _ => 0

def f122 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => 0
  | 2 => f121 s5 s6 s7 s8
  | _ => 0

def f123 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f63 s4 s5 s6 s7 s8
  | 1 => f119 s4 s5 s6 s7 s8
  | 2 => f122 s4 s5 s6 s7 s8
  | _ => 0

def f124 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f60 s3 s4 s5 s6 s7 s8
  | 1 => f111 s3 s4 s5 s6 s7 s8
  | 2 => f123 s3 s4 s5 s6 s7 s8
  | _ => 0

def f125 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => f57 s2 s3 s4 s5 s6 s7 s8
  | 1 => f97 s2 s3 s4 s5 s6 s7 s8
  | 2 => f124 s2 s3 s4 s5 s6 s7 s8
  | _ => f76 s2 s3 s4 s5 s6 s7 s8

def f126 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f21 s4 s5 s6 s7 s8
  | 1 => f21 s4 s5 s6 s7 s8
  | 2 => f30 s4 s5 s6 s7 s8
  | _ => 0

def f127 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f41 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f47 s4 s5 s6 s7 s8
  | _ => 0

def f128 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f126 s3 s4 s5 s6 s7 s8
  | 1 => f126 s3 s4 s5 s6 s7 s8
  | 2 => f127 s3 s4 s5 s6 s7 s8
  | _ => f56 s3 s4 s5 s6 s7 s8

def f129 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f30 s4 s5 s6 s7 s8
  | _ => 0

def f130 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 0
  | 2 => 2
  | _ => 9

def f131 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => f130 s8
  | 2 => f80 s8
  | _ => 0

def f132 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f2 s7 s8
  | 1 => 0
  | 2 => f131 s7 s8
  | _ => 0

def f133 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 1
  | 2 => 5
  | _ => 0

def f134 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f133 s8
  | 2 => f87 s8
  | _ => 0

def f135 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => 0
  | 2 => f134 s7 s8
  | _ => 0

def f136 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f25 s6 s7 s8
  | 1 => f132 s6 s7 s8
  | 2 => f135 s6 s7 s8
  | _ => f11 s6 s7 s8

def f137 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => f28 s6 s7 s8
  | 2 => f93 s6 s7 s8
  | _ => 0

def f138 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => f136 s5 s6 s7 s8
  | 2 => f137 s5 s6 s7 s8
  | _ => 0

def f139 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f21 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f138 s4 s5 s6 s7 s8
  | _ => 0

def f140 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 3
  | 2 => 6
  | _ => 9

def f141 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => f140 s8
  | 2 => f69 s8
  | _ => 0

def f142 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f2 s7 s8
  | 1 => 0
  | 2 => f141 s7 s8
  | _ => 0

def f143 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 4
  | 2 => 6
  | _ => 0

def f144 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => 0
  | 1 => f143 s8
  | 2 => f69 s8
  | _ => 0

def f145 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f7 s7 s8
  | 1 => 0
  | 2 => f144 s7 s8
  | _ => 0

def f146 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f25 s6 s7 s8
  | 1 => f142 s6 s7 s8
  | 2 => f145 s6 s7 s8
  | _ => 0

def f147 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f44 s5 s6 s7 s8
  | 1 => f146 s5 s6 s7 s8
  | 2 => f121 s5 s6 s7 s8
  | _ => 0

def f148 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f41 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f147 s4 s5 s6 s7 s8
  | _ => 0

def f149 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f129 s3 s4 s5 s6 s7 s8
  | 1 => f139 s3 s4 s5 s6 s7 s8
  | 2 => f148 s3 s4 s5 s6 s7 s8
  | _ => f56 s3 s4 s5 s6 s7 s8

def f150 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f58 s4 s5 s6 s7 s8
  | 1 => f58 s4 s5 s6 s7 s8
  | 2 => f59 s4 s5 s6 s7 s8
  | _ => 0

def f151 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 2
  | 2 => 3
  | _ => 0

def f152 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f151 s8
  | _ => 0

def f153 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 5
  | 2 => 6
  | _ => 0

def f154 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f153 s8
  | _ => 0

def f155 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f152 s7 s8
  | 2 => f154 s7 s8
  | _ => f5 s7 s8

def f156 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f14 s6 s7 s8
  | 1 => f155 s6 s7 s8
  | 2 => f93 s6 s7 s8
  | _ => 0

def f157 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f12 s5 s6 s7 s8
  | 1 => 0
  | 2 => f156 s5 s6 s7 s8
  | _ => 0

def f158 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 3
  | 2 => 4
  | _ => 0

def f159 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f158 s8
  | _ => 0

def f160 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f159 s7 s8
  | 2 => f154 s7 s8
  | _ => 0

def f161 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => f160 s6 s7 s8
  | 2 => f93 s6 s7 s8
  | _ => 0

def f162 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => 0
  | 2 => f161 s5 s6 s7 s8
  | _ => 0

def f163 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f61 s4 s5 s6 s7 s8
  | 1 => f157 s4 s5 s6 s7 s8
  | 2 => f162 s4 s5 s6 s7 s8
  | _ => 0

def f164 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f63 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f74 s4 s5 s6 s7 s8
  | _ => 0

def f165 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f150 s3 s4 s5 s6 s7 s8
  | 1 => f163 s3 s4 s5 s6 s7 s8
  | 2 => f164 s3 s4 s5 s6 s7 s8
  | _ => 0

def f166 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => f128 s2 s3 s4 s5 s6 s7 s8
  | 1 => f149 s2 s3 s4 s5 s6 s7 s8
  | 2 => f165 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def f167 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f129 s3 s4 s5 s6 s7 s8
  | 1 => f129 s3 s4 s5 s6 s7 s8
  | 2 => f127 s3 s4 s5 s6 s7 s8
  | _ => f56 s3 s4 s5 s6 s7 s8

def f168 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f58 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f59 s4 s5 s6 s7 s8
  | _ => 0

def f169 (s8 : Fin 4) : Int :=
  match s8.val with
  | 0 => 0
  | 1 => 6
  | 2 => 7
  | _ => 0

def f170 (s7 s8 : Fin 4) : Int :=
  match s7.val with
  | 0 => f0 s8
  | 1 => 0
  | 2 => f169 s8
  | _ => 0

def f171 (s6 s7 s8 : Fin 4) : Int :=
  match s6.val with
  | 0 => f13 s7 s8
  | 1 => f170 s7 s8
  | 2 => f170 s7 s8
  | _ => 0

def f172 (s5 s6 s7 s8 : Fin 4) : Int :=
  match s5.val with
  | 0 => f27 s6 s7 s8
  | 1 => f171 s6 s7 s8
  | 2 => f120 s6 s7 s8
  | _ => 0

def f173 (s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s4.val with
  | 0 => f24 s5 s6 s7 s8
  | 1 => 0
  | 2 => f172 s5 s6 s7 s8
  | _ => 0

def f174 (s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s3.val with
  | 0 => f61 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f173 s4 s5 s6 s7 s8
  | _ => 0

def f175 (s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s2.val with
  | 0 => f168 s3 s4 s5 s6 s7 s8
  | 1 => f174 s3 s4 s5 s6 s7 s8
  | 2 => f164 s3 s4 s5 s6 s7 s8
  | _ => 0

def f176 (s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s1.val with
  | 0 => f167 s2 s3 s4 s5 s6 s7 s8
  | 1 => 0
  | 2 => f175 s2 s3 s4 s5 s6 s7 s8
  | _ => 0

def f177 (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int :=
  match s0.val with
  | 0 => f77 s1 s2 s3 s4 s5 s6 s7 s8
  | 1 => f125 s1 s2 s3 s4 s5 s6 s7 s8
  | 2 => f166 s1 s2 s3 s4 s5 s6 s7 s8
  | _ => f176 s1 s2 s3 s4 s5 s6 s7 s8

def firstPotential (s0 s1 s2 s3 s4 s5 s6 s7 s8 : Fin 4) : Int := f177 s0 s1 s2 s3 s4 s5 s6 s7 s8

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
    (9 * (aBit s9 + dBit s9 - 1) - aBit s9 * dBit s8
       + firstPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= firstPotential s1 s2 s3 s4 s5 s6 s7 s8 s9) ∧
    (27 * (aBit s9 + dBit s9 - 1) - 1
       + densityPotential s0 s1 s2 s3 s4 s5 s6 s7 s8 <= densityPotential s1 s2 s3 s4 s5 s6 s7 s8 s9)

instance (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Decidable (Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :=
  inferInstanceAs (Decidable (aBit s1 * (dBit s1 + dBit s0) <= 1 ∧ aBit s2 * (dBit s2 + dBit s1) <= 1 ∧ aBit s3 * (dBit s3 + dBit s2 + dBit s0) <= 1 ∧ aBit s4 * (dBit s4 + dBit s3 + dBit s1) <= 1 ∧ aBit s5 * (dBit s5 + dBit s4 + dBit s2) <= 1 ∧ aBit s6 * (dBit s6 + dBit s5 + dBit s3) <= 1 ∧ aBit s7 * (dBit s7 + dBit s6 + dBit s4) <= 1 ∧ aBit s8 * (dBit s8 + dBit s7 + dBit s5) <= 1 ∧ aBit s9 * (dBit s9 + dBit s8 + dBit s6 + dBit s0) <= 1 ∧ dBit s0 * (aBit s0 + aBit s1 + aBit s3 + aBit s9) <= 1 ∧ dBit s1 * (aBit s1 + aBit s2 + aBit s4) <= 1 ∧ dBit s2 * (aBit s2 + aBit s3 + aBit s5) <= 1 ∧ dBit s3 * (aBit s3 + aBit s4 + aBit s6) <= 1 ∧ dBit s4 * (aBit s4 + aBit s5 + aBit s7) <= 1 ∧ dBit s5 * (aBit s5 + aBit s6 + aBit s8) <= 1 ∧ dBit s6 * (aBit s6 + aBit s7 + aBit s9) <= 1 ∧ dBit s7 * (aBit s7 + aBit s8) <= 1 ∧ dBit s8 * (aBit s8 + aBit s9) <= 1))

instance (s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 : Fin 4) : Decidable (Claim s0 s1 s2 s3 s4 s5 s6 s7 s8 s9) :=
  inferInstanceAs (Decidable (Legal s0 s1 s2 s3 s4 s5 s6 s7 s8 s9 → _))

theorem forall_fin4 {P : Fin 4 → Prop}
    (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) : ∀ x, P x := by
  exact Fin.cases h0 (Fin.cases h1 (Fin.cases h2 (Fin.cases h3 (fun i => Fin.elim0 i))))

def left27 : List Nat := [2, 3, 5, 6, 8, 11, 12, 14, 15, 17, 20, 21, 23, 26]
def right27 : List Nat := [0, 1, 4, 7, 9, 10, 13, 15, 16, 18, 19, 22, 24, 25]
def labels27 : List Nat := [0,1,3,9]

def sharpCheck : Bool :=
  decide (left27.length + right27.length = 28) &&
  left27.all (fun a => decide
    ((right27.filter (fun d => labels27.contains ((a+27-d)%27))).length <= 1)) &&
  right27.all (fun d => decide
    ((left27.filter (fun a => labels27.contains ((a+27-d)%27))).length <= 1)) &&
  decide ((left27.filter (fun a => right27.contains ((a+26)%27))).length = 9)

theorem sharp_witness : sharpCheck = true := by decide

#print axioms sharp_witness

end ChainFirst129
