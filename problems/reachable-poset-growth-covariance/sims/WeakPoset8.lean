import Std

/-! Exact finite checks for singleton-start weak Markov compatibility.
    A naturally labelled poset is its list of strict-past bit masks.
    An extension chooses an actual down-set; the new vertex is maximal. -/
namespace WeakPoset8
abbrev Poset := List Nat
abbrev Hist := List Nat

def vertices (C : Poset) : List Nat := List.range C.length
def full (C : Poset) : Nat := 2^C.length - 1
def ideal (C : Poset) (I : Nat) : Bool :=
  (vertices C).all fun j => !I.testBit j || ((C[j]! &&& I) == C[j]!)
def ideals (C : Poset) : List Nat := (List.range (2^C.length)).filter (ideal C)
def maximalIn (C : Poset) (I j : Nat) : Bool :=
  I.testBit j && !(vertices C).any (fun k => I.testBit k && (C[k]!).testBit j)
def maxsIn (C : Poset) (I : Nat) : List Nat :=
  (vertices C).filter (maximalIn C I)
def m (C : Poset) : Nat := (maxsIn C (full C)).length
def base (C : Poset) (I : Nat) : Nat :=
  2^((vertices C).countP (I.testBit) - (maxsIn C I).length)

def insertEvery (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: ((insertEvery x ys).map (fun q => y :: q))
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (perms xs).flatMap (insertEvery x)

def code (C : Poset) (p : List Nat) : Nat :=
  ((vertices C).flatMap fun j => (vertices C).filterMap fun i =>
    if (C[j]!).testBit i then some (2^(p[i]! * C.length + p[j]!)) else none).sum
def canon (C : Poset) : Nat :=
  ((perms (vertices C)).map (code C)).foldl min (2^(C.length*C.length))

-- The three perturbed four-point isotypes: two disjoint edges, N, K_{2,2}.
-- q(C) = 256/Z(C).  The integer 16 corresponds to the canonical law.
def qCanon (C : Poset) : Nat :=
  if C.length != 4 then 16 else
  match canon C with
  | 72 => 17
  | 76 => 15
  | 204 => 18
  | _ => 16

-- Fast exact lookup of the natural labellings, verified below against qCanon.
def q (C : Poset) : Nat :=
  if [[0,0,1,2],[0,0,2,1],[0,1,0,4]].contains C then 17
  else if [[0,0,1,3],[0,0,2,3],[0,0,3,1],[0,0,3,2],[0,1,0,5]].contains C then 15
  else if C == [0,0,3,3] then 18 else 16

def induced (C : Poset) (I : Nat) : Poset :=
  let vs := (vertices C).filter (I.testBit)
  vs.map fun j => ((List.range vs.length).map fun i =>
    if (C[j]!).testBit vs[i]! then 2^i else 0).sum

def delete (C : Poset) (j : Nat) : Poset := induced C (full C - 2^j)

structure Path where
  C : Poset
  h : Hist
  mass : Nat
  deriving DecidableEq, Repr

def advanceBase (p : Path) : List Path :=
  (ideals p.C).map fun I =>
    let D := p.C ++ [I]
    ⟨D, p.h ++ [m D], p.mass * base p.C I⟩
def paths : Nat → List Path
  | 0 => [⟨[], [], 1⟩]
  | n+1 => (paths n).flatMap advanceBase

-- At rank four the path probability is N/64. At rank five multiply
-- actual probabilities by 16384 = 64*256. For the full-ideal transition,
-- a(C)/Z(C) = 1 - (16-base(C))*q(C)/256.
def advance5 (perturb : Bool) (p : Path) : List Path :=
  let v := if perturb then q p.C else 16
  (ideals p.C).map fun I =>
    let D := p.C ++ [I]
    let w := if I == full p.C then 256 - (16 - base p.C I) * v else base p.C I * v
    ⟨D, p.h ++ [m D], p.mass * w⟩
def layer5 (perturb : Bool) : List Path := (paths 4).flatMap (advance5 perturb)
def histories (ps : List Path) : List Hist := (ps.map Path.h).eraseDups
def observedMass (ps : List Path) (h : Hist) : Nat :=
  ((ps.filter fun p => p.h == h).map Path.mass).sum

def rank4Types : List Nat := [68,70,72,76,78,204,206]
def rank4Hist : List Hist := [[1,2,3,2],[1,2,2,2],[1,2,1,2],[1,1,2,2],[1,1,1,2]]
def massTable (ps : List Path) (hs : List Hist) (ks : List Nat) : List (List Nat) :=
  hs.map fun h => ks.map fun k =>
    ((ps.filter fun p => p.h == h && canon p.C == k).map Path.mass).sum

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pathCounts : (List.range 6).map (fun n => (paths n).length) = [1,1,2,7,40,357] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank4Table : massTable (paths 4) rank4Hist rank4Types =
  [[3,0,0,0,0,0,0],[0,4,2,2,0,0,0],[1,0,0,2,0,1,0],
   [0,2,1,1,4,0,0],[0,2,0,0,2,0,4]] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem qLookupCorrect : (paths 4).all (fun p => q p.C == qCanon p.C) = true := by decide

-- Aggregate observed masses in a single pass, avoiding repeated path generation.
def addMass (h : Hist) (v : Nat) : List (Hist × Nat) → List (Hist × Nat)
  | [] => [(h,v)]
  | (g,w) :: xs => if h == g then (g,w+v)::xs else (g,w)::addMass h v xs
def obsHistogram (ps : List Path) : List (Hist × Nat) :=
  ps.foldl (fun acc p => addMass p.h p.mass acc) []
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exactObservationLaw : obsHistogram (layer5 true) = obsHistogram (layer5 false) := by decide

-- A direct certificate of a changed all-survivor probability at rank 4.
-- For the two states the core has two vertices; its canonical normalizer is 4.
theorem distinctConditionalLaws :
    m [0,1,0,4] = 2 ∧ m [0,1,0,5] = 2 ∧
    q [0,1,0,4] = 17 ∧ q [0,1,0,5] = 15 ∧
    (4 * 17 : Nat) ≠ 4 * 15 := by decide

-- Scale Z(C)-16 by 765 (lcm of the nontrivial denominators).
def delta (C : Poset) : Int :=
  match q C with
  | 17 => -720
  | 15 => 816
  | 18 => -1360
  | _ => 0

def deletionDelta (C : Poset) : Int :=
  ((maxsIn C (full C)).map (fun j => delta (delete C j))).sum

def special5 : List Path := (layer5 true).filter (fun p => m p.C == 2 && deletionDelta p.C != 0)
def rank5Types : List Nat := [8592,8600,8604,8730,8988,9116]
def rank5Hist : List Hist := [[1,1,1,2,2],[1,1,2,1,2],[1,1,2,2,2],[1,2,1,1,2],[1,2,1,2,2]]

def witnesses8592 : List (Poset × List Nat) := [([0, 0, 1, 2, 5], [1, 0, 2, 4, 3]), ([0, 0, 1, 2, 10], [0, 1, 4, 2, 3]), ([0, 0, 1, 5, 2], [1, 0, 2, 3, 4]), ([0, 0, 2, 1, 6], [0, 1, 2, 4, 3]), ([0, 0, 2, 1, 9], [1, 0, 4, 2, 3]), ([0, 0, 2, 6, 1], [0, 1, 2, 3, 4]), ([0, 1, 0, 3, 4], [1, 2, 0, 3, 4]), ([0, 1, 0, 4, 3], [1, 2, 0, 4, 3]), ([0, 1, 0, 4, 12], [0, 4, 1, 2, 3]), ([0, 1, 3, 0, 8], [1, 2, 3, 0, 4])]
def group8592 : List Poset := witnesses8592.map Prod.fst
def witnesses8600 : List (Poset × List Nat) := [([0, 0, 1, 2, 7], [1, 0, 2, 4, 3]), ([0, 0, 1, 2, 11], [0, 1, 4, 2, 3]), ([0, 0, 1, 7, 2], [1, 0, 2, 3, 4]), ([0, 0, 2, 1, 7], [0, 1, 2, 4, 3]), ([0, 0, 2, 1, 11], [1, 0, 4, 2, 3]), ([0, 0, 2, 7, 1], [0, 1, 2, 3, 4]), ([0, 1, 0, 4, 7], [1, 2, 0, 4, 3]), ([0, 1, 0, 4, 13], [0, 4, 1, 2, 3]), ([0, 1, 0, 7, 4], [1, 2, 0, 3, 4])]
def group8600 : List Poset := witnesses8600.map Prod.fst
def witnesses8604 : List (Poset × List Nat) := [([0, 0, 1, 3, 11], [0, 1, 4, 2, 3]), ([0, 0, 2, 3, 11], [1, 0, 4, 2, 3]), ([0, 0, 3, 1, 7], [0, 1, 2, 4, 3]), ([0, 0, 3, 2, 7], [1, 0, 2, 4, 3]), ([0, 0, 3, 7, 1], [0, 1, 2, 3, 4]), ([0, 0, 3, 7, 2], [1, 0, 2, 3, 4]), ([0, 1, 0, 5, 13], [0, 4, 1, 2, 3])]
def group8604 : List Poset := witnesses8604.map Prod.fst
def witnesses8730 : List (Poset × List Nat) := [([0, 0, 1, 3, 5], [0, 2, 1, 3, 4]), ([0, 0, 1, 5, 3], [0, 2, 1, 4, 3]), ([0, 0, 2, 3, 6], [2, 0, 1, 3, 4]), ([0, 0, 2, 6, 3], [2, 0, 1, 4, 3]), ([0, 0, 3, 1, 9], [0, 2, 3, 1, 4]), ([0, 0, 3, 2, 10], [2, 0, 3, 1, 4]), ([0, 1, 0, 3, 5], [0, 1, 2, 4, 3]), ([0, 1, 0, 5, 3], [0, 1, 2, 3, 4]), ([0, 1, 3, 0, 9], [0, 1, 4, 2, 3])]
def group8730 : List Poset := witnesses8730.map Prod.fst
def witnesses8988 : List (Poset × List Nat) := [([0, 0, 1, 3, 7], [0, 1, 2, 4, 3]), ([0, 0, 1, 7, 3], [0, 1, 2, 3, 4]), ([0, 0, 2, 3, 7], [1, 0, 2, 4, 3]), ([0, 0, 2, 7, 3], [1, 0, 2, 3, 4]), ([0, 0, 3, 1, 11], [0, 1, 4, 2, 3]), ([0, 0, 3, 2, 11], [1, 0, 4, 2, 3]), ([0, 1, 0, 5, 7], [0, 2, 1, 4, 3]), ([0, 1, 0, 7, 5], [0, 2, 1, 3, 4])]
def group8988 : List Poset := witnesses8988.map Prod.fst
def witnesses9116 : List (Poset × List Nat) := [([0, 0, 3, 3, 7], [0, 1, 2, 4, 3]), ([0, 0, 3, 3, 11], [0, 1, 4, 2, 3]), ([0, 0, 3, 7, 3], [0, 1, 2, 3, 4])]
def group9116 : List Poset := witnesses9116.map Prod.fst

def kind5 (C : Poset) : Nat :=
  if group8592.contains C then 8592 else
  if group8600.contains C then 8600 else
  if group8604.contains C then 8604 else
  if group8730.contains C then 8730 else
  if group8988.contains C then 8988 else
  if group9116.contains C then 9116 else
  0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group8592Correct : witnesses8592.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 8592) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group8600Correct : witnesses8600.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 8600) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group8604Correct : witnesses8604.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 8604) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group8730Correct : witnesses8730.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 8730) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group8988Correct : witnesses8988.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 8988) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem group9116Correct : witnesses9116.all (fun (C,p) => p.length == 5 && (List.range 5).all p.contains && code C p == 9116) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank5NonzeroTypes : (special5.all (fun p => rank5Types.contains (kind5 p.C)) = true) ∧
    (rank5Types.all (fun k => special5.any (fun p => kind5 p.C == k)) = true) := by decide

