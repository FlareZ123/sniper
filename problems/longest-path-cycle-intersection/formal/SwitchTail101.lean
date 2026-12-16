import Std.Tactic

namespace SwitchTail101

def edgeCode (a b : Nat) : Nat := 10 * min a b + max a b

def common : List Nat := [1,34,67]
def blockA (b : Bool) : List Nat := if b then [2,16,57] else [7,12,56]
def blockB (b : Bool) : List Nat := if b then [24,35] else [23,45]
def tour (a b : Bool) : List Nat :=
  if a then (if b then [0,1,6,7,5,3,4,2] else [0,1,6,7,5,4,3,2])
  else (if b then [0,1,2,4,3,5,6,7] else [0,1,2,3,4,5,6,7])

def edges (xs : List Nat) : List Nat :=
  (xs.zip (xs.drop 1 ++ xs.take 1)).map fun (a,b) => edgeCode a b

def sameSet (xs ys : List Nat) : Bool :=
  xs.all (fun a => ys.contains a) && ys.all (fun a => xs.contains a)

def valid (a b : Bool) : Bool :=
  let t := tour a b
  t.length == 8 && sameSet t (List.range 8) &&
  sameSet (edges t) (common ++ blockA a ++ blockB b)

theorem fourHamiltonTours :
    valid false false = true ∧ valid false true = true ∧
    valid true false = true ∧ valid true true = true := by decide

-- The three doubled groups are individual blocks. The other five groups
-- on the original red tour lie in its two nontrivial switch blocks.
def blockId (e : Nat) : Nat :=
  if e == 1 then 0 else if e == 34 then 1 else if e == 67 then 2
  else if (blockA false).contains e then 3 else 4

def red : List Nat := edges (tour false false)

def adjacentDifferent : Bool :=
  (red.zip (red.drop 1 ++ red.take 1)).all fun (e,f) =>
    blockId e != blockId f

theorem adjacentTracksIndependent : adjacentDifferent = true := by decide

def tours : List (List Nat) :=
  [tour false false, tour false true, tour true false, tour true true]

def allowedSites (a b : Nat) : List Nat :=
  (List.range 8).filter fun v =>
    tours.all fun t =>
      !(edges t).contains (edgeCode a b) || v == a || v == b ||
        (edges t).contains (edgeCode a v)

theorem endpointTable :
    allowedSites 0 1 = [0,1] ∧ allowedSites 1 0 = [0,1] ∧
    allowedSites 1 2 = [0,1,2] ∧ allowedSites 2 1 = [1,2] ∧
    allowedSites 2 3 = [2,3] ∧ allowedSites 3 2 = [2,3,4] ∧
    allowedSites 3 4 = [3,4] ∧ allowedSites 4 3 = [3,4] ∧
    allowedSites 4 5 = [3,4,5] ∧ allowedSites 5 4 = [4,5] ∧
    allowedSites 5 6 = [5,6] ∧ allowedSites 6 5 = [5,6,7] ∧
    allowedSites 6 7 = [6,7] ∧ allowedSites 7 6 = [6,7] ∧
    allowedSites 0 7 = [0,1,7] ∧ allowedSites 7 0 = [0,6,7] := by decide

-- Normalize each complementary blue tour into relative red labels.
def relative (r b : List Nat) : List Nat := b.map fun v => r.idxOf v

def shifted (xs : List Nat) : List Nat :=
  let ys := xs.map fun v => (v+6)%8
  ys.drop 6 ++ ys.take 6

theorem sameResidualOrbit :
    relative (tour false false) (tour true true) = tour true true ∧
    relative (tour false true) (tour true false) = tour true true ∧
    shifted (relative (tour true false) (tour false true)) = tour true true ∧
    shifted (relative (tour true true) (tour false false)) = tour true true := by decide

-- All terms are actual counts; no natural subtraction ambiguity.
theorem tailSeparator (alpha delta k s e : Nat)
    (hdeg : delta + 1 <= e + s) (hcut : k + e <= alpha + s) :
    delta + k + 1 <= alpha + 2*s := by omega

theorem tailsTwoSites (alpha beta delta k : Nat)
    (hd : 9 <= delta) (hk : 9 <= k)
    (ha : delta+k+1 <= alpha+4) (hb : delta+k+1 <= beta+4) :
    15 <= alpha ∧ 15 <= beta ∧ 30 <= alpha+beta := by omega

theorem tailsMixedSites (alpha beta delta k : Nat)
    (hd : 9 <= delta) (hk : 9 <= k)
    (ha : delta+k+1 <= alpha+4) (hb : delta+k+1 <= beta+6) :
    15 <= alpha ∧ 13 <= beta ∧ 28 <= alpha+beta := by omega

theorem tailsThreeSites (alpha beta delta k : Nat)
    (hd : 9 <= delta) (hk : 9 <= k)
    (ha : delta+k+1 <= alpha+6) (hb : delta+k+1 <= beta+6) :
    13 <= alpha ∧ 13 <= beta ∧ 26 <= alpha+beta := by omega

theorem openedCycleGap (alpha c p gap : Nat)
    (hp : p = c+gap) (hc : c+alpha <= p+1) :
    alpha <= gap+1 := by omega

theorem fourteenGap (alpha gap : Nat)
    (ha : 15 <= alpha) (hg : alpha <= gap+1) : 14 <= gap := by omega

theorem twelveGap (alpha gap : Nat)
    (ha : 13 <= alpha) (hg : alpha <= gap+1) : 12 <= gap := by omega

theorem signedWeightBound (alpha beta gap w : Int)
    (ha : alpha <= gap+1) (hb : beta <= gap+1)
    (hgap : alpha+beta = w+gap) :
    w <= alpha+1 ∧ w <= beta+1 ∧ w <= gap+2 := by omega

#print axioms fourHamiltonTours
#print axioms adjacentTracksIndependent
#print axioms endpointTable
#print axioms sameResidualOrbit
#print axioms tailSeparator
#print axioms tailsTwoSites
#print axioms tailsMixedSites
#print axioms tailsThreeSites
#print axioms openedCycleGap
#print axioms fourteenGap
#print axioms twelveGap
#print axioms signedWeightBound

end SwitchTail101
