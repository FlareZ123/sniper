import Std

namespace Exponent49Agent4

def F (m : Nat) : Nat := 1 + (m+1)^2/4
def w (m : Nat) : Nat := m^2/4

theorem origin_deficit (a : Fin 4) : 6 - w a.val >= 7 - F a.val := by
  have h : ∀ a : Fin 4, 6 - w a.val >= 7 - F a.val := by decide
  exact h a

theorem five_point_interval (a : Fin 4) :
    let k := if a.val ≤ 1 then 2 else 1
    k * (5-k) ≥ 7 - F a.val ∧ a.val + 2*k ≤ 5 := by
  have h : ∀ a : Fin 4,
      let k := if a.val ≤ 1 then 2 else 1
      k * (5-k) ≥ 7 - F a.val ∧ a.val + 2*k ≤ 5 := by decide
  exact h a

theorem pair_weight (n : Fin 5) : n.val * (n.val-1) ≤ 3*w n.val := by
  have h : ∀ n : Fin 5, n.val*(n.val-1) ≤ 3*w n.val := by decide
  exact h n

theorem even_pair_bound (b : Nat) (h : 2*b ≤ 15) : 2*b ≤ 14 := by omega

theorem deletion_weight (n : Fin 5) : n.val-1 ≤ w n.val := by
  have h : ∀ n : Fin 5, n.val-1 ≤ w n.val := by decide
  exact h n

theorem interval_loss (n k : Nat) (h : 2*k ≤ n) : n-(n-2*k)=2*k := by omega

theorem rank_cutoff_base : 3*7^5 > 20*49^2 := by decide

theorem lower_density_square (x : Nat) (h : x ≥ 18) : 2*x*x ≥ 24*x+45 := by
  have h1 : 2*x*x ≥ 36*x := by
    have := Nat.mul_le_mul_right x (show 36 ≤ 2*x by omega)
    simpa [Nat.mul_assoc] using this
  omega

theorem rank_step (D B : Nat) (hD : 1 ≤ D) (h : 2*D < B) : 2*(D+1) < 2*B := by omega

theorem cyclic_fiber_period (a : Fin 13) (g : Nat) :
    min 49 (F a.val + g) ≤ 7 * min 7 (1 + (a.val-3) + g) := by
  have h : ∀ a : Fin 13, F a.val ≤ 7*(1+(a.val-3)) := by decide
  have ha := h a
  omega

theorem cauchy_floor_certificate (m U C root A W : Nat)
    (_hr : root*root ≤ A*W) (hr' : A*W < (root+1)*(root+1))
    (hc : C < m*U-root) : A*W < (m*U-C)*(m*U-C) := by
  have h : root+1 ≤ m*U-C := by omega
  exact Nat.lt_of_lt_of_le hr' (Nat.mul_le_mul h h)

end Exponent49Agent4
#print axioms Exponent49Agent4.origin_deficit
#print axioms Exponent49Agent4.five_point_interval
#print axioms Exponent49Agent4.pair_weight
#print axioms Exponent49Agent4.even_pair_bound
#print axioms Exponent49Agent4.deletion_weight
#print axioms Exponent49Agent4.interval_loss
#print axioms Exponent49Agent4.rank_cutoff_base
#print axioms Exponent49Agent4.lower_density_square
#print axioms Exponent49Agent4.rank_step
#print axioms Exponent49Agent4.cyclic_fiber_period
#print axioms Exponent49Agent4.cauchy_floor_certificate
