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

def sub5 (a b : Nat) : Nat := (a + 5 - (b % 5)) % 5
def coeffPoly (e t : Nat) : Nat :=
  match e with
  | 0 => sub5 1 (t^4)
  | 1 => (((sub5 2 t) * (sub5 3 t) * (sub5 4 t)) % 5)
  | 2 => (((sub5 3 t) * (sub5 4 t) * 3) % 5)
  | 3 => sub5 4 t
  | 4 => 1
  | _ => 0
def coeffTable (e t : Nat) : Nat :=
  match e with
  | 0 => if t == 0 then 1 else 0
  | 1 => if t == 0 then 4 else if t == 1 then 1 else 0
  | 2 => if t == 0 then 1 else if t == 1 then 3 else if t == 2 then 1 else 0
  | 3 => if t == 0 then 4 else if t == 1 then 3 else if t == 2 then 2 else if t == 3 then 1 else 0
  | 4 => if t < 5 then 1 else 0
  | _ => 0

theorem coefficient_function_table : ∀ e t : Fin 5, coeffPoly e.val t.val = coeffTable e.val t.val := by decide

theorem row_total_contradiction (c1 c2 c3 : Nat)
    (_h1 : c1 < 5) (_h2 : c2 < 5) (_h3 : c3 < 5)
    (hcross : (c1 + c2 + c3) % 5 = 1)
    (htotal : (4 * (c1 + c2 + c3)) % 5 = 2) : False := by
  omega

#print axioms cross_row_equation_forces_constant
#print axioms row_total_contradiction
#print axioms coefficient_function_table
end FamilyBProductNonzero15
