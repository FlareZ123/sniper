import Lean

/-!
Independent all-length algebra for Agent 108's continuant count.

This file proves the finite forced-path telescoping identity and the precise
noncancellation step: if a forced unit divided by 3K is a difference of actual
rational entries cleared by L, then 3K divides L.

The source construction must still establish that its literal entry difference
satisfies these finite recurrence hypotheses. Graph construction, positivity,
global Erdos equality, coprimality, and the asymptotic count are not formalized
here. No numerical instances or native evaluation are used.
-/

namespace ContinuantExtraction34

open Lean.Grind

theorem finite_forced_continuant_identity
    {F : Type} [CommRing F]
    (w K x : Nat → F) (delta : F)
    (hK0 : K 0 = 1) (hK1 : K 1 = w 1)
    (hfirst : w 1*x 1+x 2 = delta) :
    ∀ n : Nat,
      (∀ i : Nat, i < n → K (i+2) = w (i+2)*K (i+1)-K i) →
      (∀ i : Nat, i < n → x (i+1)+w (i+2)*x (i+2)+x (i+3) = 0) →
      K (n+1)*x (n+1)+K n*x (n+2) = (-1 : F)^n*delta := by
  intro n
  induction n with
  | zero =>
    intro _ _
    have hp := Semiring.pow_zero (-1 : F)
    grind
  | succ n ih =>
    intro hk hr
    have hprev := ih
      (fun i hi => hk i (Nat.lt_trans hi (Nat.lt_succ_self n)))
      (fun i hi => hr i (Nat.lt_trans hi (Nat.lt_succ_self n)))
    have hnextK := hk n (Nat.lt_succ_self n)
    have hnextx := hr n (Nat.lt_succ_self n)
    have hp := Semiring.pow_succ (-1 : F) n
    grind

theorem rational_far_end_unit
    (n : Nat) (w K x : Nat → Rat)
    (hK0 : K 0 = 1) (hK1 : K 1 = w 1)
    (hfirst : w 1*x 1+x 2 = (1 : Rat)/3)
    (hk : ∀ i : Nat, i < n → K (i+2) = w (i+2)*K (i+1)-K i)
    (hr : ∀ i : Nat, i < n → x (i+1)+w (i+2)*x (i+2)+x (i+3) = 0)
    (hboundary : x (n+2) = 0) :
    3*K (n+1)*x (n+1) = (-1 : Rat)^n := by
  have ht := finite_forced_continuant_identity w K x ((1 : Rat)/3)
    hK0 hK1 hfirst n hk hr
  have hthird : (3 : Rat)*((1 : Rat)/3) = 1 := by
    rw [Rat.div_def, Rat.one_mul]
    exact Rat.mul_inv_cancel 3 (by decide)
  grind

theorem alternating_sign_is_unit {F : Type} [CommRing F] (n : Nat) :
    (-1 : F)^n * (-1 : F)^n = 1 := by
  induction n with
  | zero =>
    have hp := Semiring.pow_zero (-1 : F)
    grind
  | succ n ih =>
    have hp := Semiring.pow_succ (-1 : F) n
    grind

theorem forced_unit_denominator_divides
    (n : Nat) (K L z : Int) (x : Rat)
    (hclear : (L : Rat)*x = (z : Rat))
    (hunit : (3 : Rat)*(K : Rat)*x = (-1 : Rat)^n) :
    (3*K : Int) ∣ L := by
  have hs := alternating_sign_is_unit (F := Rat) n
  refine ⟨z*(-1 : Int)^n, ?_⟩
  apply Rat.intCast_inj.mp
  simp only [Rat.intCast_mul, Rat.intCast_pow, Rat.intCast_neg, Rat.intCast_ofNat]
  grind

theorem actual_entry_difference_denominator_divides
    (n : Nat) (K L za zb : Int) (a b : Rat)
    (ha : (L : Rat)*a = (za : Rat))
    (hb : (L : Rat)*b = (zb : Rat))
    (hunit : (3 : Rat)*(K : Rat)*(a-b) = (-1 : Rat)^n) :
    (3*K : Int) ∣ L := by
  apply forced_unit_denominator_divides n K L (za-zb) (a-b)
  · simp only [Rat.intCast_sub]
    grind
  · exact hunit

theorem literal_path_difference_forces_divisor
    (n : Nat) (w K : Nat → Int) (x : Nat → Rat)
    (hK0 : K 0 = 1) (hK1 : K 1 = w 1)
    (hk : ∀ i : Nat, i < n → K (i+2) = w (i+2)*K (i+1)-K i)
    (hfirst : (w 1 : Rat)*x 1+x 2 = (1 : Rat)/3)
    (hr : ∀ i : Nat, i < n →
      x (i+1)+(w (i+2) : Rat)*x (i+2)+x (i+3) = 0)
    (hboundary : x (n+2) = 0)
    (L za zb : Int) (a b : Rat)
    (ha : (L : Rat)*a = (za : Rat))
    (hb : (L : Rat)*b = (zb : Rat))
    (hentry : x (n+1) = a-b) :
    (3*K (n+1) : Int) ∣ L := by
  have hK0' : (K 0 : Rat) = 1 := by simp [hK0]
  have hK1' : (K 1 : Rat) = (w 1 : Rat) := congrArg (fun z : Int => (z : Rat)) hK1
  have hk' : ∀ i : Nat, i < n →
      (K (i+2) : Rat) = (w (i+2) : Rat)*(K (i+1) : Rat)-(K i : Rat) := by
    intro i hi
    simpa only [Rat.intCast_mul, Rat.intCast_sub] using
      congrArg (fun z : Int => (z : Rat)) (hk i hi)
  have hunit := rational_far_end_unit n (fun i => (w i : Rat))
    (fun i => (K i : Rat)) x hK0' hK1' hfirst hk' hr hboundary
  apply actual_entry_difference_denominator_divides n (K (n+1)) L za zb a b ha hb
  simpa only [hentry] using hunit

#print axioms finite_forced_continuant_identity
#print axioms rational_far_end_unit
#print axioms alternating_sign_is_unit
#print axioms forced_unit_denominator_divides
#print axioms actual_entry_difference_denominator_divides
#print axioms literal_path_difference_forces_divisor

end ContinuantExtraction34
