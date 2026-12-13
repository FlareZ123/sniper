import Std
namespace FamilyBProductNonzero15

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def hval (code i : Nat) : Nat := (code / 5^i) % 5
def xor2 (x y : Nat) : Nat := Nat.xor x y
def fval (code _f0 g0 x : Nat) : Nat := (11 - g0 - hval code x) % 5
def gval (code f0 _g0 y : Nat) : Nat := (11 - f0 - hval code y) % 5
def valid (code f0 g0 : Nat) : Bool :=
  (List.range 4).all (fun x =>
    (List.range 4).all (fun y =>
      (fval code f0 g0 x + gval code f0 g0 y + hval code (xor2 x y)) % 5 == 1))
def nonconstant (code : Nat) : Bool :=
  hval code 0 != hval code 1 || hval code 0 != hval code 2 || hval code 0 != hval code 3
def hasNonconstantSolution : Bool :=
  (List.range 625).any (fun code =>
    nonconstant code &&
    (List.range 5).any (fun f0 =>
      (List.range 5).any (fun g0 => valid code f0 g0)))

theorem cross_row_equation_forces_constant : hasNonconstantSolution = false := by decide

theorem row_total_contradiction (c1 c2 c3 : Nat)
    (_h1 : c1 < 5) (_h2 : c2 < 5) (_h3 : c3 < 5)
    (hcross : (c1 + c2 + c3) % 5 = 1)
    (htotal : (4 * (c1 + c2 + c3)) % 5 = 2) : False := by
  omega

#print axioms cross_row_equation_forces_constant
#print axioms row_total_contradiction
end FamilyBProductNonzero15
