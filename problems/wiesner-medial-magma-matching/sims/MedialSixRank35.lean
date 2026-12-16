import Std

namespace MedialSixRank35

theorem selected_interval_bound (r lo g hi : Int) (hl : lo ≤ g) (hh : g ≤ hi) :
    max 0 (2*(r-hi)) ≤ max 0 (2*(r-g)) := by omega

theorem omitted_interval_bound (r lo g hi : Int) (hl : lo ≤ g) (hh : g ≤ hi) :
    max 0 (2*(lo-r)) ≤ max 0 (2*(g-r)) := by omega

-- The rank cap follows from counting overlap in the top k rows. The
-- positive-layer contribution A has already been counted combinatorially.
theorem top_set_rank_cap (D A s : Nat) (hd : 0 < D)
    (h : D*s+A ≤ D*9) : s + (A+D-1)/D ≤ 9 := by
  have h1 : D*s ≤ D*9 := by omega
  have hs : s ≤ 9 := Nat.le_of_mul_le_mul_left h1 hd
  have hm : D*(9-s) = D*9-D*s := Nat.mul_sub_left_distrib D 9 s
  have ha : A ≤ D*(9-s) := by omega
  have hb : A+D-1 < D*(9-s+1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hc : (A+D-1)/D < 9-s+1 := (Nat.div_lt_iff_lt_mul hd).2 (by simpa [Nat.mul_comm] using hb)
  omega

-- Combine the signed regret and the AA overlap cap with a nonnegative
-- coefficient t+2 (the DP may take t=-2,-1,0,1,2,...).
theorem combined_rank_objective (p I M t : Int) (ht : -2 ≤ t)
    (hi : I ≤ 702) (hp : p ≤ 2*(I-M-350)) :
    p+t*I ≤ 2*(352-M)+t*702 := by
  have hmul := Int.mul_le_mul_of_nonneg_left hi (show 0 ≤ t+2 by omega)
  rw [Int.add_mul, Int.add_mul] at hmul
  omega

-- For any list of nonnegative omission costs the sum of an initial segment
-- is monotone in its length.
theorem take_sum_mono (xs : List Nat) (a b : Nat) (h : a ≤ b) :
    (xs.take a).sum ≤ (xs.take b).sum := by
  induction xs generalizing a b with
  | nil => simp
  | cons x xs ih =>
    cases a with
    | zero => simp
    | succ a =>
      cases b with
      | zero => omega
      | succ b =>
        simp only [List.take_succ_cons, List.sum_cons]
        exact Nat.add_le_add_left (ih a b (by omega)) x

#print axioms selected_interval_bound
#print axioms omitted_interval_bound
#print axioms top_set_rank_cap
#print axioms combined_rank_objective
#print axioms take_sum_mono
end MedialSixRank35
