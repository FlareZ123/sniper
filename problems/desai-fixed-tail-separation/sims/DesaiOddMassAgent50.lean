import Std

namespace DesaiOddMassAgent50

-- Algebra behind the derivative comparison. The sign s is arbitrary here,
-- and in the application s=(-1)^l, k=l-3.
theorem derivativeGap (u v s : Rat) (k : Nat) :
    (u^3+v^3)*(u^(k+2)+s*v^(k+2)) -
      (u^2-v^2)*(u^(k+3)-s*v^(k+3)) =
      u^2*v^2*(u+v)*(u^k+s*v^k) := by
  simp only [Rat.pow_succ]
  grind

theorem lengthTwoGap (u v : Rat) (hs : u+v=1) :
    (u^3+v^3)*(u+v)-(u^2-v^2)*(u^2-v^2)=u*v := by
  have h : (u+v)^2=1 := by rw [hs]; decide
  grind

theorem cycleThree (u v y : Rat) (hs : u+v=1) (hd : u-v=y) :
    u^3+v^3=(1+3*y^2)/4 := by
  have hu : u=(1+y)/2 := by grind
  have hv : v=(1-y)/2 := by grind
  rw [hu,hv]
  grind

theorem powMono (u v : Rat) (hu : 0 ≤ v) (hv : v ≤ u) (k : Nat) : v^k ≤ u^k := by
  have h0 : 0 ≤ u := Rat.le_trans hu hv
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih hu)
      (Rat.mul_le_mul_of_nonneg_left hv (Rat.pow_nonneg h0))

theorem derivativeGapNonneg (u v s : Rat) (k : Nat)
    (hv : 0 ≤ v) (hvu : v ≤ u) (hs : s=1 ∨ s= -1) :
    0 ≤ (u^3+v^3)*(u^(k+2)+s*v^(k+2)) -
      (u^2-v^2)*(u^(k+3)-s*v^(k+3)) := by
  rw [derivativeGap]
  have hu : 0 ≤ u := Rat.le_trans hv hvu
  have ha : 0 ≤ u+v := by grind
  have hb : 0 ≤ u^k+s*v^k := by
    rcases hs with h | h
    · rw [h]; have h1 := Rat.pow_nonneg (n:=k) hu; have h2 := Rat.pow_nonneg (n:=k) hv; grind
    · rw [h]; have h1 := powMono u v hv hvu k; grind
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.pow_nonneg hu) (Rat.pow_nonneg hv)) ha) hb

theorem derivativeGapEvenPositive (u v : Rat) (k : Nat)
    (hv : 0 < v) (hvu : v ≤ u) :
    0 < (u^3+v^3)*(u^(k+2)+v^(k+2)) -
      (u^2-v^2)*(u^(k+3)-v^(k+3)) := by
  have hu : 0 < u := by grind
  have ha : 0 < u+v := by grind
  have hb : 0 < u^k+v^k := by
    have h1 := Rat.pow_pos (n:=k) hu; have h2 := Rat.pow_pos (n:=k) hv; grind
  have h := derivativeGap u v 1 k
  simp only [Rat.one_mul] at h
  rw [h]
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (Rat.pow_pos hu) (Rat.pow_pos hv)) ha) hb

-- Jensen's supporting line for the reciprocal, with no calculus.
theorem squareNonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hnx hnx
    grind

theorem reciprocalLower (x a : Rat) (hx : 0 < x) :
    2*a-x ≤ a*a*(1/x) := by
  apply Rat.le_of_mul_le_mul_right _ hx
  have hcancel : (1/x)*x = 1 := Rat.div_mul_cancel (Rat.ne_of_gt hx)
  rw [Rat.mul_assoc (a*a) (1/x) x, hcancel, Rat.mul_one]
  have hs := squareNonneg (a-x)
  grind

def weights (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum
def firstMoment (xs : List (Rat × Rat)) : Rat := (xs.map fun p => p.1*p.2).sum
def reciprocalMoment (xs : List (Rat × Rat)) : Rat := (xs.map fun p => p.1/p.2).sum

theorem sumSupportingLine (xs : List (Rat × Rat)) (a : Rat)
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 < p.2) :
    2*a*weights xs-firstMoment xs ≤ a*a*reciprocalMoment xs := by
  induction xs with
  | nil => simp [weights, firstMoment, reciprocalMoment]; grind
  | cons p xs ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ xs, 0 ≤ q.1 ∧ 0 < q.2 := by
      intro q hq; exact h q (by simp [hq])
    have ht := ih htail
    have hterm := Rat.mul_le_mul_of_nonneg_left (reciprocalLower p.2 a hp.2) hp.1
    have heq : p.1*(1/p.2)=p.1/p.2 := by simp [Rat.div_def]
    simp [weights, firstMoment, reciprocalMoment] at ht ⊢
    grind

theorem jensenReciprocal (xs : List (Rat × Rat)) (a : Rat)
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 < p.2)
    (hw : weights xs = 1) (hm : firstMoment xs = a) (ha : 0 < a) :
    1 ≤ a*reciprocalMoment xs := by
  have hsum := sumSupportingLine xs a h
  rw [hw, hm] at hsum
  have hscaled : a*1 ≤ a*(a*reciprocalMoment xs) := by grind
  exact Rat.le_of_mul_le_mul_left hscaled ha

theorem massRounding (m : Int) (i : Rat) (hi : 0 < i)
    (hlo : 2 ≤ ((m:Rat)+4)*i) (hup : ((m:Rat)+3)*i < 2) :
    (2/i).ceil - 4 = m := by
  have hl : ((m+3:Int):Rat) < 2/i := by
    apply (Rat.lt_div_iff hi).mpr
    simpa [Rat.intCast_add] using hup
  have hu : 2/i ≤ ((m+4:Int):Rat) := by
    rw [← Rat.not_lt]
    intro h
    have hf := (Rat.lt_div_iff hi).mp h
    simp [Rat.intCast_add] at hf
    grind
  have h1 : m+3 < (2/i).ceil := Rat.lt_ceil_iff.mpr hl
  have h2 : (2/i).ceil ≤ m+4 := Rat.ceil_le_iff.mpr hu
  omega

end DesaiOddMassAgent50

#print axioms DesaiOddMassAgent50.derivativeGap
#print axioms DesaiOddMassAgent50.derivativeGapNonneg
#print axioms DesaiOddMassAgent50.derivativeGapEvenPositive
#print axioms DesaiOddMassAgent50.jensenReciprocal
#print axioms DesaiOddMassAgent50.massRounding
