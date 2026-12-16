import Std
namespace DPVSingleton43

-- Characteristic gaps listed in reverse order: xi_m, xi_(m-1), ... .
-- Thus oddSuffix starts true and flips after each odd-block gap.
def low : Bool → List Nat → Nat
  | _, [] => 0
  | b, x :: xs => (if b then x else 0) + low (!b) xs

def high : Bool → List Nat → Nat
  | _, [] => 0
  | b, x :: xs => (if b then x else 2*x) + high (!b) xs

def evenGaps : Bool → List Nat → Nat
  | _, [] => 0
  | b, x :: xs => (if b then 0 else x) + evenGaps (!b) xs

theorem high_eq_low_plus_twice (xs : List Nat) (b : Bool) :
    high b xs = low b xs + 2 * evenGaps b xs := by
  induction xs generalizing b with
  | nil => simp [high, low, evenGaps]
  | cons x xs ih =>
    cases b <;> simp [high, low, evenGaps, ih] <;> omega

theorem two_gap_difference (a b : Nat) (xs : List Nat) (hb : b > 0) :
    low true (a :: b :: xs) + 2 ≤ high true (a :: b :: xs) := by
  rw [high_eq_low_plus_twice]
  simp [evenGaps]
  omega

theorem non_singleton (xs : List Nat) (h : xs.length ≥ 2)
    (hp : ∀ x ∈ xs, x > 0) (n : Nat) (hn : high true xs ≤ n) :
    low true xs ≠ n := by
  cases xs with
  | nil => simp at h
  | cons a xs =>
    cases xs with
    | nil => simp at h
    | cons b ys =>
      have hb := hp b (by simp)
      have hd := two_gap_difference a b ys hb
      omega

-- Abstract exact biconditional given the two known small-distance cases
-- and a low/high witness for every longer positive gap list.
theorem singleton_characterization (xs : List Nat) (Z : Nat → Prop)
    (hp : ∀ x ∈ xs, x > 0)
    (h0 : xs = [] → ∀ n, Z n ↔ n = 0)
    (h1 : ∀ a, xs = [a] → ∀ n, Z n ↔ n = a)
    (h2 : xs.length ≥ 2 → Z (low true xs) ∧ ∃ n, Z n ∧ high true xs ≤ n) :
    xs.length = 1 ↔ ∃ a : Nat, a > 0 ∧ ∀ n, Z n ↔ n = a := by
  constructor
  · intro hx
    cases xs with
    | nil => simp at hx
    | cons a ys =>
      have he : ys = [] := by simpa using hx
      subst ys
      exact ⟨a, hp a (by simp), h1 a rfl⟩
  · intro hx
    rcases hx with ⟨a, ha, hz⟩
    cases xs with
    | nil =>
      have z0 := (h0 rfl 0).2 rfl
      have := (hz 0).1 z0
      omega
    | cons b ys =>
      cases ys with
      | nil => simp
      | cons c ys =>
        have hl : (b :: c :: ys).length ≥ 2 := by simp
        rcases h2 hl with ⟨hlo, n, hzn, hhi⟩
        have e1 := (hz _).1 hlo
        have e2 := (hz _).1 hzn
        exact False.elim ((non_singleton _ hl hp n hhi) (e1.trans e2.symm))

#print axioms high_eq_low_plus_twice
#print axioms two_gap_difference
#print axioms non_singleton
#print axioms singleton_characterization
end DPVSingleton43
