import Std
namespace ConductanceCover4
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def hubEdges : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def pop4 (s : Nat) : Nat := ((List.range 4).filter (fun i => s.testBit i)).length
structure Cut where
  a : Nat
  b : Nat
  c : Nat
  deriving Repr, DecidableEq

def hubCut (h A : Nat) : Cut :=
  ((hubEdges.zipIdx).foldl (fun g ((u,v),i) =>
    if !h.testBit i then g else
      if A.testBit u && A.testBit v then {g with a := g.a+1}
      else if !A.testBit u && !A.testBit v then {g with b := g.b+1}
      else {g with c := g.c+1}) ⟨0,0,0⟩)

def threshold (t : Nat) : Nat := if t=0 then 4 else if t=1 then 2 else if t=2 then 1 else 0
def robust (g : Cut) : Bool :=
  decide (0 < g.a ∧ 0 < g.b ∧ 5*min g.a g.b ≥ 2*g.c + threshold (max g.a g.b - min g.a g.b))
def splitTail (g : Cut) (n k l j : Nat) : Cut :=
  ⟨g.a+j*k,g.b+(n-j)*l,g.c+j*l+(n-j)*k⟩

-- All twin counts, with explicit internal/crossing edge counts.
def hasCut (A : Nat) (p : Cut → Bool) : List (Nat × Nat) → Cut → Bool
  | [], g => p g
  | (s,n)::xs, g =>
    let k := pop4 (s &&& A)
    let l := pop4 s - k
    (List.range (n+1)).any (fun j => hasCut A p xs (splitTail g n k l j))
def hasRobust (h : Nat) (xs : List (Nat × Nat)) : Bool :=
  (List.range 8).any (fun A => hasCut A robust xs (hubCut h A))

-- Witness uses 2/2 hub split, hence extends by pairs of full twins.
def fullBase (h z : Nat) : Bool :=
  ([3,5,6] : List Nat).any (fun A => hasCut A robust [(15,z)] (hubCut h A))
theorem full_base_all : (List.range 64).all (fun h => fullBase h 8 && fullBase h 9) = true := by decide +kernel

def liftCheck (t k l : Nat) : Bool :=
  if k+l>3 then true else
    decide ((threshold t + 5*min t k ≥ 2*l + threshold (max t k - min t k)) ∨
      (threshold t ≥ 2*k + threshold (t+l)))
theorem lift_table : (List.range 6).all (fun t => (List.range 4).all (fun k =>
    (List.range 4).all (fun l => liftCheck t k l))) = true := by decide +kernel
theorem lift_large_left (t k l : Nat) (ht : 6≤t) (hk : 0<k) (hs : k+l≤3) :
    t-k≥3 ∧ 5*k≥2*l := by omega
theorem pair_full_margin (a b : Nat) :
    5*min (a+2) (b+2) = 5*min a b + 10 ∧
    max (a+2) (b+2) - min (a+2) (b+2) = max a b - min a b := by omega

def candidates : List (Nat × Nat) := [(9,16),(13,23),(4,7),(7,12),(3,5),(5,8),(2,3),(5,7),(3,4),(1,1)]
def denominator (g : Cut) : Nat := g.c + 2*min g.a g.b
-- Compute one exact minimum, not a separate search for each ratio.
def best (x y : Nat × Nat) : Nat × Nat :=
  if x.1*y.2 ≤ y.1*x.2 then x else y

def minimumCut (A : Nat) : List (Nat × Nat) → Cut → Nat × Nat
  | [], g => if denominator g=0 then (1,1) else (g.c,denominator g)
  | (s,n)::xs, g =>
    let k := pop4 (s &&& A)
    let l := pop4 s - k
    (List.range (n+1)).foldl (fun r j => best r (minimumCut A xs (splitTail g n k l j))) (1,1)
def possibleRatio (h : Nat) (xs : List (Nat × Nat)) : Bool :=
  let r := (List.range 8).foldl (fun r A => best r (minimumCut A xs (hubCut h A))) (1,1)
  decide (9*r.1≤5*r.2) || candidates.any (fun (p,q) => decide (q*r.1=p*r.2))

def triangleMask (s : Nat) : Nat :=
  hubEdges.zipIdx.foldl (fun h ((u,v),i) =>
    if s.testBit u && s.testBit v then h+2^i else h) 0
def ray (h : Nat) (xs : List (Nat × Nat)) : Bool :=
  let ys := xs.filter (fun (_,n) => n>0)
  match ys with
  | [(15,1),(s,4)] => decide (s<15 ∧ pop4 s=3 ∧ (h=63 ∨ h=triangleMask s))
  | [(s,4),(15,1)] => decide (s<15 ∧ pop4 s=3 ∧ (h=63 ∨ h=triangleMask s))
  | _ => false
def leaf (h : Nat) (xs : List (Nat × Nat)) : Bool :=
  if xs.any (fun (s,n) => s<15 && n==4) then ray h xs
  else possibleRatio h xs

-- The depth is the number of unassigned types, not graph order.
-- At a robust intermediate node, all descendants are discarded by lifting.
def capped (h s : Nat) : Nat → List (Nat × Nat) → Bool
  | 0, xs => leaf h xs
  | d+1, xs =>
    let choices := (List.range 5).map (fun n => if n=0 then xs else (s,n)::xs)
    (choices.takeWhile (fun ys => !hasRobust h ys)).all (fun ys => capped h (s+1) d ys)

def checkHub (h : Nat) : Bool :=
  (List.range 7).all (fun i => hasRobust h [(15,i+1)] || capped h 1 14 [(15,i+1)])
