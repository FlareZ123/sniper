import Std

namespace WindmillDomination95

-- A,B count respectively k-subsets and (k-1)-subsets, and the balance
-- identity comes from counting (T,t) where t is a distinguished member.
theorem incidence_ratio_bound (A B k u : Nat)
    (hB : 0 < B) (hcount : A ≤ B)
    (hbalance : k * A = (u - k + 1) * B) :
    u - k + 1 ≤ k := by
  have h : (u - k + 1) * B ≤ k * B := by
    rw [← hbalance]
    exact Nat.mul_le_mul_left k hcount
  exact Nat.le_of_mul_le_mul_right h hB

theorem saturated_neighbor_domination (r f k u A B : Nat)
    (hr : 2 ≤ r) (hk : 0 < k) (hparts : f + k = r)
    (hpool : u + f + 2 = 2*r) (hB : 0 < B)
    (hcount : A ≤ B) (hbalance : k*A = (u-k+1)*B) :
    f ≤ 1 := by
  have h := incidence_ratio_bound A B k u hB hcount hbalance
  omega

theorem exterior_one_equality (r k u A B : Nat)
    (hr : 2 ≤ r) (hk : k+1 = r) (hu : u+3 = 2*r)
    (hbalance : k*A = (u-k+1)*B) : A = B := by
  have h : u-k+1=k := by omega
  rw [h] at hbalance
  exact Nat.eq_of_mul_eq_mul_left (by omega) hbalance

theorem distant_degree_bound (r d L k u A B : Nat)
    (hL : 4 ≤ L) (hr : L ≤ r) (hd : 1 ≤ d)
    (hk : k+d = r+1) (hu : u+d+L=2*r+1)
    (hB : 0 < B) (hcount : A ≤ B)
    (hbalance : k*A=(u-k+1)*B) : d ≤ L := by
  have h := incidence_ratio_bound A B k u hB hcount hbalance
  omega

theorem saturated_pair_overlap (r f c : Nat)
    (hdeg : c+f=r+1) (hf : f≤1) : r≤c := by omega

#print axioms incidence_ratio_bound
#print axioms saturated_neighbor_domination
#print axioms exterior_one_equality
#print axioms distant_degree_bound
#print axioms saturated_pair_overlap

end WindmillDomination95
