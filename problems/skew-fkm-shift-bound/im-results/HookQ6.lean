import Lean

/-!
Lean arithmetic and support checks for the q=6 hook certificate.
The symbolic polynomial identity and its derivation from the hook
order-polynomial recurrence are proved in hook-five-edge-agent18.md
and checked exactly in sims/hook_fixed_q_symbolic.py.
-/

def choose2 (p : Nat) : Nat := p * (p - 1) / 2
def choose3 (p : Nat) : Nat := p * (p - 1) * (p - 2) / 6
def choose4 (p : Nat) : Nat := p * (p - 1) * (p - 2) * (p - 3) / 24
def choose5 (p : Nat) : Nat := p * (p - 1) * (p - 2) * (p - 3) * (p - 4) / 120

def alpha1Q6 (p : Nat) : Nat := 30 * p
def alpha2Q6 (p : Nat) : Nat := 60 * (choose2 p - 1)
def alpha3Q6 (p : Nat) : Nat := 60 * (choose3 p + 64)
def alpha4Q6 (p : Nat) : Nat := 30 * (choose4 p - 729)
def alpha5Q6 (p : Nat) : Nat := 6 * (choose5 p + 4096)

def betaQ6 (p : Nat) : Nat :=
  ((p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) * (p - 30)) / 720 - 7200

theorem choose4_ge_1365 (p : Nat) (hp : 31 <= p) : 1365 <= choose4 p := by
  have h1 : 15 <= p := by omega
  have h2 : 14 <= p - 1 := by omega
  have h3 : 13 <= p - 2 := by omega
  have h4 : 12 <= p - 3 := by omega
  have h12 : 210 <= p * (p - 1) := by
    calc
      210 = 15 * 14 := by decide
      _ <= p * (p - 1) := Nat.mul_le_mul h1 h2
  have h123 : 2730 <= p * (p - 1) * (p - 2) := by
    calc
      2730 = 210 * 13 := by decide
      _ <= p * (p - 1) * (p - 2) := Nat.mul_le_mul h12 h3
  have h1234 : 32760 <= p * (p - 1) * (p - 2) * (p - 3) := by
    calc
      32760 = 2730 * 12 := by decide
      _ <= p * (p - 1) * (p - 2) * (p - 3) := Nat.mul_le_mul h123 h4
  dsimp [choose4]
  omega

theorem alpha4Q6_ge_19080 (p : Nat) (hp : 31 <= p) :
    19080 <= alpha4Q6 p := by
  have h := choose4_ge_1365 p hp
  dsimp [alpha4Q6]
  omega

theorem betaQ6_ge_55632 (p : Nat) (hp : 31 <= p) :
    55632 <= betaQ6 p := by
  have h1 : 32 <= p + 1 := by omega
  have h2 : 33 <= p + 2 := by omega
  have h3 : 34 <= p + 3 := by omega
  have h4 : 35 <= p + 4 := by omega
  have h5 : 36 <= p + 5 := by omega
  have h6 : 1 <= p - 30 := by omega
  have h12 : 1056 <= (p + 1) * (p + 2) := by
    calc
      1056 = 32 * 33 := by decide
      _ <= (p + 1) * (p + 2) := Nat.mul_le_mul h1 h2
  have h123 : 35904 <= (p + 1) * (p + 2) * (p + 3) := by
    calc
      35904 = 1056 * 34 := by decide
      _ <= (p + 1) * (p + 2) * (p + 3) := Nat.mul_le_mul h12 h3
  have h1234 : 1256640 <= (p + 1) * (p + 2) * (p + 3) * (p + 4) := by
    calc
      1256640 = 35904 * 35 := by decide
      _ <= (p + 1) * (p + 2) * (p + 3) * (p + 4) := Nat.mul_le_mul h123 h4
  have h12345 :
      45239040 <= (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) := by
    calc
      45239040 = 1256640 * 36 := by decide
      _ <= (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) :=
        Nat.mul_le_mul h1234 h5
  have hprod :
      45239040 <=
        (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) * (p - 30) := by
    calc
      45239040 = 45239040 * 1 := by decide
      _ <= (p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) * (p - 30) :=
        Nat.mul_le_mul h12345 h6
  have hdiv :
      62832 <=
        ((p + 1) * (p + 2) * (p + 3) * (p + 4) * (p + 5) * (p - 30)) / 720 := by
    omega
  dsimp [betaQ6]
  omega

def chainShifts (p : Nat) : List Nat := List.range (p + 1)
def base6 : List Nat := [0, 1, 2, 3, 4, 5]
def allOnes6 : List Nat := [1, 1, 1, 1, 1, 1]
def word61 : List Nat := [0, 2, 2, 3, 4, 5]
def word62 : List Nat := [0, 1, 3, 3, 4, 5]
def word63 : List Nat := [0, 1, 2, 4, 4, 5]
def word64 : List Nat := [0, 1, 2, 3, 5, 5]
def word65 : List Nat := [0, 1, 2, 3, 4, 6]
def liftWord (p : Nat) (w : List Nat) : List Nat := chainShifts p ++ w

theorem q6_words_have_shift_bound (p : Nat) (hp : 31 <= p)
    (w : List Nat) (hw : forall a, List.Mem a w -> a <= 6) :
    forall a, List.Mem a (liftWord p w) -> a <= p := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · have hlt : a < p + 1 := by simpa [liftWord, chainShifts] using h
    omega
  · exact Nat.le_trans (hw a h) (by omega)

theorem q6_fixed_words_supported (p : Nat) (hp : 31 <= p) :
    (forall a, List.Mem a (liftWord p base6) -> a <= p) /\
    (forall a, List.Mem a (liftWord p allOnes6) -> a <= p) /\
    (forall a, List.Mem a (liftWord p word61) -> a <= p) /\
    (forall a, List.Mem a (liftWord p word62) -> a <= p) /\
    (forall a, List.Mem a (liftWord p word63) -> a <= p) /\
    (forall a, List.Mem a (liftWord p word64) -> a <= p) /\
    (forall a, List.Mem a (liftWord p word65) -> a <= p) := by
  constructor
  · exact q6_words_have_shift_bound p hp base6 (by decide)
  constructor
  · exact q6_words_have_shift_bound p hp allOnes6 (by decide)
  constructor
  · exact q6_words_have_shift_bound p hp word61 (by decide)
  constructor
  · exact q6_words_have_shift_bound p hp word62 (by decide)
  constructor
  · exact q6_words_have_shift_bound p hp word63 (by decide)
  constructor
  · exact q6_words_have_shift_bound p hp word64 (by decide)
  · exact q6_words_have_shift_bound p hp word65 (by decide)
