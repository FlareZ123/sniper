import Std
namespace PrefixHistogramDP31

/-
A finite, kernel-checked histogram-state replay of the profile (0,0,4,16).
A rank-r free node has one child of rank r and one of rank r+1, so expansion
has e_r = f_r + f_(r-1). A deletion is represented exactly by the number
chosen from each rank class; choicesAux enumerates every bounded count vector
with the prescribed dyadic mass. Labels are immaterial to future ranks.
-/

def trim (xs : List Nat) : List Nat := xs.reverse.dropWhile (· == 0) |>.reverse

def expandHist (f : List Nat) : List Nat :=
  (List.range (f.length + 1)).map (fun r =>
    f.getD r 0 + if r = 0 then 0 else f.getD (r-1) 0)

def choicesAux : Nat → List Nat → Nat → List (List Nat)
  | _, [], rem => if rem = 0 then [[]] else []
  | r, e :: es, rem =>
      (List.range (min e (rem / 2^r) + 1)).flatMap (fun x =>
        (choicesAux (r+1) es (rem - 2^r*x)).map (fun xs => x :: xs))

def nextStates (states : List (List Nat)) (w : Nat) : List (List Nat) :=
  (states.flatMap (fun f =>
    let e := expandHist f
    (choicesAux 0 e w).map (fun x => trim (List.zipWith Nat.sub e x)))).eraseDups

def runProfile : List (List Nat) :=
  let s0 := [[1]]
  let s1 := nextStates s0 0
  let s2 := nextStates s1 0
  let s3 := nextStates s2 4
  nextStates s3 16

def highCount (h : List Nat) (a : Nat) : Nat :=
  ((List.range h.length).map (fun r => if a ≤ r then h.getD r 0 else 0)).sum

def quotaFeasible : List (List Nat) :=
  runProfile.filter (fun h => decide (highCount h 3 ≥ 4))

def expectedQuota : List (List Nat) :=
  [[1,4,1,3,1], [1,2,2,3,1], [1,0,3,3,1],
   [1,2,4,4], [1,2,0,4,1], [1,0,1,4,1]]

def lowMass (h : List Nat) (s : Nat) : Nat :=
  ((List.range (s+1)).map (fun r => 2^r * h.getD r 0)).sum

def refines (x y : List Nat) : Bool :=
  (List.range (max x.length y.length)).all (fun s => decide (lowMass x s ≥ lowMass y s))

def frontier (xs : List (List Nat)) : List (List Nat) :=
  xs.filter (fun x => !(xs.any (fun y => y != x && refines y x)))

def expected : List (List Nat) :=
  [[1,4,5,3], [1,4,5,1,1], [1,4,3,2,1], [1,4,1,3,1],
   [1,2,4,2,1], [1,2,2,3,1], [1,0,5,2,1], [1,0,3,3,1],
   [1,2,4,4], [1,2,0,4,1], [1,0,1,4,1]]

theorem exact_final_histogram_frontier : runProfile = expected := by decide

theorem exact_final_histogram_count : runProfile.length = 11 := by decide

theorem exact_quota_feasible_histograms : quotaFeasible = expectedQuota := by decide

theorem exact_quota_frontier : frontier quotaFeasible = [[1,4,1,3,1], [1,2,4,4]] := by decide

theorem no_common_dominator :
    ¬ ∃ x ∈ quotaFeasible, refines x [1,2,4,4] = true ∧ refines x [1,4,1,3,1] = true := by decide

#print axioms exact_final_histogram_frontier
#print axioms exact_final_histogram_count
#print axioms exact_quota_feasible_histograms
#print axioms exact_quota_frontier
#print axioms no_common_dominator

end PrefixHistogramDP31
