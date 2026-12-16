import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace IntervalBoundary8

abbrev P := List Nat
def img (p : P) (i : Nat) : Nat := p[i]?.getD i
def cycle (n lo hi : Nat) : P :=
  (List.range n).map fun i => if lo ≤ i ∧ i < hi then i+1 else if i = hi then lo else i
def mul (p q : P) : P := q.map (img p)
def inv (p : P) : P :=
  (List.range p.length).map fun i => p.idxOf i
def conj (g p : P) : P := mul (mul g p) (inv g)
def comm (p q : P) : P := mul (mul (mul p q) (inv p)) (inv q)
def supp (p : P) : List Nat := (List.range p.length).filter fun i => img p i != i
def goodWith (p g : P) : Bool :=
  let T := supp p
  let V := supp g
  let meet := T.any (fun x => V.contains x)
  let outside := T.any (fun x => !(V.contains x))
  let adjacent := T.any (fun x => T.contains (img g x))
  meet && (outside || adjacent)
def seedOK (p : P) (gs : List P) : Bool :=
  (supp p).length == 3 && gs.any (goodWith p)

structure Crossing where
  a : Nat
  b : Nat
  t : Nat
  deriving DecidableEq, Repr

def allCrossings : List Crossing :=
  (List.range 6).flatMap fun i =>
    (List.range 6).flatMap fun j =>
      (List.range (min (i+2) (j+2)-1)).map fun k => ⟨i+2,j+2,k+1⟩
def exceptional : List Crossing := [⟨4,4,2⟩,⟨4,5,3⟩,⟨5,4,3⟩]
def difficult (c : Crossing) : Bool := c.a ≥ 4 && c.b ≥ 4 && c.t ≥ 2

def generators (c : Crossing) : List P :=
  let n := c.a+c.b-c.t
  [cycle n 0 (c.a-1), cycle n (c.a-c.t) (n-1)]
def wordConj (gs : List P) (w : List Nat) (p : P) : P :=
  w.foldl (fun v i => conj (gs[i]?.getD []) v) p
def directCheck (c : Crossing) : Bool :=
  let gs := generators c
  let a := gs[0]?.getD []
  let b := gs[1]?.getD []
  [a,b,comm a b].any fun p => seedOK p gs
def doubleCheck (c : Crossing) (w : List Nat) : Bool :=
  let gs := generators c
  let a := gs[0]?.getD []
  let b := gs[1]?.getD []
  let d := comm a b
  seedOK (comm d (wordConj gs w d)) gs

def witnesses : List (Crossing × List Nat) := [
  (⟨4,4,3⟩, [0,1]),
  (⟨4,5,2⟩, [0,1,1]),
  (⟨4,6,2⟩, [0,1,1]),
  (⟨4,6,3⟩, [0,1,1]),
  (⟨4,7,2⟩, [0,1,1]),
  (⟨4,7,3⟩, [0,1,1]),
  (⟨5,4,2⟩, [0,0,1]),
  (⟨5,5,2⟩, [0,0,1]),
  (⟨5,5,3⟩, [0,1]),
  (⟨5,5,4⟩, [0,0,0,1]),
  (⟨5,6,2⟩, [0,0,1]),
  (⟨5,6,3⟩, [0,1]),
  (⟨5,6,4⟩, [0,1]),
  (⟨5,7,2⟩, [0,0,1]),
  (⟨5,7,3⟩, [0,1]),
  (⟨5,7,4⟩, [0,1]),
  (⟨6,4,2⟩, [0,0,0]),
  (⟨6,4,3⟩, [0,0,1]),
  (⟨6,5,2⟩, [0,0,0]),
  (⟨6,5,3⟩, [0,1]),
  (⟨6,5,4⟩, [0,1]),
  (⟨6,6,2⟩, [0,0,0]),
  (⟨6,6,3⟩, [0,1]),
  (⟨6,6,4⟩, [0,0,0,0,1]),
  (⟨6,6,5⟩, [0,0,0]),
  (⟨6,7,2⟩, [0,0,0]),
  (⟨6,7,3⟩, [0,1]),
  (⟨6,7,4⟩, [1,1]),
  (⟨6,7,5⟩, [0,1]),
  (⟨7,4,2⟩, [0,0,0]),
  (⟨7,4,3⟩, [0,0,1]),
  (⟨7,5,2⟩, [0,0,0]),
  (⟨7,5,3⟩, [0,1]),
  (⟨7,5,4⟩, [0,0]),
  (⟨7,6,2⟩, [0,0,0]),
  (⟨7,6,3⟩, [0,1]),
  (⟨7,6,4⟩, [0,0]),
  (⟨7,6,5⟩, [0,1]),
  (⟨7,7,2⟩, [0,0,0]),
  (⟨7,7,3⟩, [0,1]),
  (⟨7,7,4⟩, [0,0]),
  (⟨7,7,5⟩, [0,0,1]),
  (⟨7,7,6⟩, [0,0,0])
]

