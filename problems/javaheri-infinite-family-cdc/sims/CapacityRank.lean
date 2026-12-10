import Std

namespace CapacityRank

-- The four even binary words of length three; parity flips all bits.
def bit (b : Bool) : Nat := if b then 1 else 0
def step (a b : Bool) : Nat := if a = b then 0 else 1

def code (c : Fin 4) (p : Bool) (i : Fin 3) : Bool :=
  let x := if i.val = 0 then c.val = 1 || c.val = 2
           else if i.val = 1 then c.val = 1 || c.val = 3
           else c.val = 2 || c.val = 3
  x != p

def distance (c d : Fin 4) (p q : Bool) : Nat :=
  step (code c p 0) (code d q 0) + step (code c p 1) (code d q 1) +
  step (code c p 2) (code d q 2)

theorem dualDistance : ∀ (c d : Fin 4) (p q : Bool), c ≠ d →
    distance c d p q = if p = q then 2 else 1 := by decide

theorem twoStep (a b c : Bool) : (step a b + step b c) % 2 = step a c := by
  cases a <;> cases b <;> cases c <;> decide

def walkCount (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: rest => step a b + walkCount b rest

def lastBit (a : Bool) : List Bool → Bool
  | [] => a
  | b :: rest => lastBit b rest

theorem walkParity (a : Bool) (xs : List Bool) :
    walkCount a xs % 2 = step a (lastBit a xs) := by
  induction xs generalizing a with
  | nil => simp [walkCount, lastBit, step]
  | cons b xs ih =>
    simp only [walkCount, lastBit]
    have h := ih b
    have h2 := twoStep a b (lastBit b xs)
    omega

theorem closedWalkParity (a : Bool) (xs : List Bool) (h : lastBit a xs = a) :
    walkCount a xs % 2 = 0 := by
  rw [walkParity, h]; simp [step]

-- Counts of the three possible pairs of incident edges at a cubic vertex.
theorem allPairsOnce (x y z : Nat) (h1 : x+y=2) (h2 : x+z=2) (h3 : y+z=2) :
    x=1 ∧ y=1 ∧ z=1 := by omega

theorem alternatingPairs (x y z : Nat) (h1 : x+y=1) (h2 : x+z=1) (h3 : y+z=2) :
    x=0 ∧ y=1 ∧ z=1 := by omega

-- Saturating the least unsaturated edge gives full prefix coverage after t steps.
theorem saturatePrefix (a : Nat → Nat → Nat) (w : Nat → Nat)
    (bound : ∀ t i, a t i ≤ w i)
    (mono : ∀ t i, a t i ≤ a (t+1) i)
    (advance : ∀ t i, (∀ j, j < i → a t j = w j) → a t i < w i →
      a (t+1) i = w i) : ∀ t i, i < t → a t i = w i := by
  intro t
  induction t with
  | zero => intro i hi; omega
  | succ t ih =>
    intro i hi
    by_cases h : i < t
    · have h1 := ih i h
      have h2 := mono t i
      have h3 := bound (t+1) i
      omega
    · have he : i = t := by omega
      subst i
      by_cases hfull : a t t = w t
      · have h2 := mono t t
        have h3 := bound (t+1) t
        omega
      · apply advance t t ih
        have := bound t t
        omega

#print axioms dualDistance
#print axioms twoStep
#print axioms walkParity
#print axioms closedWalkParity
#print axioms allPairsOnce
#print axioms alternatingPairs
#print axioms saturatePrefix

-- Three ports: pair IDs 0=01, 1=02, 2=12. Ring types A,C,M.
def portPairs : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def inward (k : Nat) : List Nat :=
  if k=0 then [0,2,4] else if k=1 then [0,1,2] else [0,1,3]
def outward (k : Nat) : List Nat :=
  if k=0 then [1,3,5] else if k=1 then [3,4,5] else [2,4,5]
def pairId (i j : Nat) : Nat :=
  if i+j=1 then 0 else if i+j=2 then 1 else 2

def neighbor (k m i p : Nat) : Nat :=
  let v := (inward k)[i]!
  let low := if i=2 then 1 else 0
  let switch := (m / (2^i)) % 2 = 1
  if (p != low) != switch then (v+1)%6 else (v+5)%6

def mapPair (k m p : Nat) : Option (Option Nat) :=
  let (i,j) := portPairs[p]!
  let u := (inward k)[i]!
  let v := (inward k)[j]!
  let x := neighbor k m i p
  let y := neighbor k m j p
  if (u+1)%6 = v || (v+1)%6 = u then
    if x=v && y=u then some none else none
  else
    let a := (outward k).idxOf x
    let b := (outward k).idxOf y
    if a<3 && b<3 && a != b then some (some (pairId a b)) else none

def table (k m : Nat) : Option (List (Option Nat)) := do
  let a ← mapPair k m 0
  let b ← mapPair k m 1
  let c ← mapPair k m 2
  return [a,b,c]

def tables (k : Nat) : List (List (Option Nat)) :=
  ((List.range 8).filterMap (table k)).eraseDups

#eval tables 0
#eval tables 1
#eval tables 2

def shiftPair (s p : Nat) : Nat :=
  let (i,j) := portPairs[p]!
  pairId ((i+s)%3) ((j+s)%3)
def shiftTable (s : Nat) (f : List (Option Nat)) : List (Option Nat) :=
  f.map (Option.map (shiftPair s))
def compose (f g : List (Option Nat)) : List (Option Nat) :=
  f.map (fun x => x.bind (fun j => g[j]!))

theorem alternatingTable : tables 0 = [[some 1,some 0,some 2],[some 2,some 0,some 1],[some 0,some 2,some 1],[some 2,some 1,some 0]] := by decide

theorem clusterTable : tables 1 = [[none,some 1,none]] := by decide
theorem mixedTable : tables 2 = [[none,some 1,some 0]] := by decide

theorem clusterPeriodic :
  shiftTable 0 [none,some 1,none] = [none,some 1,none] ∧
  compose (shiftTable 1 [none,some 1,none]) (shiftTable 1 [none,some 1,none]) = [none,none,none] ∧
  compose (shiftTable 2 [none,some 1,none]) (shiftTable 2 [none,some 1,none]) = [none,none,none] := by decide

theorem mixedPeriodic :
  shiftTable 0 [none,some 1,some 0] = [none,some 1,some 0] ∧
  shiftTable 1 [none,some 1,some 0] = [none,some 0,some 2] ∧
  shiftTable 2 [none,some 1,some 0] = [none,some 2,some 1] := by decide

#print axioms alternatingTable
#print axioms clusterTable
#print axioms mixedTable
#print axioms clusterPeriodic
#print axioms mixedPeriodic
end CapacityRank
