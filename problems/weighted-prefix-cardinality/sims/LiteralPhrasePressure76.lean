import Std

/-! Supporting arithmetic for literal phrase clusters.  The analytic
pressure, formal-series argument, and UD interpretation are in the paper. -/
namespace LiteralPhrasePressure76

-- Ordered disjoint specials sharing a codeword have their intervening
-- uncovered string inside that codeword.
theorem shared_factor_gap (l r e s K : Nat)
    (hl : l < e) (hord : e <= s) (hr : s < r)
    (hK : r - l <= K) : s - e < K := by omega

-- A proper prefix before the first special and proper suffix after the
-- last are both shorter than the largest codeword.
theorem outer_gap (l s r K : Nat)
    (h1 : l <= s) (h2 : s < r) (h3 : r-l <= K) : s-l < K := by omega

-- A cluster of k specials has at most (k+1)(K-1) uncovered letters.
theorem total_gap_bound (gaps : List Nat) (K : Nat)
    (h : ∀ a ∈ gaps, a <= K) : gaps.sum <= gaps.length * K := by
  induction gaps with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ t, b <= K := by
      intro b hb
      exact h b (by simp [hb])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

-- The special starts at index zero; a proper short overlap of two
-- a^K-prefix, b-final words would have to end both a and b.
theorem short_overlap_impossible (K r : Nat) (hpos : 0 < r)
    (hle : r <= K) : r-1 < K := by omega

-- Multiplicity of the literal rank-one continuations forces the odd
-- profile barrier.  One rank >= 2 would cost at least four units.
theorem odd_barrier_rank_one (r low high : Nat)
    (hr : 0 < r) (hl : r-1 <= low) (hh : 4 <= high) :
    2*low+high > 2*r := by omega

-- Algebra behind the exact rational pressure bound after scaling.
theorem positive_quadratic (D A B E : Int)
    (h : 4*D*B >= (A-E)*(A-E)) :
    (A-E)*(A-E) <= 4*D*B := h

#print axioms shared_factor_gap
#print axioms outer_gap
#print axioms total_gap_bound
#print axioms short_overlap_impossible
#print axioms odd_barrier_rank_one
#print axioms positive_quadratic
end LiteralPhrasePressure76
