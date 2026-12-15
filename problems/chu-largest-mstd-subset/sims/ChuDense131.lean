import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fringe (m : Nat) : List Nat := 0 :: ((List.range 5).filter fun i => m.testBit i).map (·+1)
def truncSum (l r : List Nat) : Nat := ((l.flatMap fun i => r.map (i+·)).filter (· ≤ 5)).eraseDups.length
def goodFringe (l r : Nat) : Bool :=
  decide (truncSum (fringe l) (fringe l) + truncSum (fringe r) (fringe r) ≤ 2 * truncSum (fringe l) (fringe r))
theorem fringe1024 : ((List.range 32).all fun l => (List.range 32).all fun r => goodFringe l r) = true := by decide
#print axioms fringe1024

def delete (n : Nat) (holes : List Nat) : List Int :=
  ((List.range n).filter fun i => !holes.contains i).map Int.ofNat
def countS (a : List Int) : Nat := (a.flatMap fun i => a.map (i+·)).eraseDups.length
def countD (a : List Int) : Nat := (a.flatMap fun i => a.map (i-·)).eraseDups.length
def cover (n d : Nat) : Nat :=
  let q := n/d; let r := n%d
  (d-r)*(q/2)+r*((q+1)/2)
def specialPairs : List (Nat × Nat) := [(15,5),(15,6),(16,6),(17,6)]
theorem shortCover : ((List.range 3).all fun i => (List.range 6).all fun j =>
  decide (cover (i+16) (j+1) > 6) || specialPairs.contains (i+15,j+1)) = true := by decide

def specialHoles : List (Nat × List Nat) := [
 (16,[5,6,7,8,9,10]), (16,[4,5,6,7,8,9]), (16,[4,6,7,8,9,11]),
 (16,[5,6,7,8,9,10]), (16,[6,7,8,9,10,11]),
 (17,[5,6,7,8,9,10]), (17,[6,7,8,9,10,11]), (18,[6,7,8,9,10,11])]
theorem specialCases : specialHoles.all (fun (n,h) => decide (countS (delete n h) ≤ countD (delete n h))) = true := by decide

def witness16 : List Int := [0,1,2,4,7,8,12,14,15]
theorem witness16S : countS witness16 = 30 := by decide
theorem witness16D : countD witness16 = 29 := by decide
#print axioms shortCover
#print axioms specialCases
#print axioms witness16S
#print axioms witness16D
