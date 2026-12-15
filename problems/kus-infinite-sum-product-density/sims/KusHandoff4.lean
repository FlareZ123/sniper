import Lean

/-! Algebraic cores of the slow-handoff proof.  The analytic phase and
weight errors are explicit hypotheses; no claim of formalizing density. -/
namespace KusHandoff4
open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def blend (s a b : R) : R := (1-s)*a+s*b

theorem half_turn (s a b : R) :
    blend s (-a) (-b) = -blend s a b := by
  unfold blend
  grind

theorem blend_upper (s a b c d e : R)
    (hs : 0 ≤ s) (ht : s ≤ 1) (ha : a+c ≤ e) (hb : b+d ≤ e) :
    blend s a b + blend s c d ≤ e := by
  have hs' : 0 ≤ 1-s := by grind
  have h1 : 0 ≤ (1-s)*(e-(a+c)) :=
    OrderedRing.mul_nonneg hs' (by grind)
  have h2 : 0 ≤ s*(e-(b+d)) :=
    OrderedRing.mul_nonneg hs (by grind)
  have hsum : 0 ≤ (1-s)*(e-(a+c))+s*(e-(b+d)) := by grind
  have hid : (1-s)*(e-(a+c))+s*(e-(b+d)) =
      e-(blend s a b+blend s c d) := by
    unfold blend
    grind
  rw [hid] at hsum
  grind

theorem positive_margin_contradiction (u v phaseErr weightErr margin : R)
    (hp : margin < u) (hv : 0 < v)
    (he : u+v ≤ phaseErr+weightErr)
    (hb : phaseErr+weightErr ≤ margin) : False := by grind

theorem occupancy_quarter (k m : R) :
    4*k*(m-k) ≤ m*m := by
  have h : 0 ≤ (m-2*k)*(m-2*k) := by
    by_cases hn : 0 ≤ m-2*k
    · exact OrderedRing.mul_nonneg hn hn
    · have h' : 0 ≤ -(m-2*k) := by grind
      have h'' := OrderedRing.mul_nonneg h' h'
      have hi : (-(m-2*k))*(-(m-2*k)) = (m-2*k)*(m-2*k) := by grind
      rw [hi] at h''
      exact h''
  have hid : (m-2*k)*(m-2*k) = m*m-4*k*(m-k) := by grind
  rw [hid] at h
  grind

#print axioms half_turn
#print axioms blend_upper
#print axioms positive_margin_contradiction
#print axioms occupancy_quarter
end KusHandoff4
