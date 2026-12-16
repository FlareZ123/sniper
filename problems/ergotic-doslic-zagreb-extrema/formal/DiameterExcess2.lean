import Std

structure Vec where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def dominates (u v : Vec) : Prop := u.a >= v.a ∧ u.b >= v.b ∧ u.c >= v.c
def score (v : Vec) (A B C : Nat) : Nat := v.a * A + v.b * B + v.c * C
def dominatesB (u v : Vec) : Bool :=
  decide (u.a >= v.a) && decide (u.b >= v.b) && decide (u.c >= v.c)

abbrev upperCovered (vs ps : List Vec) : Prop :=
  vs.all (fun v => ps.any (fun p => dominatesB p v)) = true
abbrev lowerCovered (vs ps : List Vec) : Prop :=
  vs.all (fun v => ps.any (fun p => dominatesB v p)) = true
abbrev listed (ps vs : List Vec) : Prop := ps.all (fun p => vs.contains p) = true

theorem score_mono {u v : Vec} {A B C : Nat} (h : dominates u v) :
    score v A B C <= score u A B C := by
  rcases h with ⟨hA, hB, hC⟩
  dsimp [score]
  exact Nat.add_le_add (Nat.add_le_add
    (Nat.mul_le_mul_right A hA) (Nat.mul_le_mul_right B hB))
    (Nat.mul_le_mul_right C hC)

def allD2 : List Vec := [{a := 0, b := 0, c := 0}, {a := 0, b := 0, c := 4}, {a := 0, b := 0, c := 6}, {a := 0, b := 2, c := 0}, {a := 0, b := 2, c := 6}, {a := 0, b := 4, c := 0}, {a := 0, b := 4, c := 4}, {a := 0, b := 6, c := 0}, {a := 0, b := 6, c := 6}, {a := 1, b := 1, c := 4}, {a := 1, b := 5, c := 4}, {a := 2, b := 4, c := 4}, {a := 4, b := 4, c := 4}]
def maxD2 : List Vec := [{a := 0, b := 6, c := 6}, {a := 1, b := 5, c := 4}, {a := 4, b := 4, c := 4}]
def minD2 : List Vec := [{a := 0, b := 0, c := 0}]
theorem maxCoveredD2 : upperCovered allD2 maxD2 := by decide
theorem minCoveredD2 : lowerCovered allD2 minD2 := by decide
theorem maxAttainedD2 : listed maxD2 allD2 := by decide
theorem minAttainedD2 : listed minD2 allD2 := by decide

def allD3 : List Vec := [{a := 0, b := 0, c := 0}, {a := 0, b := 4, c := 0}, {a := 0, b := 4, c := 4}, {a := 0, b := 4, c := 6}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 6, c := 6}, {a := 3, b := 3, c := 0}, {a := 3, b := 5, c := 4}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}]
def maxD3 : List Vec := [{a := 1, b := 7, c := 4}, {a := 2, b := 6, c := 6}, {a := 3, b := 5, c := 4}, {a := 4, b := 4, c := 4}]
def minD3 : List Vec := [{a := 0, b := 0, c := 0}]
theorem maxCoveredD3 : upperCovered allD3 maxD3 := by decide
theorem minCoveredD3 : lowerCovered allD3 minD3 := by decide
theorem maxAttainedD3 : listed maxD3 allD3 := by decide
theorem minAttainedD3 : listed minD3 allD3 := by decide

