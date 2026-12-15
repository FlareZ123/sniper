import Std

set_option warningAsError true
namespace MPFCount111
variable {V : Type} [DecidableEq V]

def Simple (A : V → V → Bool) : Prop :=
  (∀ x y, A x y = A y x) ∧ (∀ x, A x x = false)

def invol (p : V → V) : Prop := ∀ x, p (p x) = x

def Aut (A : V → V → Bool) (p : V → V) : Prop :=
  ∀ x y, A (p x) (p y) = A x y

def matching (p : V → V) (x y : V) : Bool := decide (p x = y)

def companion (A : V → V → Bool) (p : V → V) (x y : V) : Bool := A (p x) y

def uniqueWitness (B C : V → V → Bool) (x y : V) : Prop :=
  ∃ w, (B x w = true ∧ C w y = true) ∧
       ∀ z, B x z = true ∧ C z y = true → z = w

theorem matching_simple (p : V → V) (hp : invol p) (hfree : ∀ x, p x ≠ x) :
    Simple (matching p) := by
  constructor
  · intro x y
    unfold matching
    have he : (p x = y) ↔ (p y = x) := by
      constructor <;> intro h
      · rw [← h, hp x]
      · rw [← h, hp y]
    by_cases h : p x = y
    · simp [h, he.mp h]
    · have h2 : p y ≠ x := fun hy => h (he.mpr hy)
      simp [h, h2]
  · intro x
    simp [matching, hfree x]

omit [DecidableEq V] in
theorem companion_simple (A : V → V → Bool) (p : V → V)
    (hA : Simple A) (hp : invol p) (ha : Aut A p) (hn : ∀ x, A x (p x) = false) :
    Simple (companion A p) := by
  constructor
  · intro x y
    unfold companion
    have h := ha (p x) y
    rw [hp x] at h
    rw [← h, hA.1 x (p y)]
  · intro x
    unfold companion
    rw [hA.1, hn x]

theorem left_product_witness (A : V → V → Bool) (p : V → V) (hp : invol p) (x y : V) :
    uniqueWitness (matching p) (companion A p) x y ↔ A x y = true := by
  constructor
  · rintro ⟨w, ⟨hb,hc⟩, _⟩
    have he : p x = w := by simpa [matching] using hb
    simpa [companion, ← he, hp x] using hc
  · intro h
    refine ⟨p x, ⟨by simp [matching], by simpa [companion, hp x] using h⟩, ?_⟩
    intro z hz
    have he : p x = z := by simpa [matching] using hz.1
    exact he.symm

theorem right_product_witness (A : V → V → Bool) (p : V → V) (hp : invol p)
    (ha : Aut A p) (x y : V) :
    uniqueWitness (companion A p) (matching p) x y ↔ A x y = true := by
  constructor
  · rintro ⟨w, ⟨hb,hc⟩, _⟩
    have he : p w = y := by simpa [matching] using hc
    have hw : w = p y := by rw [← he, hp w]
    simpa [companion, hw, ha x y] using hb
  · intro h
    refine ⟨p y, ⟨by simpa [companion, ha x y] using h, by simp [matching, hp y]⟩, ?_⟩
    intro z hz
    have he : p z = y := by simpa [matching] using hz.2
    rw [← he, hp z]

theorem no_left_witness_when_zero (A : V → V → Bool) (p : V → V)
    (hp : invol p) (x y : V) (h : A x y = false) :
    ¬ ∃ w, matching p x w = true ∧ companion A p w y = true := by
  rintro ⟨w,hb,hc⟩
  have he : p x = w := by simpa [matching] using hb
  rw [← he] at hc
  simp [companion, hp x, h] at hc

theorem no_right_witness_when_zero (A : V → V → Bool) (p : V → V)
    (hp : invol p) (ha : Aut A p) (x y : V) (h : A x y = false) :
    ¬ ∃ w, companion A p x w = true ∧ matching p w y = true := by
  rintro ⟨w,hb,hc⟩
  have he : p w = y := by simpa [matching] using hc
  have hw : w = p y := by rw [← he, hp w]
  rw [hw] at hb
  simp [companion, ha x y, h] at hb

-- A factor-union component containing positive target degree cannot meet
-- a target isolate: transport preserves the degree in the opposite color.
theorem positive_transport (b c b' c' : Nat) (hb : 0 < b) (hc : 0 < c)
    (h : (0 < b' ∧ c' = c) ∨ (0 < c' ∧ b' = b)) : 0 < b' * c' := by
  rcases h with ⟨hb',rfl⟩ | ⟨hc',rfl⟩ <;> exact Nat.mul_pos (by assumption) (by assumption)

theorem square_free_min_one (b c : Nat) (hb : 0 < b) (hc : 0 < c)
    (h : ¬ (2 ≤ b ∧ 2 ≤ c)) : b = 1 ∨ c = 1 := by omega

theorem oriented_mate (b c : Nat) (hb : 0 < b) (hc : 2 ≤ c)
    (h : ¬ (2 ≤ b ∧ 2 ≤ c)) : b = 1 := by omega

theorem isolate_active_colors (b c : Nat) (h : b*c=0) : b=0 ∨ c=0 := by
  exact Nat.mul_eq_zero.mp h

-- The exact-count recurrence is the weighted involution recurrence.
def count (u v : Nat) : Nat → Nat
  | 0 => 1
  | 1 => u
  | n+2 => u * count u v (n+1) + (n+1) * v * count u v n

theorem count_zero_singletons_odd (v n : Nat) : count 0 v (2*n+1) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h : 2*(n+1)+1 = (2*n+1)+2 := by omega
    rw [show 2*(n+1)+1 = (2*n+1)+2 by omega, count, ih]
    simp

theorem count_zero_singletons_even (v n : Nat) :
    count 0 v (2*n+2) = (2*n+1)*v*count 0 v (2*n) := by
  rw [count]
  simp

end MPFCount111
#print axioms MPFCount111.matching_simple
#print axioms MPFCount111.companion_simple
#print axioms MPFCount111.left_product_witness
#print axioms MPFCount111.right_product_witness
#print axioms MPFCount111.no_left_witness_when_zero
#print axioms MPFCount111.no_right_witness_when_zero
#print axioms MPFCount111.positive_transport
#print axioms MPFCount111.square_free_min_one
#print axioms MPFCount111.oriented_mate
#print axioms MPFCount111.isolate_active_colors
#print axioms MPFCount111.count_zero_singletons_odd
#print axioms MPFCount111.count_zero_singletons_even
