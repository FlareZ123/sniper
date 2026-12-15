import Std
open Lean.Grind

namespace ContactAlgebra22

-- The disjoint-edge graph of K5: P^2 + P = 2I + J.
def edge : Fin 10 → Nat × Nat
  | 0 => (0,1) | 1 => (0,2) | 2 => (0,3) | 3 => (0,4)
  | 4 => (1,2) | 5 => (1,3) | 6 => (1,4) | 7 => (2,3)
  | 8 => (2,4) | 9 => (3,4)
def adj (i j : Fin 10) : Int :=
  let (a,b) := edge i
  let (c,d) := edge j
  if a != c && a != d && b != c && b != d then 1 else 0
def sum10 (f : Fin 10 → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9

theorem petersen_identity : ∀ i j : Fin 10,
    sum10 (fun k => adj i k * adj k j) + adj i j =
      (if i = j then 2 else 0) + 1 := by decide +kernel

theorem petersen_inverse_scaled : ∀ i j : Fin 10,
    sum10 (fun k => adj i k * (3 * adj k j + (if k = j then 3 else 0) - 1)) =
      (if i = j then 6 else 0) := by decide +kernel

theorem petersen_degree : ∀ i : Fin 10, sum10 (adj i) = 3 := by decide +kernel

variable {F : Type} [Field F]

theorem contact_norm_elimination (d t : F) :
  2*t*(25+180*d+26*t)-3*(20*d+3*t)^2 =
    25*(t*t+2*t-48*d*d) := by grind

-- Completing the square for the anchored two-contact average.
theorem anchor_two_square (q t b : F) :
  (1+(1+2*t)*q)*(q*(1-(1+t)*b)^2+b*b*(1-t*t*q)) =
    ((1+(1+2*t)*q)*b-q*(1+t))^2+q*(1-t*t*q) := by grind

theorem pair_half_threshold (q : F) :
  1+3*q-9*q*(1-q)=(1-3*q)^2 := by grind

-- One-anchor variance term after the weighted two-point lemma (factor 1/3).
theorem anchor_one_square (t b : F) :
  (3*(1+t)^2+1-t*t)*(3*(1-(1+t)*b)^2+b*b*(1-t*t)) =
    ((3*(1+t)^2+1-t*t)*b-3*(1+t))^2+3*(1-t*t) := by grind

theorem anchor_one_ratio (t : F) :
  (4+2*t)*(1-t*t) = (1-t)*(3*(1+t)^2+1-t*t) := by grind

theorem pair_weight_sum_square (a : F) :
  1-(4*a*a+(2-4*a)*(1-a))=(4*a-1)*(1-2*a) := by grind

theorem low_ratio_constants :
  (1:Rat)-(9/8)*(6/7) > ((3/19)/(1-3/19))^2 ∧
  (7/19:Rat)^2+4*(3/19)^2=85/361 ∧ (85/361:Rat)<1/4 ∧
  (3/28:Rat)<42/383 ∧ (7/3:Rat)*(3/28)=1/4 ∧
  (5/4:Rat)+(3/28)/3-((27/2)*(3/28))/3=45/56 := by decide +kernel

theorem determinant_positive : (178518475:Rat)/550731776>0 := by decide +kernel

#print axioms petersen_identity
#print axioms petersen_inverse_scaled
#print axioms petersen_degree
#print axioms contact_norm_elimination
#print axioms anchor_two_square
#print axioms pair_half_threshold
#print axioms anchor_one_square
#print axioms anchor_one_ratio
#print axioms pair_weight_sum_square
#print axioms low_ratio_constants
#print axioms determinant_positive
end ContactAlgebra22
