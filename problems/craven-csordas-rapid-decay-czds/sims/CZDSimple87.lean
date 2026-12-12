import Std
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast
set_option exponentiation.threshold 1000
namespace Agent87CZDS

def q : List Int := [101,-1600,8400,-16000,10000]
def p : List Int := [248987860151847933149,-717156752912613308800,1036724195601690195600,-894845876882445488000,324528130619149957500]
def numer : List Int := [1,11,779,653819,33441266084]
def denom : List Int := [1,2,39,14833,440228607]
def scale : Int := 2465226338137108249

theorem exact_inverse : List.zipWith (·*·) p numer = List.zipWith (fun a b => scale*a*b) q denom := by decide

theorem negative_value : p.sum = -1762443422370710551 ∧ 2*p.sum < -scale := by decide

theorem endpoints_and_degree : p.head? = some 248987860151847933149 ∧ p.getLast? = some 324528130619149957500 ∧ p.length = 5 ∧ q.length = 5 := by decide

theorem positive_weight_bound : List.zipWith (·-·) numer denom = [0,9,740,638986,33001037477] := by decide

section Ring
variable {F : Type} [CommRing F]
def eval (cs : List Nat) (x : F) : F := match cs with
  | [] => 0
  | a::as => (a:F) + x * eval as x

theorem square_identity (x : F) : eval [101,1600,8400,16000,10000] x = 100*(10*x^2+8*x+1)^2+1 := by
  simp [eval]
  grind
end Ring
section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]
theorem quartic_positive (x : F) : 0 < eval [101,1600,8400,16000,10000] x := by
  rw [square_identity]
  have hs : 0 ≤ (10*x^2+8*x+1)^2 := OrderedRing.sq_nonneg
  grind
end Ordered

-- The first five ordinary EGF tail coefficients from the q-difference recurrence.
def eNum : List Nat := [1,1,19,6859,47045881]
def eDen : List Nat := [1,1,39,44499,1320685821]
def recurrence (k : Nat) : Bool :=
  eNum[k]! * eDen[k-1]! * (20^k-19^k) == eNum[k-1]! * eDen[k]! * 19^(k-1)
theorem geometric_coefficients : (List.range 4).all (fun k => recurrence (k+1)) = true := by decide
-- Multiplying (1+2z)(1+5z/2) E(z), then multiplying by k!.
def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1
def ordinary (k : Nat) : Nat × Nat :=
  let a := eNum[k]!; let b := eDen[k]!
  let c := if k ≥ 1 then eNum[k-1]! else 0
  let d := if k ≥ 1 then eDen[k-1]! else 1
  let e := if k ≥ 2 then eNum[k-2]! else 0
  let f := if k ≥ 2 then eDen[k-2]! else 1
  (2*a*d*f + 9*c*b*f + 10*e*b*d, 2*b*d*f)
theorem coefficient_weights : (List.range 5).all (fun k =>
  (Int.ofNat ((ordinary k).1 * fact k))*denom[k]! ==
    numer[k]!*(Int.ofNat (ordinary k).2)) = true := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem geometric_tail_bound : 19^500 * (10^11 : Nat) < 20^500 := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem prefix_separation : 20^500 < (10^15 : Nat) * 19^499 := by decide

theorem perturbation_arithmetic : (864 : Nat)*2*10^7 < 10^11 ∧
  2*36101 < 10^7 := by decide

#print axioms exact_inverse
#print axioms negative_value
#print axioms endpoints_and_degree
#print axioms positive_weight_bound
#print axioms square_identity
#print axioms quartic_positive
#print axioms geometric_coefficients
#print axioms coefficient_weights
#print axioms geometric_tail_bound
#print axioms prefix_separation
#print axioms perturbation_arithmetic
end Agent87CZDS
