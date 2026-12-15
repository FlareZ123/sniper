import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ShortRibbonCore73

-- The one-step comparison for a local singleton-reserve reset.
theorem comparable_reserve (p e : Rat) (he : 0 ≤ e)
    (hprod : p*(p+1)*e ≤ 1/20) :
    (1+e)/4 ≤ (1/2-p*e)*(1-(1/2-(p+1)*e)) := by
  have h := Rat.mul_le_mul_of_nonneg_right hprod he
  have hid : (1/2-p*e)*(1-(1/2-(p+1)*e)) =
      (1/4:Rat)+e/2-(p*(p+1)*e)*e := by grind
  rw [hid]
  grind

-- Polynomially valid refund of the shifted endpoint word.
theorem endpoint_refund (r y : Rat) :
    (r+1)*(y+1)=(y+r+1)+r*y := by grind

theorem endpoint_matching_append (z prev edge d : Rat)
    (hp : 0 ≤ prev) (hd : 0 ≤ d)
    (hprev : prev ≤ 4*z) (hedge : edge ≤ d) :
    (1-4*d)*z ≤ z-edge*prev := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hedge hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hprev hd
  have h3 := Rat.le_trans h1 h2
  grind

-- Reversing the path complements its two local reserve factors.
theorem reverse_reserve (c d edge : Rat)
    (h : edge ≤ c*(1-d)) : edge ≤ (1-d)*(1-(1-c)) := by
  have h' : (1-d)*(1-(1-c))=c*(1-d) := by grind
  rw [h']; exact h

-- Each ratio in the product formula for choose(A,L) exceeds A/L.
theorem factorial_ratio_factor (A L i : Nat) (h : L ≤ A) :
    A*(L-i) ≤ L*(A-i) := by
  rw [Nat.mul_sub_left_distrib, Nat.mul_sub_left_distrib]
  have h' := Nat.mul_le_mul_right i h
  rw [Nat.mul_comm L A]
  omega

-- Exact cross-multiplied natural comparisons for the analytic constants.
theorem contrasted_edge : 2*101^3*320 < 79*9*100^3 := by decide
theorem isolated_edge : 3*129*25 < 100*128 := by decide
theorem endpoint_edge : 3*129*250 < 1000*128 := by decide
theorem endpoint_total_debt : 4*507^2*10*250^2 < 9*246^2*5*500^2 := by decide
theorem noncritical_slack : 401*983*80 < 79*400*1000 := by decide

-- The scalar conductor comparisons, not a census of ribbon profiles.
theorem conductor_exponent (m : Nat) (hm : 4 ≤ m) :
    19*(m-1)+11 < 20*m := by omega

theorem conductor_floor (m : Nat) (hm : 4 ≤ m) : m ≤ (m/2)^3 := by
  have h : 2 ≤ m/2 := by omega
  have h1 : 2*(m/2) ≤ (m/2)*(m/2) := Nat.mul_le_mul_right (m/2) h
  have h2 : (m/2)*(m/2) ≤ (m/2)*(m/2)*(m/2) := by
    have := Nat.mul_le_mul_left ((m/2)*(m/2)) (show 1 ≤ m/2 by omega)
    simpa using this
  have h3 : 1 ≤ (m/2)*(m/2) := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have h4 := Nat.mul_le_mul_left ((m/2)*(m/2)) h
  simp [Nat.pow_succ] at *
  omega

#print axioms comparable_reserve
#print axioms endpoint_refund
#print axioms endpoint_matching_append
#print axioms reverse_reserve
#print axioms factorial_ratio_factor
#print axioms contrasted_edge
#print axioms isolated_edge
#print axioms endpoint_edge
#print axioms endpoint_total_debt
#print axioms noncritical_slack
#print axioms conductor_exponent
#print axioms conductor_floor
end ShortRibbonCore73
