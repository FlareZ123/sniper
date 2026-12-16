import Std

namespace SigmaSubdivision11

/-- Lower bound for the contribution of the 2^j allocations of an outer set
of j edges between two spanning subgraphs with a fixed intersection.
Here r is one less than the number of components of the intersection. -/
def g (r j : Nat) : Nat := 2^j * 3^(max 2 (2*r+2-j))

/-- The sum over all subsets of d labelled elements, with an offset j. -/
def T (r : Nat) : Nat → Nat → Nat
  | 0, j => g r j
  | d+1, j => T r d j + T r d (j+1)

theorem g_right (r j : Nat) (h : 2*r ≤ j) : g r j = 9*2^j := by
  have h' : max 2 (2*r+2-j) = 2 := by omega
  unfold g
  rw [h']
  simp [Nat.mul_comm]

theorem g_left (r j : Nat) (h : j ≤ 2*r) : g r j = 2^j*3^(2*r+2-j) := by
  have h' : max 2 (2*r+2-j) = 2*r+2-j := by omega
  simp [g, h']

theorem pow_four (r : Nat) : 2^(2*r) = 4^r := by
  rw [Nat.pow_mul]

theorem g_center (r : Nat) : g r (2*r) = 9*4^r := by
  rw [g_right r (2*r) (by omega), pow_four]

theorem g_step_left (r j : Nat) (h : j+1 ≤ 2*r) : 3*g r (j+1) = 2*g r j := by
  rw [g_left r (j+1) h, g_left r j (by omega : j ≤ 2*r)]
  have he : 2*r+2-j = (2*r+2-(j+1))+1 := by omega
  rw [he, Nat.pow_succ 2, Nat.pow_succ 3]
  ac_rfl

theorem g_step_right (r j : Nat) (h : 2*r ≤ j) : g r (j+1) = 2*g r j := by
  rw [g_right r (j+1) (by omega), g_right r j h, Nat.pow_succ]
  ac_rfl

theorem g_monotone_left (r j : Nat) (h : j ≤ 2*r) : g r (2*r) ≤ g r j := by
  have aux : ∀ k, j+k ≤ 2*r → g r (j+k) ≤ g r j := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have hs := g_step_left r (j+k) (by omega)
      have hi := ih (by omega)
      have hnext : g r (j+k+1) ≤ g r (j+k) := by omega
      exact Nat.le_trans hnext hi
  have hh : j+(2*r-j) = 2*r := by omega
  simpa [hh] using aux (2*r-j) (by omega)

theorem g_monotone_right (r j : Nat) (h : 2*r ≤ j) : g r (2*r) ≤ g r j := by
  rw [g_right r (2*r) (by omega), g_right r j h]
  exact Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by decide : 0 < 2) h)

/-- For any starting cardinality, grouping the four subsets of two elements
produces at least the required factor for 3 times the four-colouring term. -/
theorem two_block (r j : Nat) :
    48*4^r ≤ g r j + 2*g r (j+1) + g r (j+2) := by
  have hc := g_center r
  by_cases h0 : j ≥ 2*r
  · have h := g_monotone_right r j h0
    have h1 := g_step_right r j h0
    have h2 := g_step_right r (j+1) (by omega)
    have he : j+1+1 = j+2 := by omega
    rw [he] at h2
    omega
  by_cases h1 : j+1 = 2*r
  · have hs := g_step_left r j (by omega)
    have ht := g_step_right r (j+1) (by omega)
    rw [h1] at hs ht
    have h' : j+2 = 2*r+1 := by omega
    rw [h', h1]
    omega
  · have h2 : j+2 ≤ 2*r := by omega
    have hs := g_step_left r j (by omega)
    have ht := g_step_left r (j+1) h2
    have hm := g_monotone_left r (j+2) h2
    have he : j+1+1 = j+2 := by omega
    rw [he] at ht
    omega

/-- Uniform at every d≥2, including arbitrary offset. -/
theorem subset_lower (r d j : Nat) : 48*4^r*2^d ≤ T r (d+2) j := by
  induction d generalizing j with
  | zero =>
    have h := two_block r j
    simp only [Nat.pow_zero, Nat.mul_one, T] at *
    have he : j+1+1 = j+2 := by omega
    rw [he]
    omega
  | succ d ih =>
    have h0 := ih j
    have h1 := ih (j+1)
    have he : d+1+2 = d+2+1 := by omega
    rw [he, T, Nat.pow_succ]
    have hm : 48*4^r*(2^d*2) = 2*(48*4^r*2^d) := by ac_rfl
    rw [hm]
    omega

/-- d=1 has at least three units of surplus, which pay for the unique
intersection equal to the full connected edge set. -/
theorem one_block (r : Nat) : 24*4^r+3 ≤ g r 0 + g r 1 := by
  cases r with
  | zero => decide
  | succ r =>
    rw [g_left (r+1) 0 (by omega), g_left (r+1) 1 (by omega)]
    have h0 : 2*(r+1)+2-0 = 2*r+4 := by omega
    have h1 : 2*(r+1)+2-1 = 2*r+3 := by omega
    rw [h0,h1, Nat.pow_add 3 (2*r) 4, Nat.pow_add 3 (2*r) 3, Nat.pow_mul 3 2 r, Nat.pow_succ 4]
    have h : 4^r ≤ 9^r := Nat.pow_le_pow_left (by decide) r
    simp only [Nat.pow_zero, Nat.pow_one, Nat.reducePow, Nat.one_mul] at *
    have hp : 0 < 4^r := Nat.pow_pos (by decide)
    omega

/-- Every nonempty outer edge set has the target bound. -/
theorem nonempty_lower (r d : Nat) (h : 1 ≤ d) : 3*4^(r+1)*2^d ≤ T r d 0 := by
  cases d with
  | zero => omega
  | succ d =>
    cases d with
    | zero =>
      have h := one_block r
      simp [T, Nat.pow_succ, Nat.pow_zero] at *
      omega
    | succ d =>
      have h := subset_lower r d 0
      have he : d+1+1 = d+2 := by omega
      rw [he, Nat.pow_add 2 d 2, Nat.pow_succ 4]
      have hm : 3*(4^r*4)*(2^d*2^2) = 48*4^r*2^d := by
        change 3*(4^r*4)*(2^d*4) = 48*4^r*2^d
        rw [← Nat.mul_assoc 3 (4^r) 4, Nat.mul_comm 3 (4^r), Nat.mul_assoc (4^r) 3 4]
        rw [Nat.mul_assoc (4^r) (3*4) (2^d*4), ← Nat.mul_assoc (3*4) (2^d) 4]
        rw [Nat.mul_comm (3*4) (2^d), Nat.mul_assoc (2^d) (3*4) 4]
        change 4^r*(2^d*48) = 48*4^r*2^d
        ac_rfl
      rw [hm]
      exact h

#print axioms two_block
#print axioms subset_lower
#print axioms one_block
#print axioms nonempty_lower

end SigmaSubdivision11
