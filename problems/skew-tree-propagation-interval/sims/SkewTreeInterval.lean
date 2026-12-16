import Std

/-! A kernel-checked certificate for the 11-vertex spider in the skew
propagation-time interval counterexample. Rows list open neighborhoods.
The definition colors every legal unique-white-neighbor target simultaneously,
regardless of the current color of its forcer. -/

def skewTargets (adj : List (List Nat)) (white : List Nat) : List Nat :=
  adj.filterMap fun row =>
    match row.filter (fun v => white.contains v) with
    | [v] => some v
    | _ => none

def skewStep (adj : List (List Nat)) (white : List Nat) : List Nat :=
  let targets := skewTargets adj white
  white.filter fun v => !(targets.contains v)

def skewTime (adj : List (List Nat)) : Nat → List Nat → Option Nat
  | 0, white => if white.isEmpty then some 0 else none
  | fuel+1, white =>
    if white.isEmpty then some 0 else
      let next := skewStep adj white
      if next == white then none else
        (skewTime adj fuel next).map Nat.succ

def propagationTime (adj : List (List Nat)) (seeds : List Nat) : Option Nat :=
  skewTime adj adj.length ((List.range adj.length).filter fun v => !(seeds.contains v))

-- Center 0, arms 0-1-2-3-4-5, 0-6-7-8-9, 0-10.
def spider11 : List (List Nat) :=
  [[1,6,10], [0,2], [1,3], [2,4], [3,5], [4],
   [0,7], [6,8], [7,9], [8], [0]]

theorem empty_fails : propagationTime spider11 [] = none := by decide

theorem fast_singleton : propagationTime spider11 [1] = some 3 := by decide

theorem slow_singleton : propagationTime spider11 [10] = some 5 := by decide

theorem all_singleton_times :
  (List.range 11).map (fun v => propagationTime spider11 [v]) =
  [none, some 3, none, some 3, none, some 3,
   none, none, none, none, some 5] := by decide

theorem no_singleton_time_four :
    ((List.range 11).map (fun v => propagationTime spider11 [v])).contains (some 4) = false := by decide

-- The absence of 4 is over all valid singleton seeds, not a sampled list.
theorem no_valid_singleton_time_four (v : Nat) (hv : v < 11) :
    propagationTime spider11 [v] ≠ some 4 := by
  have h : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 ∨ v=8 ∨ v=9 ∨ v=10 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h <;> subst v <;> decide

-- A size-zero seed set is impossible and a size-one set succeeds.
-- Thus no smaller seed cardinality can realize the minimum.
theorem no_smaller_seed_set (B : List Nat) (h : B.length < 1) :
    propagationTime spider11 B = none := by
  cases B with
  | nil => exact empty_fails
  | cons v rest => simp at h

theorem no_minimum_size_time_four (B : List Nat) (h : B.length = 1)
    (valid : ∀ v ∈ B, v < 11) : propagationTime spider11 B ≠ some 4 := by
  cases B with
  | nil => simp at h
  | cons v rest =>
    have hr : rest = [] := by simpa using h
    subst rest
    exact no_valid_singleton_time_four v (valid v (by simp))

#print axioms empty_fails
#print axioms fast_singleton
#print axioms slow_singleton
#print axioms all_singleton_times
#print axioms no_minimum_size_time_four
