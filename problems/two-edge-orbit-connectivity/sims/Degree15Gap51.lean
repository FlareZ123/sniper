import Std

/-!
Exact integer arithmetic for the degree-15 shape-L exclusion.

Theorems state the numerical hypotheses explicitly.  Graph adjacency,
regularity, clique size, handshaking, divisibility, and the shape-L
graph/atom reduction to these hypotheses are not formally established by
this file.  The integer domains are essential for the finite factor and
parity arguments.  No graph-classification conclusion is encoded.

Draft: require successful Lean compilation, standard-kernel replay, and
strict expected-statement checks before reporting these as checked.
-/

namespace Degree15Gap51

/-- Exact positive factor possibilities when the first factor lies in [2,7]. -/
theorem degree15_factors (k t : Int) (hk : 2 ≤ k) (hk7 : k ≤ 7)
    (hprod : k * t = 15) :
    (k = 3 ∧ t = 5) ∨ (k = 5 ∧ t = 3) := by
  have hcases : k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 := by omega
  rcases hcases with h | h | h | h | h | h <;> subst k <;> omega

/-- All numerical possibilities below eight classes reduce to one tuple. -/
theorem degree15_parameters (k t kap a b : Int)
    (hk : 2 ≤ k) (hkk : k ≤ kap) (hkap : kap ≤ 7)
    (ht : 1 ≤ t) (hkt : k * t = 15)
    (hb : 2 ≤ b) (hbkap : b ≤ kap) (ha : 2 ≤ a)
    (hsum : 16 ≤ a + b) (hproduct : a * b = kap * t) :
    kap = 6 ∧ k = 3 ∧ t = 5 ∧ a = 15 ∧ b = 2 := by
  have hktcases := degree15_factors k t hk (by omega) hkt
  have hbcases : b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 ∨ b = 6 ∨ b = 7 := by omega
  rcases hktcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    rcases hbcases with h | h | h | h | h | h <;> subst b <;> omega

/-- The forced degree sum 195 is not twice an integer edge count. -/
theorem odd_degree_obstruction (e : Int) : (15 : Int) * 13 ≠ 2 * e := by
  omega

/-- Combining the parameter reduction with the explicit degree-sum equation. -/
theorem degree15_parity_exclusion (k t kap a b e : Int)
    (hk : 2 ≤ k) (hkk : k ≤ kap) (hkap : kap ≤ 7)
    (ht : 1 ≤ t) (hkt : k * t = 15)
    (hb : 2 ≤ b) (hbkap : b ≤ kap) (ha : 2 ≤ a)
    (hsum : 16 ≤ a + b) (hproduct : a * b = kap * t)
    (hedges : a * ((15 : Int) - b) = 2 * e) : False := by
  obtain ⟨_, _, _, ha15, hb2⟩ :=
    degree15_parameters k t kap a b hk hkk hkap ht hkt hb hbkap ha hsum hproduct
  subst a
  subst b
  exact odd_degree_obstruction e (by simpa using hedges)

/-- All divisors of 7 or 14 in the range [1,6], with no hidden primality test. -/
theorem arc_divisor_classification (m ell : Int)
    (hm : m = 7 ∨ m = 14) (hell1 : 1 ≤ ell) (hell6 : ell ≤ 6)
    (hdiv : ell ∣ m) :
    (m = 7 ∧ ell = 1) ∨ (m = 14 ∧ (ell = 1 ∨ ell = 2)) := by
  have hcases : ell = 1 ∨ ell = 2 ∨ ell = 3 ∨ ell = 4 ∨ ell = 5 ∨ ell = 6 := by omega
  obtain ⟨q, hq⟩ := hdiv
  rcases hm with rfl | rfl
  all_goals
    rcases hcases with h | h | h | h | h | h <;> subst ell <;> omega

/-- Even the largest allowed t cannot reach the corresponding arc size. -/
theorem arc_frame_strict_bound (m ell t : Int)
    (hm : m = 7 ∨ m = 14) (hell1 : 1 ≤ ell) (hell6 : ell ≤ 6)
    (ht5 : t ≤ 5) (hdiv : ell ∣ m) : ell * t < m := by
  have hcases := arc_divisor_classification m ell hm hell1 hell6 hdiv
  rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, h | h⟩
  · omega
  · subst ell
    omega
  · subst ell
    omega

theorem no_arc_divisor (m ell t : Int)
    (hm : m = 7 ∨ m = 14) (hell1 : 1 ≤ ell) (hell6 : ell ≤ 6)
    (ht5 : t ≤ 5) (hsize : m ≤ ell * t) (hdiv : ell ∣ m) : False := by
  have hstrict := arc_frame_strict_bound m ell t hm hell1 hell6 ht5 hdiv
  omega

#print axioms degree15_parameters
#print axioms degree15_parity_exclusion
#print axioms arc_divisor_classification
#print axioms no_arc_divisor

end Degree15Gap51
