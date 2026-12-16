import Std

/-! Arithmetic certificate for Knor--Sedlar--Skrekovski--Zhang Problem 14.
For positive layer sizes, the geodesic counting formula is established
combinatorially in the companion manuscript. This file checks the all-k
identity for that formula, not a separately defined graph metric. -/
namespace LayeredGeodesic9

structure Scan where
  last : Int
  total : Int
  prev : Int
  adj2 : Int
  deriving DecidableEq, Repr

def init : Scan := ⟨0, 0, 0, 0⟩

def step (s : Scan) (a : Int) : Scan :=
  let l := a * (s.last + 1)
  ⟨l, s.total + l, a, s.adj2 + s.prev * a * (s.prev + a - 2)⟩

def scan (a : List Int) : Scan := a.foldl step init

def count4 (a : List Int) : Int :=
  let s := scan a
  4 * s.total + 2 * s.adj2

def U (k : Nat) : List Int := List.replicate (k+2) 3

def H (k : Nat) : List Int := [1,2] ++ List.replicate k 3 ++ [2,1]

def rep3 : Nat → Scan → Scan
  | 0, s => s
  | k+1, s => step (rep3 k s) 3

theorem fold_rep3 (k : Nat) (s : Scan) :
    (List.replicate k (3 : Int)).foldl step s = rep3 k s := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ', List.foldl_append, ih]
    rfl

-- The three-layer core following the left end block.
def hs : Scan := ⟨4,5,2,2⟩
-- Uniform scan after two initial triple layers.
def us : Scan := ⟨12,15,3,36⟩

theorem hs_eq : scan [1,2] = hs := by decide

theorem us_eq : scan [3,3] = us := by decide

theorem coreH (k : Nat) :
    let s := rep3 k hs
    2*s.last + 3 = 11 * (3 : Int)^k ∧
    4*s.total + 6*(k : Int) + 13 = 33 * (3 : Int)^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    change (2*(rep3 k hs).last + 3 = 11 * (3 : Int)^k ∧
      4*(rep3 k hs).total + 6*(k : Int) + 13 = 33 * (3 : Int)^k) at ih
    rcases ih with ⟨hl, ht⟩
    simp [rep3, step, Int.pow_succ, Int.natCast_succ]
    omega

theorem coreU (k : Nat) :
    let s := rep3 k us
    2*s.last + 3 = 27 * (3 : Int)^k ∧
    4*s.total + 6*(k : Int) + 21 = 81 * (3 : Int)^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    change (2*(rep3 k us).last + 3 = 27 * (3 : Int)^k ∧
      4*(rep3 k us).total + 6*(k : Int) + 21 = 81 * (3 : Int)^k) at ih
    rcases ih with ⟨hl, ht⟩
    simp [rep3, step, Int.pow_succ, Int.natCast_succ]
    omega

theorem coreH_adj (k : Nat) :
    let s := rep3 (k+1) hs
    s.prev = 3 ∧ s.adj2 = 36*(k : Int) + 20 := by
  induction k with
  | zero => decide
  | succ k ih =>
    change (rep3 (k+1) hs).prev = 3 ∧
      (rep3 (k+1) hs).adj2 = 36*(k : Int)+20 at ih
    rcases ih with ⟨hp, ha⟩
    simp [rep3, step, Int.natCast_succ] at hp ha ⊢
    omega

theorem coreU_adj (k : Nat) :
    let s := rep3 k us
    s.prev = 3 ∧ s.adj2 = 36*(k : Int) + 36 := by
  induction k with
  | zero => decide
  | succ k ih =>
    change (rep3 k us).prev = 3 ∧ (rep3 k us).adj2 = 36*(k : Int)+36 at ih
    rcases ih with ⟨hp, ha⟩
    simp [rep3, step, hp, ha, Int.natCast_succ]
    omega

theorem H_scan (k : Nat) : scan (H k) = step (step (rep3 k hs) 2) 1 := by
  simp [H, scan, List.foldl_append, fold_rep3, ← hs_eq]

theorem U_scan (k : Nat) : scan (U k) = rep3 k us := by
  rw [U, show k+2 = 2+k by omega, ← List.replicate_append_replicate]
  simp [scan, fold_rep3, ← us_eq]

theorem count4_H (k : Nat) :
    count4 (H (k+1)) + 9 = 121 * (3 : Int)^(k+1) + 66*((k+1 : Nat) : Int) := by
  have h := coreH (k+1)
  change 2*(rep3 (k+1) hs).last+3 = 11*(3:Int)^(k+1) ∧
    4*(rep3 (k+1) hs).total+6*((k+1 : Nat):Int)+13 = 33*(3:Int)^(k+1) at h
  have a := coreH_adj k
  change (rep3 (k+1) hs).prev = 3 ∧ (rep3 (k+1) hs).adj2 = 36*(k:Int)+20 at a
  rcases h with ⟨hl, ht⟩
  rcases a with ⟨hp, ha⟩
  unfold count4
  rw [H_scan]
  simp [step, hp, ha, Int.natCast_succ]
  omega

theorem count4_U (k : Nat) :
    count4 (U k) = 81*(3:Int)^k + 66*(k:Int)+51 := by
  have h := coreU k
  change 2*(rep3 k us).last + 3 = 27*(3:Int)^k ∧
    4*(rep3 k us).total+6*(k:Int)+21 = 81*(3:Int)^k at h
  have a := coreU_adj k
  change (rep3 k us).prev = 3 ∧ (rep3 k us).adj2 = 36*(k:Int)+36 at a
  rcases h with ⟨hl, ht⟩
  rcases a with ⟨hp, ha⟩
  unfold count4
  rw [U_scan]
  simp [ha]
  omega

theorem exact_improvement (k : Nat) :
    count4 (H (k+1)) = count4 (U (k+1)) + 40*(3:Int)^(k+1)-60 := by
  have h := count4_H k
  have u := count4_U (k+1)
  omega

theorem strict_improvement (k : Nat) : count4 (U (k+1)) < count4 (H (k+1)) := by
  have e := exact_improvement k
  have pos : (0:Int) < 3^k := Int.pow_pos (by decide)
  rw [Int.pow_succ] at e
  omega

#print axioms count4_H
#print axioms count4_U
#print axioms exact_improvement
#print axioms strict_improvement
end LayeredGeodesic9