def fastMassTable (ps : List Path) (hs : List Hist) (ks : List Nat) : List (List Nat) :=
  hs.map fun h => ks.map fun k =>
    ((ps.filter fun p => p.h == h && kind5 p.C == k).map Path.mass).sum
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank5Table : fastMassTable special5 rank5Hist rank5Types =
    [[32,0,0,32,0,0], [0,32,0,0,32,0], [100,68,60,62,30,0],
     [0,0,128,0,0,64], [0,0,120,60,60,144]] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank5Deltas : rank5Types.map (fun k =>
    (special5.filter (fun p => kind5 p.C == k)).map (fun p => deletionDelta p.C) |>.eraseDups) =
    [[-720],[-720],[816],[816],[816],[-1360]] := by decide

-- Reference history has no nonzero deletion defect, so weak Markov
-- forces the signed-deletion equations on all five listed histories.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem referenceDefectZero : ((layer5 true).filter (fun p => p.h == [1,2,3,4,2])).all
    (fun p => deletionDelta p.C == 0) = true := by decide

-- Exact integer Farkas combination of the five rows of the defect system.
def certRows : List (List Int) := [[32,0,0,32,0,0], [0,32,0,0,32,0], [100,68,60,62,30,0],
     [0,0,128,0,0,64], [0,0,120,60,60,144]]
