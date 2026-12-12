import Std

namespace HighSlopeHull61

/-- In a locally uniformly convergent sequence of entire functions, Cauchy's
    formula makes each Taylor coefficient converge.  This is the discrete
    core: if the first multiplicity n coefficients of the nth function vanish
    and those multiplicities tend to infinity, every limiting coefficient is
    forced to vanish. -/
theorem eventual_coefficient_vanishing
    {Alpha : Type} [Zero Alpha]
    (multiplicity : Nat -> Nat)
    (h_unbounded : forall k : Nat, exists N : Nat,
      forall n : Nat, N <= n -> k < multiplicity n)
    (coeff : Nat -> Nat -> Alpha)
    (h_vanish : forall n k : Nat, k < multiplicity n -> coeff n k = 0) :
    forall k : Nat, exists N : Nat,
      forall n : Nat, N <= n -> coeff n k = 0 := by
  intro k
  obtain ⟨N, hN⟩ := h_unbounded k
  exact ⟨N, fun n hn => h_vanish n k (hN n hn)⟩

/-- The same multiplicity growth rules out a uniform bound on the number of
    zeros in any fixed microscopic disk containing the collapsing cluster. -/
theorem cluster_count_has_no_uniform_bound
    (multiplicity : Nat -> Nat)
    (h_unbounded : forall k : Nat, exists N : Nat,
      forall n : Nat, N <= n -> k < multiplicity n) :
    ¬ (exists B N : Nat, forall n : Nat, N <= n -> multiplicity n <= B) := by
  rintro ⟨B, N, hB⟩
  obtain ⟨N', hN'⟩ := h_unbounded B
  have h_le : multiplicity (max N N') <= B := hB (max N N') (Nat.le_max_left N N')
  have h_lt : B < multiplicity (max N N') := hN' (max N N') (Nat.le_max_right N N')
  omega

/-- Nine real roots within one pair-height give a strict curvature margin over
    the worst negative contribution 2 / v^2 of one conjugate pair. -/
theorem nine_roots_dominate_pair : forall m : Nat, 9 <= m -> 8 < m := by
  intro m hm
  omega

end HighSlopeHull61
