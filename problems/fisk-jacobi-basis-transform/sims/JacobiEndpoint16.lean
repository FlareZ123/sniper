import Std
open Lean.Grind Std
attribute [local instance] Lean.Grind.Semiring.natCast Lean.Grind.Ring.intCast

namespace JacobiEndpoint16

-- For a monomial t^k, the Jacobi endpoint value is
-- P_k^(alpha,beta)(1) = rise(alpha+1,k)/k!.
-- We avoid division by scaling the evaluation of t^k(t-r)^n
-- by the positive factorial (n+k)!.
section Ring
variable {A : Type} [CommRing A]

def rise (a : A) : Nat → A
  | 0 => 1
  | n+1 => rise a n * (a + (n : A))

def fall (a : A) : Nat → A
  | 0 => 1
  | n+1 => fall a n * (a - (n : A))

def endpoint (a r : A) : Nat → Nat → A
  | 0, k => rise (a+1) k
  | n+1, k => endpoint a r n (k+1) - r * ((n : A)+(k : A)+1) * endpoint a r n k

-- Universal finite-difference identity, all n and k.  At k=0,
-- this is exactly n! times the endpoint value of (t-1)^n.
theorem endpoint_one (a : A) (n k : Nat) :
    endpoint a 1 n k = fall a n * rise (a+1) k := by
  induction n generalizing k with
  | zero => simp [endpoint, fall]; grind
  | succ n ih =>
    simp only [endpoint, fall, ih, rise]
    grind

theorem endpoint_zero_index (a : A) (n : Nat) :
    endpoint a 1 n 0 = fall a n := by
  rw [endpoint_one]
  simp [rise]; grind

-- General denominator (a)_(n+k), numerator (b)_k.  This is the
-- normalized left-endpoint functional after input reflection.
def ratioDiff (a b : A) : Nat → Nat → A
  | 0, k => rise b k
  | n+1, k => ratioDiff a b n (k+1) - (a+(n : A)+(k : A))*ratioDiff a b n k

theorem ratio_diff_formula (a b : A) (n k : Nat) :
    ratioDiff a b n k = fall (b-a) n * rise b k := by
  induction n generalizing k with
  | zero => simp [ratioDiff, fall]; grind
  | succ n ih =>
    simp only [ratioDiff, fall, ih, rise]
    grind

theorem ratio_diff_zero_index (a b : A) (n : Nat) :
    ratioDiff a b n 0 = fall (b-a) n := by
  rw [ratio_diff_formula]
  simp [rise]; grind

-- Reflected endpoint: the factors in a positive-leading polynomial
-- are positive at x=1 if all real roots are <1.
def factorEval (c x : A) : List A → A
  | [] => c
  | r :: rs => (x-r) * factorEval c x rs
end Ring

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
  [IsLinearOrder A] [OrderedRing A]

theorem rise_pos (a : A) (ha : 0 < a) (n : Nat) : 0 < rise a n := by
  induction n with
  | zero => simp [rise]; grind
  | succ n ih =>
    simp only [rise]
    have h : 0 ≤ (n : A) := OrderedRing.natCast_nonneg
    exact OrderedRing.mul_pos ih (by grind)

theorem fall_pos (a : A) (n : Nat)
    (h : ∀ i : Nat, i < n → (i : A) < a) : 0 < fall a n := by
  induction n with
  | zero => simp [fall]; grind
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp only [fall]
    exact OrderedRing.mul_pos hp (by grind)

theorem negative_endpoint_between_integers (a : A) (m : Nat)
    (hm : (m : A) < a) (hm' : a < (m : A)+1) :
    endpoint a 1 (m+2) 0 < 0 := by
  rw [endpoint_zero_index]
  have hp : 0 < fall a (m+1) := by
    apply fall_pos
    intro i hi
    have hi' : i ≤ m := by omega
    have hc : (i : A) ≤ (m : A) := OrderedRing.natCast_le_natCast_of_le i m hi'
    grind
  change fall a (m+1) * (a - ((m+1 : Nat) : A)) < 0
  have hneg : a - ((m+1 : Nat) : A) < 0 := by
    grind
  have h := OrderedRing.mul_pos hp (show 0 < -(a-((m+1 : Nat) : A)) by grind)
  grind

theorem negative_endpoint_negative_parameter (a : A) (ha : a < 0) :
    endpoint a 1 1 0 < 0 := by
  rw [endpoint_zero_index]
  simp [fall]
  grind

theorem normalized_obstruction_noninteger (a b : A) (m : Nat)
    (hm : (m : A) < b-a) (hm' : b-a < (m : A)+1) :
    ratioDiff a b (m+2) 0 < 0 := by
  rw [ratio_diff_zero_index]
  have h := negative_endpoint_between_integers (b-a) m hm hm'
  rwa [endpoint_zero_index] at h

theorem normalized_obstruction_negative_difference (a b : A) (h : b<a) :
    ratioDiff a b 1 0 < 0 := by
  rw [ratio_diff_zero_index]
  have hn := negative_endpoint_negative_parameter (b-a) (by grind)
  rwa [endpoint_zero_index] at hn

theorem positive_factor_eval (c : A) (rs : List A) (hc : 0 < c)
    (h : ∀ r ∈ rs, r < 1) : 0 < factorEval c 1 rs := by
  induction rs with
  | nil => exact hc
  | cons r rs ih =>
    have hr := h r (by simp)
    have hh := ih (fun z hz => h z (by simp [hz]))
    exact OrderedRing.mul_pos (by grind) hh

-- For the usual admissible Jacobi parameters alpha,beta>-1,
-- (n+alpha+beta+1)_n is positive for every n>=1, so the
-- leading coefficient of P_n has positive sign.
theorem jacobi_leading_numerator_pos (a b : A) (n : Nat)
    (ha : -1 < a) (hb : -1 < b) (hn : 0 < n) :
    0 < rise ((n : A)+a+b+1) n := by
  apply rise_pos
  have hnat : (1 : A) ≤ (n : A) := by
    have h : ((1 : Nat) : A) ≤ (n : A) := OrderedRing.natCast_le_natCast_of_le 1 n (by omega)
    grind
  grind
end Ordered

#print axioms endpoint_one
#print axioms endpoint_zero_index
#print axioms ratio_diff_formula
#print axioms ratio_diff_zero_index
#print axioms normalized_obstruction_noninteger
#print axioms normalized_obstruction_negative_difference
#print axioms rise_pos
#print axioms fall_pos
#print axioms negative_endpoint_between_integers
#print axioms negative_endpoint_negative_parameter
#print axioms positive_factor_eval
#print axioms jacobi_leading_numerator_pos
end JacobiEndpoint16