def allD4 : List Vec := [{a := 0, b := 4, c := 0}, {a := 0, b := 4, c := 4}, {a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 0}, {a := 1, b := 7, c := 4}, {a := 2, b := 2, c := 2}, {a := 2, b := 2, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 2, c := 8}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 4, c := 6}, {a := 2, b := 4, c := 8}, {a := 2, b := 6, c := 0}, {a := 2, b := 6, c := 4}, {a := 2, b := 6, c := 6}, {a := 2, b := 8, c := 8}, {a := 3, b := 3, c := 0}, {a := 3, b := 3, c := 4}, {a := 3, b := 5, c := 0}, {a := 3, b := 5, c := 4}, {a := 3, b := 7, c := 4}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def maxD4 : List Vec := [{a := 2, b := 8, c := 8}, {a := 3, b := 7, c := 4}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def minD4 : List Vec := [{a := 0, b := 4, c := 0}, {a := 1, b := 1, c := 0}]
theorem maxCoveredD4 : upperCovered allD4 maxD4 := by decide
theorem minCoveredD4 : lowerCovered allD4 minD4 := by decide
theorem maxAttainedD4 : listed maxD4 allD4 := by decide
theorem minAttainedD4 : listed minD4 allD4 := by decide

def allD5 : List Vec := [{a := 0, b := 4, c := 0}, {a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 0}, {a := 1, b := 7, c := 4}, {a := 2, b := 2, c := 0}, {a := 2, b := 2, c := 2}, {a := 2, b := 2, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 2, c := 8}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 4, c := 6}, {a := 2, b := 4, c := 8}, {a := 2, b := 6, c := 0}, {a := 2, b := 6, c := 4}, {a := 2, b := 6, c := 6}, {a := 2, b := 8, c := 4}, {a := 2, b := 8, c := 8}, {a := 3, b := 3, c := 0}, {a := 3, b := 3, c := 4}, {a := 3, b := 5, c := 0}, {a := 3, b := 5, c := 4}, {a := 3, b := 7, c := 0}, {a := 3, b := 7, c := 4}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def maxD5 : List Vec := [{a := 2, b := 8, c := 8}, {a := 3, b := 7, c := 4}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def minD5 : List Vec := [{a := 0, b := 4, c := 0}, {a := 1, b := 1, c := 0}]
theorem maxCoveredD5 : upperCovered allD5 maxD5 := by decide
theorem minCoveredD5 : lowerCovered allD5 minD5 := by decide
theorem maxAttainedD5 : listed maxD5 allD5 := by decide
theorem minAttainedD5 : listed minD5 allD5 := by decide

def allD6 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 0}, {a := 1, b := 7, c := 4}, {a := 1, b := 9, c := 0}, {a := 2, b := 2, c := 0}, {a := 2, b := 2, c := 2}, {a := 2, b := 2, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 2, c := 8}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 4, c := 6}, {a := 2, b := 4, c := 8}, {a := 2, b := 6, c := 0}, {a := 2, b := 6, c := 4}, {a := 2, b := 6, c := 6}, {a := 2, b := 8, c := 0}, {a := 2, b := 8, c := 4}, {a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 4}, {a := 3, b := 3, c := 0}, {a := 3, b := 3, c := 4}, {a := 3, b := 5, c := 0}, {a := 3, b := 5, c := 4}, {a := 3, b := 7, c := 0}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def maxD6 : List Vec := [{a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 4}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def minD6 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}]
theorem maxCoveredD6 : upperCovered allD6 maxD6 := by decide
theorem minCoveredD6 : lowerCovered allD6 minD6 := by decide
theorem maxAttainedD6 : listed maxD6 allD6 := by decide
theorem minAttainedD6 : listed minD6 allD6 := by decide

def allD7 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 0}, {a := 1, b := 7, c := 4}, {a := 1, b := 9, c := 0}, {a := 2, b := 2, c := 0}, {a := 2, b := 2, c := 2}, {a := 2, b := 2, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 2, c := 8}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 4, c := 6}, {a := 2, b := 4, c := 8}, {a := 2, b := 6, c := 0}, {a := 2, b := 6, c := 4}, {a := 2, b := 6, c := 6}, {a := 2, b := 8, c := 0}, {a := 2, b := 8, c := 4}, {a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 0}, {a := 2, b := 10, c := 4}, {a := 3, b := 3, c := 0}, {a := 3, b := 3, c := 4}, {a := 3, b := 5, c := 0}, {a := 3, b := 5, c := 4}, {a := 3, b := 7, c := 0}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def maxD7 : List Vec := [{a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 4}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def minD7 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}]
theorem maxCoveredD7 : upperCovered allD7 maxD7 := by decide
theorem minCoveredD7 : lowerCovered allD7 minD7 := by decide
theorem maxAttainedD7 : listed maxD7 allD7 := by decide
theorem minAttainedD7 : listed minD7 allD7 := by decide

def allD8 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}, {a := 1, b := 1, c := 4}, {a := 1, b := 1, c := 6}, {a := 1, b := 3, c := 0}, {a := 1, b := 3, c := 4}, {a := 1, b := 3, c := 6}, {a := 1, b := 5, c := 0}, {a := 1, b := 5, c := 4}, {a := 1, b := 5, c := 6}, {a := 1, b := 7, c := 0}, {a := 1, b := 7, c := 4}, {a := 1, b := 9, c := 0}, {a := 2, b := 2, c := 0}, {a := 2, b := 2, c := 2}, {a := 2, b := 2, c := 4}, {a := 2, b := 2, c := 6}, {a := 2, b := 2, c := 8}, {a := 2, b := 4, c := 0}, {a := 2, b := 4, c := 4}, {a := 2, b := 4, c := 6}, {a := 2, b := 4, c := 8}, {a := 2, b := 6, c := 0}, {a := 2, b := 6, c := 4}, {a := 2, b := 6, c := 6}, {a := 2, b := 8, c := 0}, {a := 2, b := 8, c := 4}, {a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 0}, {a := 2, b := 10, c := 4}, {a := 2, b := 12, c := 0}, {a := 3, b := 3, c := 0}, {a := 3, b := 3, c := 4}, {a := 3, b := 5, c := 0}, {a := 3, b := 5, c := 4}, {a := 3, b := 7, c := 0}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def maxD8 : List Vec := [{a := 2, b := 8, c := 8}, {a := 2, b := 10, c := 4}, {a := 2, b := 12, c := 0}, {a := 3, b := 7, c := 4}, {a := 3, b := 9, c := 0}, {a := 4, b := 4, c := 4}, {a := 4, b := 6, c := 0}]
def minD8 : List Vec := [{a := 0, b := 6, c := 0}, {a := 1, b := 1, c := 0}]
theorem maxCoveredD8 : upperCovered allD8 maxD8 := by decide
theorem minCoveredD8 : lowerCovered allD8 minD8 := by decide
theorem maxAttainedD8 : listed maxD8 allD8 := by decide
theorem minAttainedD8 : listed minD8 allD8 := by decide

