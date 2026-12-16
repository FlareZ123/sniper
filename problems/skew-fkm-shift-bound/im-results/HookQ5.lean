import Lean

/-!
A small Lean 4 check for the explicit q=5 hook certificate.
The paper proof in hook-five-edge-agent18.md establishes the polynomial
identity and the binomial coefficient-count identity.  This file checks
the arithmetic positivity at the stated threshold and the support/length
of every shift word used by that certificate.
-/

def choose2 (p : Nat) : Nat := p * (p - 1) / 2
def choose3 (p : Nat) : Nat := p * (p - 1) * (p - 2) / 6
def choose4 (p : Nat) : Nat := p * (p - 1) * (p - 2) * (p - 3) / 24

def alpha1 (p : Nat) : Nat := 20 * p
def alpha2 (p : Nat) : Nat := 30 * (choose2 p + 1)
def alpha3 (p : Nat) : Nat := 20 * (choose3 p - 32)
def alpha4 (p : Nat) : Nat := 5 * (choose4 p + 243)

def beta (p : Nat) : Nat :=
  ((p + 1) * (p + 2) * (p + 3) * (p + 4) * (p - 20)) / 120 - 720

theorem choose3_ge_35 (p : Nat) (hp : 21 ≤ p) : 35 ≤ choose3 p := by
  have h1 : 7 ≤ p := by omega
  have h2 : 6 ≤ p - 1 := by omega
  have h3 : 5 ≤ p - 2 := by omega
  have h12 : 42 ≤ p * (p - 1) := by
    calc
      42 = 7 * 6 := by decide
      _ ≤ p * (p - 1) := Nat.mul_le_mul h1 h2
  have h123 : 210 ≤ p * (p - 1) * (p - 2) := by
    calc
      210 = 42 * 5 := by decide
      _ ≤ p * (p - 1) * (p - 2) := Nat.mul_le_mul h12 h3
  dsimp [choose3]
  omega

theorem alpha3_ge_60 (p : Nat) (hp : 21 ≤ p) : 60 ≤ alpha3 p := by
  have h := choose3_ge_35 p hp
  dsimp [alpha3]
  omega

theorem beta_ge_1810 (p : Nat) (hp : 21 ≤ p) : 1810 ≤ beta p := by
  have h1 : 22 ≤ p + 1 := by omega
  have h2 : 23 ≤ p + 2 := by omega
  have h3 : 24 ≤ p + 3 := by omega
  have h4 : 25 ≤ p + 4 := by omega
  have h5 : 1 ≤ p - 20 := by omega
  have h12 : 506 ≤ (p + 1) * (p + 2) := by
    calc
      506 = 22 * 23 := by decide
      _ ≤ (p + 1) * (p + 2) := Nat.mul_le_mul h1 h2
  have h123 : 12144 ≤ (p + 1) * (p + 2) * (p + 3) := by
    calc
      12144 = 506 * 24 := by decide
      _ ≤ (p + 1) * (p + 2) * (p + 3) := Nat.mul_le_mul h12 h3
  have h1234 : 303600 ≤ (p + 1) * (p + 2) * (p + 3) * (p + 4) := by
    calc
      303600 = 12144 * 25 := by decide
      _ ≤ (p + 1) * (p + 2) * (p + 3) * (p + 4) := Nat.mul_le_mul h123 h4
  have hprod :
      303600 ≤ (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p - 20) := by
    calc
      303600 = 303600 * 1 := by decide
      _ ≤ (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p - 20) :=
        Nat.mul_le_mul h1234 h5
  have hdiv :
      2530 ≤ ((p + 1) * (p + 2) * (p + 3) * (p + 4) * (p - 20)) / 120 := by
    omega
  dsimp [beta]
  omega

def chainShifts (p : Nat) : List Nat := List.range (p + 1)
def base5 : List Nat := [0, 1, 2, 3, 4]
def allOnes5 : List Nat := [1, 1, 1, 1, 1]
def word1 : List Nat := [0, 2, 2, 3, 4]
def word2 : List Nat := [0, 1, 3, 3, 4]
def word3 : List Nat := [0, 1, 2, 4, 4]
def word4 : List Nat := [0, 1, 2, 3, 5]

def liftWord (p : Nat) (w : List Nat) : List Nat := chainShifts p ++ w

theorem q5_words_have_length (p : Nat) (w : List Nat) (hw : w.length = 5) :
    (liftWord p w).length = p + 6 := by
  simp [liftWord, chainShifts, hw]
  omega

theorem q5_words_have_shift_bound (p : Nat) (hp : 21 ≤ p)
    (w : List Nat) (hw : ∀ a ∈ w, a ≤ 5) :
    ∀ a ∈ liftWord p w, a ≤ p := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · have hlt : a < p + 1 := by simpa [liftWord, chainShifts] using h
    omega
  · exact Nat.le_trans (hw a h) (by omega)

theorem q5_fixed_words_supported (p : Nat) (hp : 21 ≤ p) :
    (∀ a ∈ liftWord p base5, a ≤ p) ∧
    (∀ a ∈ liftWord p allOnes5, a ≤ p) ∧
    (∀ a ∈ liftWord p word1, a ≤ p) ∧
    (∀ a ∈ liftWord p word2, a ≤ p) ∧
    (∀ a ∈ liftWord p word3, a ≤ p) ∧
    (∀ a ∈ liftWord p word4, a ≤ p) := by
  constructor
  · exact q5_words_have_shift_bound p hp base5 (by decide)
  constructor
  · exact q5_words_have_shift_bound p hp allOnes5 (by decide)
  constructor
  · exact q5_words_have_shift_bound p hp word1 (by decide)
  constructor
  · exact q5_words_have_shift_bound p hp word2 (by decide)
  constructor
  · exact q5_words_have_shift_bound p hp word3 (by decide)
  · exact q5_words_have_shift_bound p hp word4 (by decide)

theorem q5_boundary_coefficients :
    alpha1 21 = 420 ∧ alpha2 21 = 6330 ∧ alpha3 21 = 25960 ∧
    alpha4 21 = 31140 ∧ beta 21 = 1810 := by
  decide
