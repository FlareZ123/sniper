import Std
namespace MixedSublinear31

-- Exact algebraic charging identity, for the contracted geodesic.
theorem quotient_charge (t m beta : Rat) :
    t*(m-t)+beta*t*(t-1)/2+t =
      t*m-(1-beta/2)*t*t+(1-beta/2)*t := by
  grind

theorem root_charge (l n A beta : Rat) :
    l*(n-l-1-A)+beta*l*(l-1)/2+l =
      l*(n-A)-(1-beta/2)*l*l-beta*l/2 := by
  grind

theorem square_completion (t m c : Rat) :
    4*c*(t*m-c*t*t) = m*m-(2*c*t-m)*(2*c*t-m) := by
  grind

-- Scalar same-size comparison; no assumption on the actual size drift.
theorem compare_same_size (actual F K J err pm pd : Rat)
    (hlo : F+K+J-err ≤ actual)
    (hhi : actual ≤ F+K+J+err-pm-pd)
    (hm : 0 ≤ pm) (hd : 0 ≤ pd) :
    pm+pd ≤ 2*err ∧ pm ≤ 2*err ∧ pd ≤ 2*err := by
  grind

-- The two key strict inequalities for the sublinear macroscopic hub loss.
-- "f/a" is represented after multiplying out its positive denominator.
theorem hub_constant_gate (p beta c : Rat)
    (hp : 0 < p) (hb : 0 < beta) (hb1 : beta < 1)
    (hc : c = 1-beta/2) :
    0 < c ∧ 0 < 1-beta ∧
    1-beta < (p+1)*c ∧ 1 < 2*(p+1)*c := by
  have hc0 : 0 < c := by grind
  have hc1 : 1 < 2*c := by grind
  have hpc : 0 < p*c := Rat.mul_pos hp hc0
  grind

-- Abstract form after the real-power bridge: x=q-1, y=q_off,
-- z is the remaining missing-edge/target slack loss.
theorem strict_hub_loss (x y z pen reward extra : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hgap : reward < pen) (he : 0 < extra)
    (hmax : 0 ≤ x*(reward-pen)-y*extra-z) :
    x=0 ∧ y=0 ∧ z=0 := by
  have hx0 : x*(reward-pen) ≤ 0 := by
    have hh : reward-pen ≤ 0 := by grind
    have hh' := Rat.mul_le_mul_of_nonneg_left hh hx
    grind
  have hy0 : 0 ≤ y*extra := Rat.mul_nonneg hy (Rat.le_of_lt he)
  have hxz : x*(reward-pen)=0 := by grind
  have hyz : y*extra=0 := by grind
  have hx' : x=0 := by
    by_cases h : x=0
    · exact h
    · have hpos : 0<x := by grind
      have hneg : x*(reward-pen)<0 := by
        have hneg0 : reward-pen < 0 := by grind
        have hneg1 := Rat.mul_lt_mul_of_pos_left hneg0 hpos
        grind
      grind
  have hy' : y=0 := by
    by_cases h : y=0
    · exact h
    · have hpos : 0<y := by grind
      have hpos2 : 0<y*extra := Rat.mul_pos hpos he
      grind
  grind

-- Any secondary leaf-supporter costs linear slack irrespective of location.
theorem secondary_leaf_loss (delta i t : Rat)
    (h0 : 0 ≤ delta) (h1 : delta ≤ 1) (hi : i ≤ t-1) :
    delta*(t-1) ≤ delta*i+(t-i-1) := by
  have h : 0 ≤ (1-delta)*(t-1-i) :=
    Rat.mul_nonneg (by grind) (by grind)
  grind

-- Exact hub target deficiency for a broom.
theorem broom_slack (t m beta inv : Rat) :
    (t*m-(1-beta/2)*t*t+(1-beta/2)*t) -
      (beta*(t-2)*(t-1)/2+(t-1)*inv+(m-t+1)*t)
     = (t-1)*(beta-inv) := by
  grind

#print axioms quotient_charge
#print axioms root_charge
#print axioms square_completion
#print axioms compare_same_size
#print axioms hub_constant_gate
#print axioms strict_hub_loss
#print axioms secondary_leaf_loss
#print axioms broom_slack
end MixedSublinear31
