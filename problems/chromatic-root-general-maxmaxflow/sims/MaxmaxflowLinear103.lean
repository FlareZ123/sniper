import Std

namespace MaxmaxflowLinear103

-- For one equality block split between groups, internal rank + cross rank
-- equals its full equality rank.
def rankSum : List Nat → Nat
  | [] => 0
  | x :: xs => (x-1) + rankSum xs

theorem positive_rank (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) :
    rankSum xs + xs.length = xs.sum := by
  induction xs with
  | nil => simp [rankSum]
  | cons x xs ih =>
    have hx : 1 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 1 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [rankSum, List.length_cons, List.sum_cons]
    omega

theorem split_rank (xs : List Nat) (hn : xs ≠ [])
    (h : ∀ x ∈ xs, 1 ≤ x) :
    rankSum xs + (xs.length-1) = xs.sum-1 := by
  have h1 := positive_rank xs h
  cases xs with
  | nil => contradiction
  | cons x xs =>
    simp only [List.length_cons] at h1 ⊢
    omega

-- A coarsened cross block still meets at least two groups.
theorem cross_rank_ge_blocks (xs : List Nat)
    (h : ∀ x ∈ xs, 2 ≤ x) : xs.length ≤ rankSum xs := by
  induction xs with
  | nil => simp [rankSum]
  | cons x xs ih =>
    have hx : 2 ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, 2 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [rankSum, List.length_cons]
    omega

-- Before merging cross classes: c blocks and rc cross rank.
-- d is global merge rank; dl is the sum of local merge ranks.
-- The new cross rank rcp satisfies rcp+dl=rc+d and rcp >= c-d.
-- The conclusion is the integral exponent inequality dl-rc <= 2d-c.
theorem coarsening_exponent (c d rc dl rcp : Nat)
    (hd : d ≤ c) (hinc : rcp+dl = rc+d)
    (hcross : c-d ≤ rcp) : dl+c ≤ rc+2*d := by omega

def twicePairs : List Nat → Nat
  | [] => 0
  | x :: xs => x*(x-1) + twicePairs xs

theorem twicePairs_bound (b : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ b) : twicePairs xs ≤ b*xs.sum := by
  induction xs with
  | nil => simp [twicePairs]
  | cons x xs ih =>
    have hx : x ≤ b := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ b := by
      intro y hy
      exact h y (by simp [hy])
    have hp : x*(x-1) ≤ b*x := by
      have hh := Nat.mul_le_mul_right x (show x-1 ≤ b by omega)
      simpa [Nat.mul_comm] using hh
    have hi := ih ht
    simp only [twicePairs, List.sum_cons, Nat.mul_add]
    omega

-- Co-occurrence graph has e edges, represented by twicePairs = 2e.
-- ell_i <= min(c,2k), sum ell_i <= m+2j, m<=2k.
theorem cooccurrence_budget (k c m j : Nat) (xs : List Nat)
    (hm : m ≤ 2*k) (hs : xs.sum ≤ m+2*j)
    (hc : ∀ x ∈ xs, x ≤ c) (hk : ∀ x ∈ xs, x ≤ 2*k) :
    twicePairs xs ≤ 2*(c*k)+4*(k*j) := by
  let b := min c (2*k)
  have hb : ∀ x ∈ xs, x ≤ b := by
    intro x hx
    exact Nat.le_min.mpr ⟨hc x hx,hk x hx⟩
  have h1 := twicePairs_bound b xs hb
  have h2 := Nat.mul_le_mul_left b hs
  rw [Nat.mul_add] at h2
  have hbc : b ≤ c := Nat.min_le_left ..
  have hbk : b ≤ 2*k := Nat.min_le_right ..
  have h3 : b*m ≤ 2*(c*k) := by
    have hh := Nat.mul_le_mul hbc hm
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  have h4 : b*(2*j) ≤ 4*(k*j) := by
    have hh := Nat.mul_le_mul_right (2*j) hbk
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  omega

-- Rooted forest sum gamma = 64 k / (Q - 512 k) <= 1/24.
theorem gamma_threshold (k Q : Nat) (hk : 1 ≤ k)
    (hQ : 2048*k ≤ Q) : 512*k < Q ∧ 24*(64*k) ≤ Q-512*k := by
  omega

-- Exact rational closure: if gamma<=1/24 then (1+2gamma)/(1-gamma)
-- is at most 26/23. This theorem uses a numerator/denominator representation.
theorem ratio_bound (n d : Nat) (hd : 1 ≤ d) (h : 24*n ≤ d) :
    n < d ∧ 23*(d+2*n) ≤ 26*(d-n) := by omega

theorem square_margin : 26*26 ≤ 2*(23*23) := by decide

theorem groups_margin (g a : Nat) (hg : 2 ≤ g) (ha : a ≤ g) :
    a ≤ 2*(g-1) := by omega

-- 9e/Q budget: 9k/Q and 18k/Q are both <= 1/2 under Q>=2048k.
-- The analytic bridge uses exp(1/2)<2.
theorem exp_budget (k Q : Nat) (hQ : 2048*k ≤ Q) :
    2*(9*k) ≤ Q ∧ 2*(18*k) ≤ Q := by omega

#print axioms positive_rank
#print axioms split_rank
#print axioms cross_rank_ge_blocks
#print axioms coarsening_exponent
#print axioms twicePairs_bound
#print axioms cooccurrence_budget
#print axioms gamma_threshold
#print axioms ratio_bound
#print axioms square_margin
#print axioms groups_margin
#print axioms exp_budget

end MaxmaxflowLinear103
