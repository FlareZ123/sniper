import Std

/- Arithmetic/finite-order portion of the two-coefficient lifting proof.
   The analytic Rolle, implicit-function, and compactness arguments are in the manuscript. -/

theorem clamp_in_interval (L U L0 U1 a0 a1 : Int)
    (hLU : L <= U) (hL : L <= L0) (hL0 : L0 <= a0)
    (hU : U1 <= U) (hU1 : a1 <= U1) (ha : a1 <= a0) :
    L <= min a0 U ∧ min a0 U <= U ∧ a1 <= min a0 U ∧ min a0 U <= a0 := by
  omega

theorem clamp_monotone (a0 U V : Int) (h : V <= U) : min a0 V <= min a0 U := by
  omega

theorem clamp_initial (a0 U0 : Int) (h : a0 <= U0) : min a0 U0 = a0 := by
  omega

theorem straight_finish (L U a1 a c : Int)
    (hL : L <= a1) (hU : a <= U) (hc1 : a1 <= c) (hc2 : c <= a) :
    L <= c ∧ c <= U := by
  omega

theorem monotone_height_gap (v0 w0 v1 w1 v w : Int)
    (h0 : w0 <= v0) (h1 : w1 <= v1)
    (hm : v0-w0 <= v-w ∧ v-w <= v1-w1 ∨ v1-w1 <= v-w ∧ v-w <= v0-w0) : w <= v := by
  omega

theorem coordinate_lipschitz (x y totalX totalY : Int)
    (h : y <= x) (hRest : 0 <= (totalX-x)-(totalY-y)) :
    0 <= x-y ∧ x-y <= totalX-totalY := by
  omega

#print axioms clamp_in_interval
#print axioms clamp_monotone
#print axioms clamp_initial
#print axioms straight_finish
#print axioms monotone_height_gap
#print axioms coordinate_lipschitz