theorem crossing_count : allCrossings.length = 91 := by decide
theorem difficult_witness_count : witnesses.length = 43 := by decide
theorem difficult_coverage :
    (allCrossings.filter fun c => difficult c && !exceptional.contains c) =
      witnesses.map Prod.fst := by decide
theorem easy_seeds :
    (allCrossings.filter fun c => !difficult c).all directCheck = true := by decide
theorem hard_seeds :
    witnesses.all (fun r => doubleCheck r.1 r.2) = true := by decide

def tripleGenerators : List P := [cycle 8 0 3,cycle 8 2 5,cycle 8 4 7]
def tripleSeed : P :=
  let a := tripleGenerators[0]?.getD []
  let b := tripleGenerators[1]?.getD []
  let c := tripleGenerators[2]?.getD []
  let d := comm a b
  comm d (conj c d)
theorem triple_seed : seedOK tripleSeed tripleGenerators = true := by decide

-- Explicit projective actions on {0,1,2,3,4,5=infinity}.
def inv5 (x : Nat) : Nat := if x % 5 == 1 then 1 else if x % 5 == 2 then 3
  else if x % 5 == 3 then 2 else if x % 5 == 4 then 4 else 0
def mob (a b c d x : Nat) : Nat :=
  if x = 5 then
    if c % 5 = 0 then 5 else (a*inv5 c)%5
  else
    let den := (c*x+d)%5
    if den = 0 then 5 else ((a*x+b)*inv5 den)%5
def mobp (a b c d : Nat) : P := (List.range 6).map (mob a b c d)
def detNonzero (a b c d : Nat) : Bool := (a*d)%5 != (b*c)%5
def exCheck (c : Crossing) (f : P) (p q : P) : Bool :=
  let gs := generators c
  conj f (gs[0]?.getD []) == p && conj f (gs[1]?.getD []) == q
theorem ex442 : exCheck ⟨4,4,2⟩ [0,1,2,5,4,3] (mobp 0 1 2 1) (mobp 1 0 4 2) = true := by decide
theorem ex453 : exCheck ⟨4,5,3⟩ [0,1,2,5,3,4] (mobp 0 1 2 1) (mobp 1 0 2 1) = true := by decide
theorem ex543 : exCheck ⟨5,4,3⟩ [0,1,2,3,4,5] (mobp 1 1 0 1) (mobp 1 0 3 3) = true := by decide
theorem ex_determinants :
    [detNonzero 0 1 2 1,detNonzero 1 0 4 2,detNonzero 1 0 2 1,
      detNonzero 1 1 0 1,detNonzero 1 0 3 3].all id = true := by decide
-- A B^{-1} in the 4/4 exception is an actual 5-cycle, as shown by its orbit.
def exFive : P := mul (cycle 6 0 3) (inv (cycle 6 2 5))
def orbitSteps (p : P) (x : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => x :: orbitSteps p (img p x) k
theorem ex442_five_cycle :
    (orbitSteps exFive 0 5).Nodup ∧ (orbitSteps exFive 0 6)[5]? = some 0 ∧
      (supp exFive).length = 5 := by decide

#print axioms crossing_count
#print axioms difficult_witness_count
#print axioms difficult_coverage
#print axioms easy_seeds
#print axioms hard_seeds
#print axioms triple_seed
#print axioms ex442
#print axioms ex453
#print axioms ex543
#print axioms ex_determinants
#print axioms ex442_five_cycle
end IntervalBoundary8
