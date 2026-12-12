import Std

/-! Scalar proof layer for the cut-incidence and witness-moment reductions.
The graph incidence identities are established in the accompanying manuscript.
The integers below are counts, not a formal definition of a strict-seed graph. -/

/-- Rearrangement of the double count, using the crossing-triangle budget. -/
theorem cross_incidence (r dx m ex t1 t2 p f g : Int)
    (hdeg : dx = 2 * ex + m)
    (htri : m <= t1 + t2)
    (hpairs : 2 * p >= 2 * r * (r - 1) - 4 * ex + f + 2 * t1)
    (hsquares : 2 * p = g + 4 * m) :
    2 * r * (r - 1) - 2 * dx <= g + 2 * t2 - f := by
  omega

/-- A nonempty forest with an independent pair has at most twice the
    witness slack many edges. The premises distinguish the size-two case. -/
theorem witness_edge_penalty (r a : Int) (hr : 2 <= r)
    (hforest : a <= r - 1) (hpair : r = 2 -> a = 0) :
    a <= 2 * (r - 2) := by
  by_cases h : r = 2
  · have := hpair h; omega
  · omega

/-- The moment coefficient cancels the independent-triple count in the
    common-neighbor forests. -/
theorem moment_cancel (R H A I B W : Int) (p : Int)
    (hcount : W = 6 * I - 12 * R + 18 * H + (6 - 3 * p) * A)
    (hbound : W <= 6 * I + B) :
    -12 * R + 18 * H + (6 - 3 * p) * A <= B := by
  omega

/-- In a degree-eight/nine graph, the edge-weight upper bound for
    the cross-incidence inequality is 4 plus six per degree-nine endpoint.
    We double the binomial expression to avoid division. -/
def twiceWeight (a b k : Int) : Int :=
  2 * (a - 1 - k) * (a - 6 - k) +
  2 * (b - 1 - k) * (b - 6 - k) +
  k * (4 * (k - 1) - (k - 1) * (k - 2))

theorem weight_bound (a b k : Int)
    (ha : a = 8 ∨ a = 9) (hb : b = 8 ∨ b = 9)
    (hk : 2 <= k ∧ k <= 6) :
    twiceWeight a b k <= 8 + 12 * (a - 8) + 12 * (b - 8) := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  all_goals
    have h : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
    rcases h with rfl | rfl | rfl | rfl | rfl <;> decide

/-- The order-20 consequence uses only the exact global edge-weight sum
    and the degree-incidence identities. -/
theorem order20_at_least_six_nines (n8 n9 m : Int)
    (h8 : 0 <= n8) (h9 : 0 <= n9) (hn : n8 + n9 = 20)
    (hm : 2 * m = 8 * n8 + 9 * n9)
    (hcross : 44 * n8 <= 4 * m + 54 * n9)
    (hpar : n9 % 2 = 0) :
    6 <= n9 := by omega

/-- Exact rational-price certificate for one mask. All quantities are
    scaled by a positive integer denominator, so no numerical solver is trusted. -/
theorem price_one (D f lam charge : Int) (h : D * f <= lam + charge) :
    D * f - lam <= charge := by omega

/-- The all-field topological proof is separate; this is the final linear
    certificate step after summing mask inequalities and incidence capacities. -/
theorem price_sum (D F w lam C B : Int)
    (hD : 0 < D) (hs : D * F <= w * lam + C)
    (hcap : w * lam + C < D * (B + 1)) : F <= B := by
  by_cases h : F <= B
  · exact h
  · have hle : B + 1 <= F := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hle (by omega : 0 <= D)
    omega

#print axioms cross_incidence
#print axioms witness_edge_penalty
#print axioms moment_cancel
#print axioms weight_bound
#print axioms order20_at_least_six_nines
#print axioms price_one
#print axioms price_sum