theorem hub00 : checkHub 0 = true := by decide +kernel
theorem hub01 : checkHub 1 = true := by decide +kernel
theorem hub02 : checkHub 2 = true := by decide +kernel
theorem hub03 : checkHub 3 = true := by decide +kernel
theorem hub04 : checkHub 4 = true := by decide +kernel
theorem hub05 : checkHub 5 = true := by decide +kernel
theorem hub06 : checkHub 6 = true := by decide +kernel
theorem hub07 : checkHub 7 = true := by decide +kernel
theorem hub08 : checkHub 8 = true := by decide +kernel
theorem hub09 : checkHub 9 = true := by decide +kernel
theorem hub10 : checkHub 10 = true := by decide +kernel
theorem hub11 : checkHub 11 = true := by decide +kernel
theorem hub12 : checkHub 12 = true := by decide +kernel
theorem hub13 : checkHub 13 = true := by decide +kernel
theorem hub14 : checkHub 14 = true := by decide +kernel
theorem hub15 : checkHub 15 = true := by decide +kernel
theorem hub16 : checkHub 16 = true := by decide +kernel
theorem hub17 : checkHub 17 = true := by decide +kernel
theorem hub18 : checkHub 18 = true := by decide +kernel
theorem hub19 : checkHub 19 = true := by decide +kernel
theorem hub20 : checkHub 20 = true := by decide +kernel
theorem hub21 : checkHub 21 = true := by decide +kernel
theorem hub22 : checkHub 22 = true := by decide +kernel
theorem hub23 : checkHub 23 = true := by decide +kernel
theorem hub24 : checkHub 24 = true := by decide +kernel
theorem hub25 : checkHub 25 = true := by decide +kernel
theorem hub26 : checkHub 26 = true := by decide +kernel
theorem hub27 : checkHub 27 = true := by decide +kernel
theorem hub28 : checkHub 28 = true := by decide +kernel
theorem hub29 : checkHub 29 = true := by decide +kernel
theorem hub30 : checkHub 30 = true := by decide +kernel
theorem hub31 : checkHub 31 = true := by decide +kernel
theorem hub32 : checkHub 32 = true := by decide +kernel
theorem hub33 : checkHub 33 = true := by decide +kernel
theorem hub34 : checkHub 34 = true := by decide +kernel
theorem hub35 : checkHub 35 = true := by decide +kernel
theorem hub36 : checkHub 36 = true := by decide +kernel
theorem hub37 : checkHub 37 = true := by decide +kernel
theorem hub38 : checkHub 38 = true := by decide +kernel
theorem hub39 : checkHub 39 = true := by decide +kernel
theorem hub40 : checkHub 40 = true := by decide +kernel
theorem hub41 : checkHub 41 = true := by decide +kernel
theorem hub42 : checkHub 42 = true := by decide +kernel
theorem hub43 : checkHub 43 = true := by decide +kernel
theorem hub44 : checkHub 44 = true := by decide +kernel
theorem hub45 : checkHub 45 = true := by decide +kernel
theorem hub46 : checkHub 46 = true := by decide +kernel
theorem hub47 : checkHub 47 = true := by decide +kernel
theorem hub48 : checkHub 48 = true := by decide +kernel
theorem hub49 : checkHub 49 = true := by decide +kernel
theorem hub50 : checkHub 50 = true := by decide +kernel
theorem hub51 : checkHub 51 = true := by decide +kernel
theorem hub52 : checkHub 52 = true := by decide +kernel
theorem hub53 : checkHub 53 = true := by decide +kernel
theorem hub54 : checkHub 54 = true := by decide +kernel
theorem hub55 : checkHub 55 = true := by decide +kernel
theorem hub56 : checkHub 56 = true := by decide +kernel
theorem hub57 : checkHub 57 = true := by decide +kernel
theorem hub58 : checkHub 58 = true := by decide +kernel
theorem hub59 : checkHub 59 = true := by decide +kernel
theorem hub60 : checkHub 60 = true := by decide +kernel
theorem hub61 : checkHub 61 = true := by decide +kernel
theorem hub62 : checkHub 62 = true := by decide +kernel
theorem hub63 : checkHub 63 = true := by decide +kernel

#print axioms full_base_all
#print axioms lift_table
#print axioms lift_large_left
#print axioms pair_full_margin
#print axioms hub00
#print axioms hub01
#print axioms hub02
#print axioms hub03
#print axioms hub04
#print axioms hub05
#print axioms hub06
#print axioms hub07
#print axioms hub08
#print axioms hub09
#print axioms hub10
#print axioms hub11
#print axioms hub12
#print axioms hub13
#print axioms hub14
#print axioms hub15
#print axioms hub16
#print axioms hub17
#print axioms hub18
#print axioms hub19
#print axioms hub20
#print axioms hub21
#print axioms hub22
#print axioms hub23
#print axioms hub24
#print axioms hub25
#print axioms hub26
#print axioms hub27
#print axioms hub28
#print axioms hub29
#print axioms hub30
#print axioms hub31
#print axioms hub32
#print axioms hub33
#print axioms hub34
#print axioms hub35
#print axioms hub36
#print axioms hub37
#print axioms hub38
#print axioms hub39
#print axioms hub40
#print axioms hub41
#print axioms hub42
#print axioms hub43
#print axioms hub44
#print axioms hub45
#print axioms hub46
#print axioms hub47
#print axioms hub48
#print axioms hub49
#print axioms hub50
#print axioms hub51
#print axioms hub52
#print axioms hub53
#print axioms hub54
#print axioms hub55
#print axioms hub56
#print axioms hub57
#print axioms hub58
#print axioms hub59
#print axioms hub60
#print axioms hub61
#print axioms hub62
#print axioms hub63
end ConductanceCover4
