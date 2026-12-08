import Std

namespace OrbitDominance15

def pref (a : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref a n + a (n+1)

/-- The superincreasing conclusion needs only the two base inequalities
and factor-two growth from the second step onward. Positive rational
sequences reduce to this integer lemma on any finite prefix by clearing
all denominators. -/
theorem superincreasing (a : Nat → Int)
    (h1 : 0 < a 1) (h2 : a 1 < a 2)
    (hg : ∀ j : Nat, 2 ≤ j → 2 * a j ≤ a (j+1)) :
    ∀ n : Nat, pref a n < a (n+1) := by
  intro n
  induction n with
  | zero => simpa [pref] using h1
  | succ n ih =>
    cases n with
    | zero => simpa [pref] using h2
    | succ j =>
      have h := hg (j+2) (by omega)
      change 2 * a (j+1+1) ≤ a (j+1+1+1) at h
      change pref a (j+1) + a (j+1+1) < a (j+1+1+1)
      omega

/-- Coordinatewise upper and lower bounds pass to the prefix. -/
theorem pref_bounds (a b : Nat → Int)
    (h : ∀ j, -b j ≤ a j ∧ a j ≤ b j) :
    ∀ n, -pref b n ≤ pref a n ∧ pref a n ≤ pref b n := by
  intro n
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    have hj := h (n+1)
    simp only [pref]
    omega

theorem no_cancellation (a b : Nat → Int)
    (h1 : 0 < b 1) (h2 : b 1 < b 2)
    (hg : ∀ j : Nat, 2 ≤ j → 2 * b j ≤ b (j+1))
    (h : ∀ j, -b j ≤ a j ∧ a j ≤ b j) (n : Nat) :
    0 < b (n+1) + pref a n ∧ -b (n+1) + pref a n < 0 := by
  have hd := superincreasing b h1 h2 hg n
  have hb := pref_bounds a b h n
  omega

/-- Central binomial growth after multiplying away denominators:
(r-1)(4r-2) >= 2r^2 for r >= 3, since the difference is
2(r-3)r+2. -/
theorem central_growth (r : Nat) (hr : 3 ≤ r) :
    2*r*r ≤ (r-1)*(4*r-2) := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, r = t+3 := ⟨r-3, by omega⟩
  have he : (t+3-1) = t+2 := by omega
  have hf : 4*(t+3)-2 = 4*t+10 := by omega
  rw [he, hf]
  grind

#print axioms superincreasing
#print axioms pref_bounds
#print axioms no_cancellation
#print axioms central_growth
end OrbitDominance15
