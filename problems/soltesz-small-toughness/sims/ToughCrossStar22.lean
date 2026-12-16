import Std

namespace ToughCrossStar22

-- Graph rank and component arguments are analytic; these are their scalar consequences.
theorem sum_ge_length_of_pos (xs : List Nat)
    (h : forall x, x ∈ xs → 1 ≤ x) : xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 1 ≤ x := h x (by simp)
    have hxs : forall y, y ∈ xs → 1 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih hxs
    simp only [List.length_cons, List.sum_cons]
    omega

theorem crossing_star_impossible (external other : List Nat)
    (d u : Nat) (hu : 1 ≤ u)
    (hpos : forall x, x ∈ external → 1 ≤ x)
    (hs : d = external.sum + other.sum)
    (hr : d + u ≤ external.length) : False := by
  have h := sum_ge_length_of_pos external hpos
  omega

theorem rank_gap_identity (bS bT bU bI cS cT cU cI c0 : Int)
    (hm : bS + bT = bU + bI) (hs : cS = bS) (ht : cT = bT) :
    (bU-cU) + (bI-cI) + (c0+cU-cS-cT) = c0-cI := by
  omega

theorem rank_loss_bound (q n loss qNew : Nat)
    (h : q + loss = qNew + n) : n ≤ q + loss := by omega

theorem pair_group_bound (r dU dI q n loss : Int)
    (hr : r = dU + dI + q) (hu : 0 ≤ dU) (hi : -1 ≤ dI)
    (hl : n ≤ q + loss) (hloss : loss ≤ 1) : n ≤ r + 2 := by omega

theorem pair_group_proper_bound (r dU dI q n : Int)
    (hr : r = dU + dI + q) (hu : 0 ≤ dU) (hi : -1 ≤ dI)
    (hl : n ≤ q) : n ≤ r + 1 := by omega

theorem minimum_direct_witness_crossing (r dU dI q : Nat)
    (hr : r = dU + dI + q) (hu : 1 ≤ dU) (hsmall : r ≤ 1) :
    r = 1 ∧ dI = 0 ∧ q = 0 := by omega

#print axioms sum_ge_length_of_pos
#print axioms crossing_star_impossible
#print axioms rank_gap_identity
#print axioms rank_loss_bound
#print axioms pair_group_bound
#print axioms pair_group_proper_bound
#print axioms minimum_direct_witness_crossing
end ToughCrossStar22
