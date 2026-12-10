import Lean

/-! Scalar lemmas for the degree-two electrical formula and the diamond-ear construction.
The graph and Markov-chain reductions are mathematical arguments, not axioms here. -/
namespace NBBridgeless4

theorem completion (r d x : Rat) :
    (1+r)*(r*x*x+(d+x)*(d+x)) - r*d*d = ((1+r)*x+d)*((1+r)*x+d) := by
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg hh hh
    grind

theorem minimum (r d x y : Rat) (hr : 0 ≤ r) (hy : (1+r)*y+d=0) :
    r*y*y+(d+y)*(d+y) ≤ r*x*x+(d+x)*(d+x) := by
  have hx := completion r d x
  have h0 := completion r d y
  have hs := square_nonneg ((1+r)*x+d)
  have hp : 0 < 1+r := by grind
  by_cases hn : r*y*y+(d+y)*(d+y) ≤ r*x*x+(d+x)*(d+x)
  · exact hn
  · have hlt : r*x*x+(d+x)*(d+x) < r*y*y+(d+y)*(d+y) := by grind
    have hm := Rat.mul_lt_mul_of_pos_left hlt hp
    grind

theorem minimum_value (r d y : Rat) (hy : (1+r)*y+d=0) :
    (1+r)*(r*y*y+(d+y)*(d+y))=r*d*d := by
  have h := completion r d y
  grind

theorem local_deficit (z k : Rat) (hk : 0 ≤ k) (hlo : -1 ≤ 1-z) (hhi : 1-z ≤ 1) :
    (1-(1-z)*(1-z)*(1-k))/2 ≤ z+k/2 := by
  have hs := square_nonneg z
  have hmul := Rat.mul_nonneg (show 0 ≤ 1-(1-z) by grind) (show 0 ≤ 1+(1-z) by grind)
  have hsq : (1-z)*(1-z) ≤ 1 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right hsq hk
  grind

theorem arm_bound (eps beta t mass : Rat) (he : 0 ≤ eps) (hb : 0 ≤ beta)
    (hbeta : beta ≤ 9*t+mass) (hz : eps+2*beta ≤ 2)
    (k : Rat) (hkl : 0 ≤ k) (hku : k ≤ 6*t) :
    (1-(1-(eps+2*beta))*(1-(eps+2*beta))*(1-k))/2 ≤ eps+21*t+2*mass := by
  have h := local_deficit (eps+2*beta) k hkl (by grind) (by grind)
  grind

#print axioms completion
#print axioms square_nonneg
#print axioms minimum
#print axioms minimum_value
#print axioms local_deficit
#print axioms arm_bound
end NBBridgeless4
