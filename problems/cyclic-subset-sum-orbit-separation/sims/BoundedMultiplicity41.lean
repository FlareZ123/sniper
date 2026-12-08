import Std
namespace BoundedMultiplicity41

/-- Prefix sum, starting at index zero. -/
def pref (a : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref a n + a n

theorem scaled_dominance (A : Int) (a : Nat → Int)
    (h0 : 0 < a 0) (h1 : A*a 0 < a 1)
    (hstep : ∀ n, 1 ≤ n → (A+1)*a n ≤ a (n+1)) :
    ∀ n, A*pref a n < a n := by
  intro n
  induction n with
  | zero => simpa [pref] using h0
  | succ n ih =>
    cases n with
    | zero => simpa [pref] using h1
    | succ j =>
      have h := hstep (j+1) (by omega)
      rw [Int.add_mul, Int.one_mul] at h
      simp only [pref, Int.mul_add] at *
      omega

theorem three_pow (A : Nat) : 2*A+1 ≤ 3^A := by
  induction A with
  | zero => decide
  | succ A ih =>
    rw [Nat.pow_succ]
    omega

theorem four_pow (A : Nat) : 3*A+1 ≤ 4^A := by
  induction A with
  | zero => decide
  | succ A ih =>
    rw [Nat.pow_succ]
    omega

theorem consecutive_step (A Q r : Nat) (hA : 1 ≤ A)
    (hQ : 2*A+1 ≤ Q) (hr : 3 ≤ r) :
    (A+1)*r ≤ Q*(r-1) := by
  have h : (A+1)*r ≤ (2*A+1)*(r-1) := by
    obtain ⟨t, ht⟩ : ∃ t : Nat, r=t+3 := ⟨r-3, by omega⟩
    rw [ht]
    have he : t+3-1=t+2 := by omega
    rw [he]
    grind
  exact Nat.le_trans h (Nat.mul_le_mul_right _ hQ)

theorem odd_step (A Q r : Nat) (hA : 1 ≤ A)
    (hQ : 3*A+1 ≤ Q) (hr : 5 ≤ r) :
    (A+1)*r ≤ Q*(r-2) := by
  have h : (A+1)*r ≤ (3*A+1)*(r-2) := by
    obtain ⟨t, ht⟩ : ∃ t : Nat, r=t+5 := ⟨r-5, by omega⟩
    rw [ht]
    have he : t+5-2=t+3 := by omega
    rw [he]
    grind
  exact Nat.le_trans h (Nat.mul_le_mul_right _ hQ)

theorem positive_dominant (B T : Int) (h : T < B) (x : Int)
    (hx : -T ≤ x ∧ x ≤ T) : 0 < B+x ∧ -B+x < 0 := by omega

#print axioms scaled_dominance
#print axioms three_pow
#print axioms four_pow
#print axioms consecutive_step
#print axioms odd_step
#print axioms positive_dominant
end BoundedMultiplicity41
