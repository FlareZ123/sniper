import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Base 8 fields: digits 0..3 and sentinel 4. No cross-field borrow.
def enc (a b c d e f : UInt32) : UInt32 := a + 8*b + 64*c + 512*d + 4096*e + 32768*f
def mark : UInt32 := enc 4 4 4 4 4 4
def dvd (g x : UInt32) : Bool := ((mark+x-g) &&& mark) == mark
def I : List UInt32 := [enc 1 0 0 1 0 0,enc 0 1 0 1 0 0,enc 0 0 1 1 0 0,enc 1 0 1 0 1 0,enc 1 0 0 0 0 1,enc 0 1 1 0 0 1,enc 0 0 0 1 0 1]
def B : List UInt32 := [enc 1 0 0 1 0 0,enc 1 0 1 0 1 0,enc 1 0 0 0 0 1,enc 0 1 1 0 0 1,enc 0 0 0 1 0 1]
def mul (A C : List UInt32) : List UInt32 := A.flatMap (fun x => C.map (x+·))
def memI (A : List UInt32) (x : UInt32) : Bool := A.any (fun y => dvd y x)
def K0 := (mul B (mul B B)).eraseDups
def K1 := (mul I (mul B B)).eraseDups
def K2 := (mul I (mul I B)).eraseDups
def K3 := (mul I (mul I I)).eraseDups
def units : List UInt32 := [4096,1,8,64,512,32768]
def socle (A : List UInt32) (x : UInt32) : Bool := !memI A x && units.all (fun e => memI A (x+e))
def slice (a b c : UInt32) : List UInt32 := [0,1,2].flatMap fun d => [0,1,2].flatMap fun e => [0,1,2].map fun f => enc a b c d e f

def v := enc 1 1 1 2 0 1
theorem witness : socle K1 v = true ∧ memI K2 v = true := by decide
theorem no_K0_000 : (slice 0 0 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_001 : (slice 0 0 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_002 : (slice 0 0 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_010 : (slice 0 1 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_011 : (slice 0 1 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_012 : (slice 0 1 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_020 : (slice 0 2 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_021 : (slice 0 2 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_022 : (slice 0 2 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_100 : (slice 1 0 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_101 : (slice 1 0 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_102 : (slice 1 0 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_110 : (slice 1 1 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_111 : (slice 1 1 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_112 : (slice 1 1 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_120 : (slice 1 2 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_121 : (slice 1 2 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_122 : (slice 1 2 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_200 : (slice 2 0 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_201 : (slice 2 0 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_202 : (slice 2 0 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_210 : (slice 2 1 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_211 : (slice 2 1 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_212 : (slice 2 1 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_220 : (slice 2 2 0).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_221 : (slice 2 2 1).all (fun x => !socle K0 x) = true := by decide
theorem no_K0_222 : (slice 2 2 2).all (fun x => !socle K0 x) = true := by decide
theorem no_K3_000 : (slice 0 0 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_001 : (slice 0 0 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_002 : (slice 0 0 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_010 : (slice 0 1 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_011 : (slice 0 1 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_012 : (slice 0 1 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_020 : (slice 0 2 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_021 : (slice 0 2 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_022 : (slice 0 2 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_100 : (slice 1 0 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_101 : (slice 1 0 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_102 : (slice 1 0 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_110 : (slice 1 1 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_111 : (slice 1 1 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_112 : (slice 1 1 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_120 : (slice 1 2 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_121 : (slice 1 2 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_122 : (slice 1 2 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_200 : (slice 2 0 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_201 : (slice 2 0 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_202 : (slice 2 0 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_210 : (slice 2 1 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_211 : (slice 2 1 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_212 : (slice 2 1 2).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_220 : (slice 2 2 0).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_221 : (slice 2 2 1).all (fun x => !socle K3 x) = true := by decide
theorem no_K3_222 : (slice 2 2 2).all (fun x => !socle K3 x) = true := by decide
#print axioms witness
#print axioms no_K0_222
#print axioms no_K3_222
