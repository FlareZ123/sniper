import Std

namespace StrictCornerSix1

set_option maxHeartbeats 0
set_option maxRecDepth 8192

def labels (p : List Nat) := List.range p.length

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | x :: xs, k+1 => (choose xs k).map (fun c => x :: c) ++ choose xs (k+1)

def subtractUsage (p used : List Nat) : Option (List Nat) :=
  if (labels p).all (fun i => used.count i ≤ p.getD i 0) then
    some ((labels p).map (fun i => p.getD i 0 - used.count i))
  else none

def strictAssignments (p : List Nat) : List (List Nat × List Nat × Nat) :=
  (choose (labels p) 6).flatMap fun a =>
    (labels p).filterMap fun c =>
      match subtractUsage p (c :: a) with
      | none => none
      | some left =>
        let b := (labels p).filter (fun i => left.getD i 0 == 1)
        if left.all (fun d => d ≤ 1) && b.length == 2 then some (a,b,c) else none

def word (z : List Nat × List Nat × Nat) : List Nat :=
  let (a,b,c) := z
  [a.getD 2 0, a.getD 0 0, b.getD 1 0, a.getD 5 0,
   a.getD 3 0, a.getD 1 0, c, b.getD 0 0, a.getD 4 0]

def ascents (w : List Nat) : Nat :=
  ((List.range 9).flatMap fun i =>
    [1,2,3].map fun d => decide (w.getD i 0 < w.getD ((i+d)%9) 0)).count true

def ascentList (p : List Nat) := (strictAssignments p).map (fun z => ascents (word z))

def histogram (p : List Nat) : List Nat :=
  (List.range 5).map (fun d => (ascentList p).count (11+d))

def ps : List (List Nat) :=
  [[3,2,1,1,1,1],[3,1,1,1,1,1,1],[2,2,2,1,1,1],
   [2,2,1,1,1,1,1],[2,1,1,1,1,1,1,1],[1,1,1,1,1,1,1,1,1]]

def ls : List (List Nat) :=
  [[6,2,1],[7,1,1],[6,3],[7,2],[8,1],[9]]

def targetHist : List (List Nat) :=
  [[1,0,0,0,0],[3,3,0,0,0],[2,1,0,0,0],
   [5,10,2,0,0],[9,35,23,3,0],[14,87,109,38,4]]

theorem exact_marked_histograms : ps.map histogram = targetHist := by decide

theorem no_unrecorded_ascents : ps.all
    (fun p => (ascentList p).all (fun d => 11 ≤ d && d ≤ 15)) = true := by decide

-- Coefficient of the fixed monomial p in e_l.  Each e factor chooses a
-- distinct-color subset; recursion removes exactly those usages.
def eCount (p : List Nat) : List Nat → Nat
  | [] => if p.all (fun x => x == 0) then 1 else 0
  | d :: ds =>
    let good := (labels p).filter (fun i => p.getD i 0 > 0)
    ((choose good d).map (fun c =>
      eCount ((labels p).map (fun i => p.getD i 0 - c.count i)) ds)).sum

def matrix : List (List Nat) := ps.map (fun p => ls.map (eCount p))

def targetMatrix : List (List Nat) :=
  [[1,0,0,0,0,0],[6,1,0,0,0,0],[3,0,1,0,0,0],
   [17,2,5,1,0,0],[70,15,21,7,1,0],[252,72,84,36,9,1]]

theorem exact_elementary_monomial_matrix : matrix = targetMatrix := by decide

-- Normalized elementary coefficients in t, with q=t-1.
def elementaryT : List (List Int) :=
  [[1,0,0,0,0],[-3,3,0,0,0],[-1,1,0,0,0],
   [-1,-1,2,0,0],[12,-24,9,3,0],[-10,39,-44,11,4]]

def reconstruct (row : List Nat) : List Int :=
  (List.range 5).map (fun d => ((List.range 6).map (fun j =>
    (row.getD j 0 : Int) * (elementaryT.getD j []).getD d 0)).sum)

theorem normalized_coefficients_check : targetMatrix.map reconstruct =
    targetHist.map (fun p => p.map Int.ofNat) := by decide

-- Upper rows are the marked coefficients after removing q^(number of
-- nonsinks) and t^11, except row 2 which uses q^6 and hence has factor q.
-- Lower rows are from one cyclic fiber word and nine rotations.
def markedRemainders : List (List Nat) :=
  [[1,0,0],[0,3,0],[1,0,0],[3,2,0],[3,18,3],[13,27,4]]
def ordinaryRemainders : List (List Nat) :=
  [[9,0,0],[9,9,0],[9,0,0],[9,9,0],[9,18,9],[72,81,9]]

theorem six_positive_comparisons : (ordinaryRemainders.zip markedRemainders).all
    (fun (u,v) => (u.zip v).all (fun (a,b) => b ≤ a)) = true := by decide

#print axioms exact_marked_histograms
#print axioms no_unrecorded_ascents
#print axioms exact_elementary_monomial_matrix
#print axioms normalized_coefficients_check
#print axioms six_positive_comparisons

end StrictCornerSix1
