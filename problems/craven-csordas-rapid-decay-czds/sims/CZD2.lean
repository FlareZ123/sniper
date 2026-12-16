import Std

namespace Agent2CZD
open Lean.Grind
open Std

-- Ascending integer coefficients of the two reciprocal-operator witnesses.
def pHalf : List Int := [-927497080,12228241414,-34568183479,37225372659,
  -19268160371,5392184958,-867451071,82211776,-4550656,139640,-2072,10]
def pOne : List Int := [207,-671,407,-59,1]

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

-- D = product_{j=0}^{m}(b*j^2+a), a strictly positive common denominator.
def denominator (a b m : Nat) : Nat :=
  ((List.range (m+1)).map fun j => b*j*j+a).foldl (·*·) 1

-- D/(b*k^2+a), using the product with the kth term omitted, not division.
def otherFactors (a b m k : Nat) : Nat :=
  ((List.range (m+1)).map fun j => if j == k then 1 else b*j*j+a).foldl (·*·) 1

-- D/gamma_k for gamma_k=(k^2+a/b)/k!.
def moment (a b m k : Nat) : Int := (b*factorial k*otherFactors a b m k : Nat)

def scaledImage (a b m : Nat) (p : List Int) : Int :=
  ((p.zipIdx).flatMap fun (c,i) => (p.zipIdx).map fun (d,j) =>
    c*d*moment a b m (i+j)).foldl (·+·) 0 + moment a b m 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem corrected_1996_witness : scaledImage 1 4 22 pHalf < 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem simple_zero_negative : scaledImage 1 1 8 pOne < 0 := by decide

theorem denominator_half_pos : 0 < denominator 1 4 22 := by decide
theorem denominator_one_pos : 0 < denominator 1 1 8 := by decide
theorem degree_half : pHalf.length = 12 ∧ pHalf.getLast? = some 10 := by decide
theorem degree_one : pOne.length = 5 ∧ pOne.getLast? = some 1 := by decide

-- The literal printed sequence, after division by k!, already fails Turan:
-- (1/4)^2 < (1/4)*(9/8) iff 2 < 9 after multiplication by 32.
theorem printed_not_multiplier : (2:Int) < 9 := by decide
-- 4*(8/9)-4^2 = -112/9, after multiplication by 9.
theorem printed_hankel : (4:Int)*8-9*4^2 = -112 := by decide

section Ring
variable {F : Type} [Field F]

-- Correct coefficient before dividing: (z+1/2)^2 exp(z).
theorem corrected_coefficient (k : F) : k*(k-1)+k+1/4 = k^2+1/4 := by grind

-- Clearing denominators in (k^2+t)/(k!)^2 = t/(k!)^2 + 1/((k-1)!)^2.
theorem bessel_factor_cleared (k f t : F) :
  (k^2+t)*f^2 = t*f^2 + (k*f)^2 := by grind
end Ring

#print axioms corrected_1996_witness
#print axioms simple_zero_negative
#print axioms denominator_half_pos
#print axioms denominator_one_pos
#print axioms degree_half
#print axioms degree_one
#print axioms printed_not_multiplier
#print axioms printed_hankel
#print axioms corrected_coefficient
#print axioms bessel_factor_cleared
end Agent2CZD
