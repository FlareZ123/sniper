import Std

namespace GolombReview80

/-- The nonpositive zero extension is represented by saturating subtraction on Nat,
    with `a 0 = 0`. Window length is the third argument. -/
def window (a : Nat → Nat) (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => window a n k + a (n-k)

/-- Finite sliding window enclosure. The bound is uniform even at the zero boundary. -/
theorem window_bounds (a : Nat → Nat) (r M n k : Nat)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x + M) (hk : k ≤ r) :
    window a n k ≤ k*a n ∧ k*a n ≤ window a n k + k*M := by
  induction k with
  | zero => simp [window]
  | succ k ih =>
    have hkr : k ≤ r := by omega
    obtain ⟨hl, hu⟩ := ih hkr
    have hl' : a (n-k) ≤ a n := mono _ _ (by omega)
    have hu' : a n ≤ a (n-k) + M :=
      Nat.le_trans (mono _ _ (by omega)) (step (n-k))
    simp only [window, Nat.succ_mul]
    omega

/-- Iterated length-r increment bound, valid for arbitrary starting index. -/
theorem iterated_step (a : Nat → Nat) (r M n k : Nat)
    (step : ∀ x, a (x+r) ≤ a x + M) :
    a (n+k*r) ≤ a n + k*M := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc]
    have h := step (n+k*r)
    rw [Nat.succ_mul]
    omega

/-- Exact self-reference produces the double-window error and the sharper
    one-scale bound used in the compact-scale limit. -/
theorem scaled_enclosure (a : Nat → Nat) (r M n : Nat)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x + M)
    (self : ∀ x, a (window a x r) = x) :
    window a n r ≤ a (r*n) ∧
    a (r*n) ≤ window a n r + M*M := by
  let S := fun x => window a x r
  have hw := window_bounds a r M (S n) r mono step (Nat.le_refl r)
  change S (S n) ≤ r*a (S n) ∧ r*a (S n) ≤ S (S n)+r*M at hw
  rw [self n] at hw
  have hs : a (S (S n)) = S n := self (S n)
  have low := mono (S (S n)) (r*n) hw.1
  have hhi := mono (r*n) (S (S n)+r*M) hw.2
  have hi := iterated_step a r M (S (S n)) M step
  rw [hs] at low hi
  rw [Nat.mul_comm r M] at hhi
  exact ⟨low, Nat.le_trans hhi hi⟩

/-- The approximate scale relation |a(r n)-r a(n)| <= r M,
    stated without truncated signed subtraction. -/
theorem scale_defect (a : Nat → Nat) (r M n : Nat)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x + M)
    (self : ∀ x, a (window a x r) = x) (hM : M ≤ r) :
    a (r*n) ≤ r*a n + r*M ∧ r*a n ≤ a (r*n)+r*M := by
  obtain ⟨slo, shi⟩ := scaled_enclosure a r M n mono step self
  obtain ⟨wlo, whi⟩ := window_bounds a r M n r mono step (Nat.le_refl r)
  have hmul : M*M ≤ r*M := Nat.mul_le_mul_right M hM
  omega

/-- Direct kernel statement: the source's exact self-reference plus monotonicity and
    the source's global r-increment bound imply both finite enclosures. -/
theorem main (a : Nat → Nat) (r M : Nat) (zero : a 0 = 0)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x + M)
    (self : ∀ x, a (window a x r) = x) (hM : M ≤ r) :
    ∀ n, window a n r ≤ r*a n ∧ r*a n ≤ window a n r+r*M ∧
    window a n r ≤ a (r*n) ∧ a (r*n) ≤ window a n r+M*M ∧
    a (r*n) ≤ r*a n+r*M ∧ r*a n ≤ a (r*n)+r*M := by
  intro n
  have _ := zero
  exact ⟨(window_bounds a r M n r mono step (Nat.le_refl r)).1,
    (window_bounds a r M n r mono step (Nat.le_refl r)).2,
    (scaled_enclosure a r M n mono step self).1,
    (scaled_enclosure a r M n mono step self).2,
    (scale_defect a r M n mono step self hM).1,
    (scale_defect a r M n mono step self hM).2⟩

#print axioms window_bounds
#print axioms iterated_step
#print axioms scaled_enclosure
#print axioms scale_defect
#print axioms main
end GolombReview80
