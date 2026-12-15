import Std
namespace DigitPrimePower80

-- The digit code of a frequency (least significant digit first).
def encode (p : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x + p * encode p xs

theorem digit_step_unique (p x y a b : Nat) (hp : 0 < p)
    (hx : x < p) (hy : y < p) (h : x + p*a = y + p*b) :
    x = y ∧ a = b := by
  have hm := congrArg (fun t : Nat => t % p) h
  have hm' : x = y := by simpa [Nat.add_mod, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] using hm
  subst y
  have he : p*a = p*b := Nat.add_left_cancel h
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hp he⟩

theorem encode_injective (p : Nat) (hp : 0 < p) (xs ys : List Nat)
    (hl : xs.length = ys.length) (hx : ∀ x ∈ xs, x < p)
    (hy : ∀ y ∈ ys, y < p) (h : encode p xs = encode p ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hxy := digit_step_unique p x y (encode p xs) (encode p ys) hp
        (hx x (by simp)) (hy y (by simp)) (by simpa [encode] using h)
      have ht := ih ys (by simpa using hl)
        (fun z hz => hx z (by simp [hz])) (fun z hz => hy z (by simp [hz])) hxy.2
      simp [hxy.1, ht]

-- Complementary residues modulo an odd radix choose exactly one half.
theorem half_orientation (m u : Nat) (_hu : 0 < u) (hup : u < 2*m+1) :
    (u ≤ m ∧ m < 2*m+1-u) ∨ (m < u ∧ 2*m+1-u ≤ m) := by omega

-- The rank obstruction at odd real orders; r=2k+epsilon, epsilon=0 or 1.
-- There are k+epsilon unordered pairs representing zero, so that many
-- must be counted only once among all unordered pairs with repetition.
theorem even_rank_pairs (k : Nat) :
    (2*k)*(2*k+1)/2 + 1 - k = 2*k*k+1 := by
  have h : (2*k)*(2*k+1) = 2*(2*k*k+k) := by
    simp only [Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
    ac_rfl
  rw [h]; simp; omega

theorem odd_rank_pairs (k : Nat) :
    (2*k+1)*(2*k+2)/2 + 1 - (k+1) = 2*k*k+2*k+1 := by
  have h : (2*k+1)*(2*k+2) = 2*(2*k*k+3*k+1) := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul, Nat.mul_assoc]
    have hkk : k*(2*k) = 2*(k*k) := by ac_rfl
    rw [hkk]
    omega
  rw [h]; simp; omega

-- The four small-order exclusions from n <= floor(r^2/2)+1.
theorem small_rank_obstructions (r : Nat) :
    (3 ≤ r*r/2+1 → 2 ≤ r) ∧
    (9 ≤ r*r/2+1 → 4 ≤ r) ∧
    (27 ≤ r*r/2+1 → 8 ≤ r) ∧
    (25 ≤ r*r/2+1 → 7 ≤ r) := by
  constructor
  · intro h
    by_cases hg : 2 ≤ r
    · exact hg
    · have hr : r=0 ∨ r=1 := by omega
      rcases hr with hr|hr <;> simp_all
  constructor
  · intro h
    by_cases hg : 4 ≤ r
    · exact hg
    · have hr : r=0 ∨ r=1 ∨ r=2 ∨ r=3 := by omega
      rcases hr with hr|hr|hr|hr <;> simp_all
  constructor
  · intro h
    by_cases hg : 8 ≤ r
    · exact hg
    · have hr : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 := by omega
      rcases hr with hr|hr|hr|hr|hr|hr|hr|hr <;> simp_all
  · intro h
    by_cases hg : 7 ≤ r
    · exact hg
    · have hr : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 := by omega
      rcases hr with hr|hr|hr|hr|hr|hr|hr <;> simp_all

#print axioms digit_step_unique
#print axioms encode_injective
#print axioms half_orientation
#print axioms even_rank_pairs
#print axioms odd_rank_pairs
#print axioms small_rank_obstructions
end DigitPrimePower80
