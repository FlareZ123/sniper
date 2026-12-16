import Std

set_option warningAsError true

namespace BierCounts114

/-- Each label is absent, isolated, or in the simplex part. -/
inductive Tag where
  | absent | isolated | simplex
  deriving DecidableEq, Repr

def words : Nat → List (List Tag)
  | 0 => [[]]
  | n+1 => (words n).map (Tag.absent :: ·) ++
           (words n).map (Tag.isolated :: ·) ++
           (words n).map (Tag.simplex :: ·)

def sCount : List Tag → Nat
  | [] => 0
  | Tag.simplex :: xs => Nat.succ (sCount xs)
  | _ :: xs => sCount xs

def noSimplex (n : Nat) : Nat := (words n).countP (fun w => sCount w == 0)
def singletonSimplex (n : Nat) : Nat := (words n).countP (fun w => sCount w == 1)

theorem wordsLength (n : Nat) : (words n).length = 3^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words, ih, Nat.pow_succ]; omega

theorem noSimplexCount (n : Nat) : noSimplex n = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold noSimplex at *
    simp [words, sCount, Function.comp_def, ih, Nat.pow_succ]
    omega

theorem singletonRec (n : Nat) : singletonSimplex (n+1) =
    2 * singletonSimplex n + noSimplex n := by
  unfold singletonSimplex noSimplex
  simp [words, sCount, Function.comp_def]
  omega

theorem singletonCount (n : Nat) : singletonSimplex (n+1) = (n+1)*2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [singletonRec, ih, noSimplexCount, Nat.pow_succ]
    grind

/-- Canonical simplex-plus-isolate words exclude singleton simplex parts,
    and one further word (the all-simplex word). -/
def canonicalCount (n : Nat) : Nat :=
  (words n).length - singletonSimplex n - 1

theorem canonicalClosed (n : Nat) : canonicalCount (n+1) =
    3^(n+1) - (n+1)*2^n - 1 := by
  simp [canonicalCount, wordsLength, singletonCount]

/-- In dimensions >=3, the n dual-overlap words and n self-dual exceptional
    ideals cancel exactly. This is the arithmetic form of inclusion-exclusion. -/
theorem totalClosed (n : Nat) : 2 * canonicalCount (n+1) =
    2 * 3^(n+1) - (n+1)*2^(n+1) - 2 := by
  rw [canonicalClosed]
  simp only [Nat.mul_sub_left_distrib, Nat.pow_succ]
  congr 2
  ac_rfl

/-- For d=m+3, the m middle rows, in reverse order, have sizes 4,5,...,m+3. -/
def middleCount : Nat → Nat
  | 0 => 0
  | m+1 => middleCount m + m + 4

theorem middleTwice (m : Nat) : 2*middleCount m = m*(m+7) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [middleCount, Nat.mul_add, Nat.add_mul] at *
    omega

theorem typeCountTwice (m : Nat) : 2*((m+3)+2+4+middleCount m) = (m+3)*(m+6) := by
  have h := middleTwice m
  simp only [Nat.mul_add, Nat.add_mul] at *
  omega

theorem typeCount (d : Nat) (hd : 3 ≤ d) :
    d+2+4+middleCount (d-3) = d*(d+3)/2 := by
  have h := typeCountTwice (d-3)
  have h1 : d-3+3 = d := by omega
  have h2 : d-3+6 = d+3 := by omega
  rw [h1,h2] at h
  omega

#print axioms wordsLength
#print axioms noSimplexCount
#print axioms singletonRec
#print axioms singletonCount
#print axioms canonicalClosed
#print axioms totalClosed
#print axioms middleTwice
#print axioms typeCount

end BierCounts114
