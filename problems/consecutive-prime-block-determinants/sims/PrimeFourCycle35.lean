import Std

/-! Scalar arithmetic gates for the narrow-span high four-cycle exclusion.
The graph geometry, interpolation and divisibility statements are proved
in the manuscript. This module checks the valuation-minimum case split. -/
namespace PrimeFourCycle35

def RepeatedMin (a b c d : Int) : Prop :=
  (a = b ∧ a ≤ c ∧ a ≤ d) ∨
  (a = c ∧ a ≤ b ∧ a ≤ d) ∨
  (a = d ∧ a ≤ b ∧ a ≤ c) ∨
  (b = c ∧ b ≤ a ∧ b ≤ d) ∨
  (b = d ∧ b ≤ a ∧ b ≤ c) ∨
  (c = d ∧ c ≤ a ∧ c ≤ b)

theorem minimumTie (t0 t1 t2 t3 : Int)
    (h2 : t0 < t2) (h13 : t0 < t1 ∨ t0 < t3)
    (hr : RepeatedMin t0 t1 t2 t3) : t0 = t1 ∨ t0 = t3 := by
  unfold RepeatedMin at hr
  omega

theorem t2Dominates (K J C U V r0 r1 r2 r3 : Int)
    (hU : K - 4*J - C ≤ U) (hV : K - 4*J - C ≤ V)
    (hr0 : 0 ≤ r0) (hr1 : 0 ≤ r1)
    (hrs : r2+r3 ≤ K+J+C) (hsmall : 9*J+3*C < K) :
    -r0-r1 < U+V-r2-r3 := by omega

theorem atMostOneLow (K J C U V r0 r1 r2 r3 A B : Int)
    (hU : K - 4*J - C ≤ U) (hV : K - 4*J - C ≤ V)
    (hr0 : 0 ≤ r0) (hr1 : 0 ≤ r1) (hA : 0 ≤ A) (hB : B ≤ J)
    (hmin : r2 ≤ J ∨ r3 ≤ J) (hsmall : 6*J+C < K) :
    -r0-r1-A < V-r1-r2-B ∨
    -r0-r1-A < U-r3-r0-B := by omega

theorem tieOne (V r0 r1 r2 A B : Int)
    (h : -r0-r1-A = V-r1-r2-B) :
    r2 = V+r0+A-B := by omega

theorem tieThree (U r0 r1 r3 A B : Int)
    (h : -r0-r1-A = U-r3-r0-B) :
    r3 = U+r1+A-B := by omega

theorem equalRatios (a b U V : Int) (hb : b ≠ 0)
    (hU : a = b*U) (hV : a = b*V) : U = V := by
  have he : b*U = b*V := hU.symm.trans hV
  exact Int.eq_of_mul_eq_mul_left hb he

#print axioms minimumTie
#print axioms t2Dominates
#print axioms atMostOneLow
#print axioms tieOne
#print axioms tieThree
#print axioms equalRatios

end PrimeFourCycle35