def certCoeffs : List Int := [146,119,-56,45,-20]
def certDeltas : List Int := [-720,-720,816,816,816,-1360]
def certVector : List Int := (List.range 6).map fun j =>
  (((List.range 5).map fun i => certCoeffs[i]! * certRows[i]![j]!).sum) * certDeltas[j]!
theorem farkasCertificate : certVector = [668160,0,0,0,757248,0] := by decide

-- The positive linear combination cannot vanish on positive inverse normalizers.
theorem positiveContradiction (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    (668160 : Rat) * x + 757248 * y ≠ 0 := by
  have ha := Rat.mul_pos (a := (668160 : Rat)) (b := x) (by decide) hx
  have hb := Rat.mul_pos (a := (757248 : Rat)) (b := y) (by decide) hy
  have hc : (668160 : Rat) * x < 668160 * x + 757248 * y := by
    have h := (Rat.add_lt_add_left (c := (668160 : Rat) * x)).2 hb
    simpa only [Rat.add_zero] using h
  exact Rat.ne_of_gt (by grind)

#print axioms pathCounts
#print axioms rank4Table
#print axioms qLookupCorrect
#print axioms exactObservationLaw
#print axioms distinctConditionalLaws
#print axioms group8592Correct
#print axioms group8600Correct
#print axioms group8604Correct
#print axioms group8730Correct
#print axioms group8988Correct
#print axioms group9116Correct
#print axioms rank5NonzeroTypes
#print axioms rank5Table
#print axioms rank5Deltas
#print axioms referenceDefectZero
#print axioms farkasCertificate
#print axioms positiveContradiction
end WeakPoset8
