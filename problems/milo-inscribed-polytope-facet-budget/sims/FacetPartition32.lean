import Std

namespace FacetPartition32

-- Exact quotient and remainder block decomposition for the product construction.
theorem near_one_partition (n d : Nat) (hd : 0 < d) (hdn : d <= n) :
    let q := n / d
    let r := n % d
    0 < q ∧ r < d ∧ (q-1)*d+(d+r)=n ∧ d <= d+r ∧ d+r < 2*d := by
  dsimp
  have hq : 0 < n/d := Nat.div_pos hdn hd
  have hr : n%d < d := Nat.mod_lt n hd
  have hsum : (n/d-1)*d+d=n/d*d := by
    rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega : 1 <= n/d)]
  have heq : n%d + n/d*d = n := by
    rw [Nat.mul_comm (n/d) d]
    exact Nat.mod_add_div n d
  exact ⟨hq,hr,by omega,by omega,by omega⟩

-- All d_j equal floor(n/q) or ceil(n/q), not a fractional idealization.
theorem near_zero_partition (n q : Nat) (hq : 0 < q) (hqn : q <= n) :
    let d := n / q
    let r := n % q
    0 < d ∧ r < q ∧ (q-r)*d+r*(d+1)=n := by
  dsimp
  have hd : 0 < n/q := Nat.div_pos hqn hq
  have hr : n%q < q := Nat.mod_lt n hq
  have hsum : (q-n%q)*(n/q)+(n%q)*(n/q)=q*(n/q) := by
    rw [← Nat.add_mul, Nat.sub_add_cancel (by omega : n%q <= q)]
  rw [Nat.mul_add, Nat.mul_one]
  have heq := Nat.mod_add_div n q
  exact ⟨hd,hr,by omega⟩

-- A rational facet-ratio comparison via cross multiplication in Nat.
theorem exact_facet_budget (n d q K N : Nat) (hd : 0 < d)
    (hq : q*d <= n) (hK : n*K <= d*N) : q*K <= N := by
  have h : d*(q*K) <= d*N := by
    calc
      d*(q*K) = (q*d)*K := by rw [← Nat.mul_assoc, Nat.mul_comm d q]
      _ <= n*K := Nat.mul_le_mul_right K hq
      _ <= d*N := hK
  exact Nat.le_of_mul_le_mul_left h hd

-- Exact algebra behind replacing the square root in the cap bound.
theorem cap_sqrt_majorant (t x : Rat)
    (ht1 : t <= 1) (hx : x = 1-t*t) :
    (1+t)/2 <= 1-x/4 := by
  have hs : 0 <= (1-t)*(1-t) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- When simplex block count is at most n, ceiling n/q is bounded by 2 n/q
-- expressed without a division by a rational.
theorem ceiling_bound (n q : Nat) (hqn : q <= n) :
    q*(n/q+1) <= 2*n := by
  have heq := Nat.mod_add_div n q
  rw [Nat.mul_add, Nat.mul_one]
  omega

end FacetPartition32
#print axioms FacetPartition32.near_one_partition
#print axioms FacetPartition32.near_zero_partition
#print axioms FacetPartition32.exact_facet_budget
#print axioms FacetPartition32.cap_sqrt_majorant
#print axioms FacetPartition32.ceiling_bound
