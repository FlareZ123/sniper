import Std

/-!
Scalar obligations for the strengthened short-zero-free interpolation theorem.
Edmonds' finite matroid base packing theorem and the group-algebra
interpolation argument remain mathematical/prose dependencies.
-/
namespace InterpolationCap137

theorem rank_zero (p : Nat) (hp : 5 <= p) :
    3 * (p - 2) <= 5 * p - 9 := by omega

theorem rank_one (p : Nat) (hp : 5 <= p) :
    2 * (p - 2) <= (5 * p - 9) - (p - 1) := by omega

theorem rank_two (p : Nat) (hp : 5 <= p) :
    p - 2 <= (5 * p - 9) - ((5 * p - 4) / 2) := by omega

theorem rank_three_residual (p : Nat) (hp : 5 <= p) :
    (5 * p - 4) / 2 < 5 * p - 9 := by omega

theorem two_lines_short (p : Nat) (hp : 5 <= p) :
    2 * ((5 * p - 4) / 2) < 5 * p - 3 := by omega

#print axioms rank_zero
#print axioms rank_one
#print axioms rank_two
#print axioms rank_three_residual
#print axioms two_lines_short
-- Dynamic strict-half-mass line condition for lists of length N.
theorem dynamic_rank_zero (p N : Nat) (hp : 5 <= p) (hN : 5 * p - 5 <= N) :
    3 * (p - 2) <= N - 6 := by omega

theorem dynamic_rank_one (p N : Nat) (hp : 5 <= p) (hN : 5 * p - 5 <= N) :
    2 * (p - 2) <= (N - 6) - (p - 1) := by omega

theorem dynamic_rank_two (p N B : Nat) (hp : 5 <= p)
    (hN : 5 * p - 5 <= N) (hB : 2 * B < N) :
    p - 2 <= (N - 6) - B := by omega

theorem dynamic_rank_three (p N B : Nat) (hp : 5 <= p)
    (hN : 5 * p - 5 <= N) (hB : 2 * B < N) :
    B < N - 6 := by omega

#print axioms dynamic_rank_zero
#print axioms dynamic_rank_one
#print axioms dynamic_rank_two
#print axioms dynamic_rank_three
-- Strongest 4p-4 threshold using the all-conic four-pool lemma.
theorem fourpool_rank_zero (p N : Nat) (hp : 5 <= p) (hN : 4 * p - 4 <= N) :
  3 * (p - 2) <= N - 6 := by omega

theorem fourpool_rank_one (p N : Nat) (hp : 5 <= p) (hN : 4 * p - 4 <= N) :
  2 * (p - 2) <= (N - 6) - (p - 1) := by omega

theorem fourpool_rank_two (p N B : Nat) (hp : 5 <= p)
    (hN : 4 * p - 4 <= N) (hB : 2 * B < N) :
  p - 2 <= (N - 6) - B := by omega

theorem fourpool_rank_three (p N B : Nat) (hp : 5 <= p)
    (hN : 4 * p - 4 <= N) (hB : 2 * B < N) :
  B < N - 6 := by omega

#print axioms fourpool_rank_zero
#print axioms fourpool_rank_one
#print axioms fourpool_rank_two
#print axioms fourpool_rank_three

end InterpolationCap137
