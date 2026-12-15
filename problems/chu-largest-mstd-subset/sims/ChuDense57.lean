import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ChuDense57

def fringe (k mask : Nat) : List Nat :=
  0 :: ((List.range k).filter (fun i => mask.testBit i)).map (·+1)
def truncSum (k : Nat) (l r : List Nat) : Nat :=
  ((l.flatMap fun i => r.map (i+·)).filter (· ≤ k)).eraseDups.length

def favor (k h l r : Nat) : Bool :=
  let L := fringe k l
  let R := fringe k r
  decide (2*(k+1) ≤ L.length+R.length+h) &&
    decide (2*truncSum k L R < truncSum k L L + truncSum k R R)

def favorablePairs (k h : Nat) : List (Nat × Nat) :=
  (List.range (2^k)).flatMap fun l => ((List.range (2^k)).filter (favor k h l)).map (l, ·)

theorem no_six_holes : favorablePairs 5 6 = [] := by decide

theorem all_seven_prefixes : favorablePairs 6 7 = [(5,11),(6,19),(11,5),(19,6)] := by
  decide

end ChuDense57

namespace ChuDense57

def delete (n : Nat) (holes : List Nat) : List Int :=
  ((List.range n).filter fun i => !holes.contains i).map Int.ofNat
def countS (a : List Int) : Nat := (a.flatMap fun i => a.map (i+·)).eraseDups.length
def countD (a : List Int) : Nat := (a.flatMap fun i => a.map (i-·)).eraseDups.length

def cover (n d : Nat) : Nat :=
  let q := n/d; let r := n%d
  (d-r)*(q/2)+r*((q+1)/2)
def specialPairs : List (Nat × Nat) := [(19,6),(19,7),(20,7),(21,7)]
theorem seven_short_cover : ((List.range 3).all fun i => (List.range 7).all fun j =>
  decide (cover (i+19) (j+1) > 7) || specialPairs.contains (i+19,j+1)) = true := by decide

def exceptional7 : List (Nat × List Nat) := [
 (19,[6,7,8,9,10,11,12]),
 (19,[5,6,7,8,9,10,11]), (19,[5,7,8,9,10,11,13]),
 (19,[6,7,8,9,10,11,12]), (19,[7,8,9,10,11,12,13]),
 (20,[6,7,8,9,10,11,12]), (20,[7,8,9,10,11,12,13]),
 (21,[7,8,9,10,11,12,13])]
theorem seven_special_cases : exceptional7.all (fun (n,h) => decide (countS (delete n h) ≤ countD (delete n h))) = true := by decide

def pairHoles : List (List Nat × List Nat) := [([1,4,5,6],[3,4,6]),([2,4,5,6],[3,5,6]),([3,4,6],[1,4,5,6]),([3,5,6],[2,4,5,6])]
def patternSet (n : Nat) (p : List Nat × List Nat) : List Int :=
  delete n (p.1 ++ p.2.map (fun b => n-1-b))

theorem short_patterns : ([19,20,21] : List Nat).all (fun n => pairHoles.all (fun p =>
  countS (patternSet n p) == countD (patternSet n p)+1)) = true := by decide

theorem prefix_excess : ([(5,11),(6,19),(11,5),(19,6)] : List (Nat × Nat)).all (fun (l,r) =>
  truncSum 6 (fringe 6 l) (fringe 6 l) + truncSum 6 (fringe 6 r) (fringe 6 r) ==
    2*truncSum 6 (fringe 6 l) (fringe 6 r) + 1) = true := by decide

#print axioms no_six_holes
#print axioms all_seven_prefixes
#print axioms seven_short_cover
#print axioms seven_special_cases
#print axioms short_patterns
#print axioms prefix_excess

end ChuDense57
