import Lean

def pairSame : List Nat := [0, 1, 5, 12, 13, 14]
def pairMixed : List Nat := [2, 3, 4, 6, 7, 8, 9, 10, 11]

def trianglePairs : List (List Nat) := [
  [0, 2, 6], [0, 3, 7], [0, 4, 8],
  [1, 2, 9], [1, 3, 10], [1, 4, 11],
  [2, 3, 12], [2, 4, 13], [3, 4, 14],
  [5, 6, 9], [5, 7, 10], [5, 8, 11],
  [6, 7, 12], [6, 8, 13], [7, 8, 14],
  [9, 10, 12], [9, 11, 13], [10, 11, 14]
]

def tetraPairs : List (List Nat) := [
  [0, 2, 3, 6, 7, 12], [0, 2, 4, 6, 8, 13], [0, 3, 4, 7, 8, 14],
  [1, 2, 3, 9, 10, 12], [1, 2, 4, 9, 11, 13], [1, 3, 4, 10, 11, 14],
  [5, 6, 7, 9, 10, 12], [5, 6, 8, 9, 11, 13], [5, 7, 8, 10, 11, 14]
]

def tetraTriangles : List (List Nat) := [
  [0, 1, 6, 12], [0, 2, 7, 13], [1, 2, 8, 14],
  [3, 4, 6, 15], [3, 5, 7, 16], [4, 5, 8, 17],
  [9, 10, 12, 15], [9, 11, 13, 16], [10, 11, 14, 17]
]

def sumIdx (x is : List Nat) : Nat := is.foldl (fun s i => s + x.getD i 0) 0
def triX (x : List Nat) (t : Nat) : Nat := sumIdx x (trianglePairs.getD t [])
def tetX (x : List Nat) (d : Nat) : Nat := sumIdx x (tetraPairs.getD d [])
def tetB (x : List Nat) (d : Nat) : Nat :=
  ((tetraTriangles.getD d []).filter (fun t => triX x t <= 1)).length
def badCount (x : List Nat) : Nat :=
  ((List.range 18).filter (fun t => triX x t <= 1)).length

/-- Finite lower bound arising from the exposed-face reduction.
This is a finite combinatorial lemma, not by itself the W5 theorem. -/
def excessCost (x : List Nat) : Nat :=
  6 * sumIdx x pairSame +
  7 * sumIdx x pairMixed +
  2 * badCount x +
  ((List.range 9).map (fun d => 7 - 2 * tetX x d - tetB x d)).sum

def compositions : Nat -> Nat -> List (List Nat)
| n, 0 => if n = 0 then [[]] else []
| n, k + 1 =>
  (List.range (n + 1)).flatMap fun a =>
    (compositions (n - a) k).map (fun xs => a :: xs)

def allSmallPairExcesses : List (List Nat) :=
  (List.range 8).flatMap (fun n => compositions n 15)

def allSmallGood : Bool :=
  allSmallPairExcesses.all (fun x => decide (excessCost x >= 60))

example : allSmallPairExcesses.length = 170544 := by native_decide

theorem finite_pair_excess_bound : allSmallGood = true := by native_decide

theorem mem_compositions {n k : Nat} {xs : List Nat}
  (hlen : xs.length = k) (hsum : xs.sum = n) :
  xs ∈ compositions n k := by
  induction k generalizing n xs with
  | zero =>
    cases xs with
    | nil =>
      simp [compositions] at hsum
      simp [compositions, hsum]
    | cons a xs =>
      simp at hlen
  | succ k ih =>
    cases xs with
    | nil =>
      simp at hlen
    | cons a xs =>
      simp only [compositions, List.mem_flatMap, List.mem_range, List.mem_map]
      refine ⟨a, ?_, ?_⟩
      · simp at hsum
        omega
      · refine ⟨xs, ?_, rfl⟩
        apply ih
        · simp at hlen
          omega
        · simp at hsum
          omega

theorem mem_allSmallPairExcesses {xs : List Nat}
  (hlen : xs.length = 15) (hsum : xs.sum <= 7) :
  xs ∈ allSmallPairExcesses := by
  unfold allSmallPairExcesses
  apply List.mem_flatMap.mpr
  refine ⟨xs.sum, ?_, ?_⟩
  · simp
    omega
  · exact mem_compositions hlen rfl

theorem finite_pair_excess_bound_for_all (xs : List Nat)
  (hlen : xs.length = 15) (hsum : xs.sum <= 7) :
  excessCost xs >= 60 := by
  have hx := mem_allSmallPairExcesses hlen hsum
  have hall := (List.all_eq_true.mp finite_pair_excess_bound) xs hx
  exact of_decide_eq_true hall


/-- Local arithmetic step in the reduction from the face inequalities
to the pair-excess-only cost. -/
theorem local_qd_bound (x b q d : Nat)
  (hlocal : x + b + q >= 4)
  (hL : 2 * x + 3 * (b + q) + 4 * (x + d) >= 21) :
  q + d + 2 * x + b >= 7 := by
  omega
