import Std

/-!
Semantic finite certificate for the ALL-ORDER physical Cheeger equality quotient.

This file recomputes the 135 coefficient columns from actual membership-mask
cut forms; it does not accept precomputed residual arrays.  It checks the 28
NEW exact integer duals, row admissibility in the six continuous chambers,
positive multiplier signs, equality index ranges, and exact RHS signs.

Scope is conditional on the explicitly named inherited zero-face equations.
Their semantic descriptors below are copied in exact order from the pinned
original source and A57 opposite-sign equality-face extraction; the generator
checks equality of every descriptor coefficient in every column.  This file
does NOT assert that an arbitrary graph satisfies the face premises.  The
manuscript proves the graph normalization, equality reduction, admissibility
and empty-cell implications; the original source proves its own old identities.

Original source Git blob: d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42.
Original source SHA256: b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14.
Prior A57 dual Git blob: 3da789427826b7a31d63d3bda24fbfc5c7dc1a2f.
-/

namespace CheegerAllOrder120
set_option maxHeartbeats 0
set_option maxRecDepth 100000

inductive Var where
  | size (a : Nat) | mass (a : Nat) | edge (a b : Nat)
  deriving DecidableEq, BEq, Repr

def masks : List Nat := (List.range 15).map (· + 1)
def vars : List Var :=
  masks.map Var.size ++ masks.map Var.mass ++
  masks.flatMap (fun a => (masks.filter (a < ·)).map (Var.edge a))
def full : Nat := 32767
def highMasks : List Nat := [7,11,13,14,15]
def tripleMasks : List Nat := [7,11,13,14]
def pop (a : Nat) : Nat := (List.range 4).countP (fun i => a.testBit i)
def has (s a : Nat) : Bool := s.testBit (a-1)
def maskOf (p : Nat → Bool) : Nat :=
  (masks.filter p).foldl (fun s a => s + 2^(a-1)) 0
def tightSet (i : Nat) : Nat := maskOf (fun a => a.testBit i)
def knownCuts : List Nat :=
  let ids := List.range 4
  let pairs := ids.flatMap fun i => (ids.filter (i < ·)).map fun j => (i,j)
  (ids.map tightSet) ++
  (pairs.map fun (i,j) => full - (tightSet i ||| tightSet j)) ++
  (ids.flatMap fun i => (pairs.filter fun (j,k) => i != j && i != k).map
    fun (j,k) => tightSet i ||| (tightSet j &&& tightSet k)) ++
  [maskOf (fun a => decide (3 ≤ pop a))]

def ind (b : Bool) : Int := if b then 1 else 0
def nCoef : Var → Int | .size _ => 1 | _ => 0
def mCoef : Var → Int | .mass _ => 1 | _ => 0
def sizeCut (s : Nat) : Var → Int
  | .size a => ind (has s a) | _ => 0
def massCut (s : Nat) : Var → Int
  | .mass a => ind (has s a) | _ => 0
def edgeCut (s : Nat) : Var → Int
  | .edge a b => ind (has s a != has s b) | _ => 0

inductive Form where
  | cut (kind mask : Nat) | tight (i : Nat) | balance | coord (v : Var)
  | highSize | tripleSize | heavy (a : Nat) | light (a : Nat)
  deriving DecidableEq, BEq, Repr

def coef (f : Form) (v : Var) : Int :=
  match f with
  | .cut kind s =>
      if kind==0 then 2*edgeCut s v-2*sizeCut s v
      else if kind==1 then 2*edgeCut s v-2*massCut s v
      else nCoef v-2*sizeCut s v
  | .tight i => edgeCut (tightSet i) v-massCut (tightSet i) v
  | .balance => 5*mCoef v-2*nCoef v
  | .coord a => ind (v==a)
  | .highSize => match v with | .size a => ind (highMasks.contains a) | _ => 0
  | .tripleSize => match v with | .size a => ind (tripleMasks.contains a) | _ => 0
  | .heavy a => 30*ind (v == .size a)-nCoef v
  | .light a => nCoef v-30*ind (v == .size a)

inductive Chamber where
  | balanced | heavy (a : Nat)
  deriving DecidableEq, BEq, Repr

def chamberValid : Chamber → Bool
  | .balanced => true
  | .heavy a => highMasks.contains a

def inheritedPath (leaf : Nat) : List Nat :=
  match leaf with
  | 41 => [2694, 2472, 913, 2077, 32408, 295, 570]
  | 44 => [2694, 2472, 913, 2077, 359, 295, 32133, 28101, 570]
  | 46 => [2694, 2472, 913, 2077, 359, 295, 32133, 4666, 570]
  | 48 => [2694, 2472, 913, 2077, 359, 295, 634, 570]
  | _ => []

/-- Inherited zero face for leaf 41, exact original descriptor order. -/
def face41 : List Form := [
  .tight 0,
  .tight 1,
  .tight 2,
  .tight 3,
  .cut 0 7,
  .cut 0 25,
  .cut 0 42,
  .cut 0 295,
  .cut 0 385,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30069,
  .cut 0 30326,
  .cut 0 30549,
  .cut 0 32120,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32708,
  .cut 0 32720,
  .cut 1 16384,
  .cut 1 29760,
  .balance,
  .coord (.mass 1),
  .coord (.mass 2),
  .coord (.mass 3),
  .coord (.mass 4),
  .coord (.mass 5),
  .coord (.mass 6),
  .coord (.mass 8),
  .coord (.mass 9),
  .coord (.mass 10),
  .coord (.mass 12),
  .coord (.edge 1 2),
  .coord (.edge 1 4),
  .coord (.edge 1 6),
  .coord (.edge 1 7),
  .coord (.edge 1 8),
  .coord (.edge 1 10),
  .coord (.edge 1 11),
  .coord (.edge 1 12),
  .coord (.edge 1 13),
  .coord (.edge 1 14),
  .coord (.edge 1 15),
  .coord (.edge 2 4),
  .coord (.edge 2 5),
  .coord (.edge 2 7),
  .coord (.edge 2 8),
  .coord (.edge 2 9),
  .coord (.edge 2 11),
  .coord (.edge 2 12),
  .coord (.edge 2 13),
  .coord (.edge 2 14),
  .coord (.edge 2 15),
  .coord (.edge 3 4),
  .coord (.edge 3 5),
  .coord (.edge 3 6),
  .coord (.edge 3 8),
  .coord (.edge 3 9),
  .coord (.edge 3 10),
  .coord (.edge 3 12),
  .coord (.edge 3 13),
  .coord (.edge 3 14),
  .coord (.edge 4 7),
  .coord (.edge 4 8),
  .coord (.edge 4 9),
  .coord (.edge 4 10),
  .coord (.edge 4 11),
  .coord (.edge 4 13),
  .coord (.edge 4 14),
  .coord (.edge 4 15),
  .coord (.edge 5 6),
  .coord (.edge 5 8),
  .coord (.edge 5 9),
  .coord (.edge 5 10),
  .coord (.edge 5 11),
  .coord (.edge 5 12),
  .coord (.edge 5 14),
  .coord (.edge 6 8),
  .coord (.edge 6 9),
  .coord (.edge 6 10),
  .coord (.edge 6 11),
  .coord (.edge 6 12),
  .coord (.edge 6 13),
  .coord (.edge 7 8),
  .coord (.edge 7 9),
  .coord (.edge 7 10),
  .coord (.edge 7 11),
  .coord (.edge 7 12),
  .coord (.edge 7 13),
  .coord (.edge 7 14),
  .coord (.edge 8 11),
  .coord (.edge 8 13),
  .coord (.edge 8 14),
  .coord (.edge 8 15),
  .coord (.edge 9 10),
  .coord (.edge 9 12),
  .coord (.edge 9 14),
  .coord (.edge 10 12),
  .coord (.edge 10 13),
  .coord (.edge 11 12),
  .coord (.edge 11 13),
  .coord (.edge 11 14),
  .coord (.edge 13 14),
  .cut 0 42,
  .cut 0 295,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30326,
  .cut 0 30549,
  .cut 0 30566,
  .cut 0 31868,
  .cut 0 32085,
  .cut 0 32720,
  .cut 1 16448,
  .cut 1 17408,
  .cut 1 20480,
  .cut 0 7,
  .cut 0 25,
  .cut 0 385,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32736,
  .cut 1 21845,
  .cut 1 24576
]

/-- Inherited zero face for leaf 44, exact original descriptor order. -/
def face44 : List Form := [
  .tight 0,
  .tight 1,
  .tight 2,
  .tight 3,
  .cut 0 7,
  .cut 0 25,
  .cut 0 42,
  .cut 0 295,
  .cut 0 385,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30326,
  .cut 0 30549,
  .cut 0 30566,
  .cut 0 30840,
  .cut 0 32376,
  .cut 0 32720,
  .cut 1 16384,
  .cut 1 17408,
  .cut 1 29760,
  .cut 2 28101,
  .cut 2 32133,
  .balance,
  .coord (.size 14),
  .coord (.size 15),
  .coord (.mass 1),
  .coord (.mass 2),
  .coord (.mass 3),
  .coord (.mass 4),
  .coord (.mass 5),
  .coord (.mass 6),
  .coord (.mass 8),
  .coord (.mass 9),
  .coord (.mass 10),
  .coord (.mass 11),
  .coord (.mass 12),
  .coord (.edge 1 4),
  .coord (.edge 1 6),
  .coord (.edge 1 7),
  .coord (.edge 1 8),
  .coord (.edge 1 10),
  .coord (.edge 1 11),
  .coord (.edge 1 12),
  .coord (.edge 1 13),
  .coord (.edge 1 14),
  .coord (.edge 1 15),
  .coord (.edge 2 5),
  .coord (.edge 2 7),
  .coord (.edge 2 8),
  .coord (.edge 2 9),
  .coord (.edge 2 11),
  .coord (.edge 2 12),
  .coord (.edge 2 13),
  .coord (.edge 2 14),
  .coord (.edge 2 15),
  .coord (.edge 3 4),
  .coord (.edge 3 5),
  .coord (.edge 3 6),
  .coord (.edge 3 8),
  .coord (.edge 3 9),
  .coord (.edge 3 10),
  .coord (.edge 3 12),
  .coord (.edge 3 13),
  .coord (.edge 3 14),
  .coord (.edge 4 7),
  .coord (.edge 4 9),
  .coord (.edge 4 10),
  .coord (.edge 4 11),
  .coord (.edge 4 13),
  .coord (.edge 4 14),
  .coord (.edge 4 15),
  .coord (.edge 5 6),
  .coord (.edge 5 8),
  .coord (.edge 5 9),
  .coord (.edge 5 10),
  .coord (.edge 5 11),
  .coord (.edge 5 12),
  .coord (.edge 5 14),
  .coord (.edge 6 8),
  .coord (.edge 6 9),
  .coord (.edge 6 10),
  .coord (.edge 6 11),
  .coord (.edge 6 12),
  .coord (.edge 6 13),
  .coord (.edge 7 8),
  .coord (.edge 7 9),
  .coord (.edge 7 10),
  .coord (.edge 7 11),
  .coord (.edge 7 12),
  .coord (.edge 7 13),
  .coord (.edge 7 14),
  .coord (.edge 8 11),
  .coord (.edge 8 13),
  .coord (.edge 8 14),
  .coord (.edge 8 15),
  .coord (.edge 9 10),
  .coord (.edge 9 12),
  .coord (.edge 9 14),
  .coord (.edge 10 12),
  .coord (.edge 10 13),
  .coord (.edge 11 12),
  .coord (.edge 11 13),
  .coord (.edge 11 14),
  .coord (.edge 13 14),
  .cut 0 295,
  .cut 0 570,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 21845,
  .cut 0 31868,
  .cut 0 32120,
  .cut 0 32708,
  .cut 0 32720,
  .cut 1 16448,
  .cut 1 20480,
  .coord (.size 11),
  .coord (.mass 14),
  .coord (.edge 1 2),
  .cut 0 7,
  .cut 0 25,
  .cut 0 385,
  .cut 0 2184,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32736,
  .cut 1 21845,
  .cut 1 24576,
  .cut 1 29760,
  .cut 2 359,
  .coord (.edge 2 4),
  .coord (.edge 4 8)
]

/-- Inherited zero face for leaf 46, exact original descriptor order. -/
def face46 : List Form := [
  .tight 0,
  .tight 1,
  .tight 2,
  .tight 3,
  .cut 0 7,
  .cut 0 25,
  .cut 0 42,
  .cut 0 295,
  .cut 0 385,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30069,
  .cut 0 30326,
  .cut 0 30566,
  .cut 0 32085,
  .cut 0 32120,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32708,
  .cut 0 32720,
  .cut 1 16384,
  .cut 1 29760,
  .balance,
  .coord (.mass 1),
  .coord (.mass 2),
  .coord (.mass 3),
  .coord (.mass 4),
  .coord (.mass 5),
  .coord (.mass 6),
  .coord (.mass 8),
  .coord (.mass 9),
  .coord (.mass 10),
  .coord (.mass 12),
  .coord (.edge 1 2),
  .coord (.edge 1 4),
  .coord (.edge 1 6),
  .coord (.edge 1 7),
  .coord (.edge 1 8),
  .coord (.edge 1 10),
  .coord (.edge 1 11),
  .coord (.edge 1 12),
  .coord (.edge 1 13),
  .coord (.edge 1 14),
  .coord (.edge 1 15),
  .coord (.edge 2 4),
  .coord (.edge 2 5),
  .coord (.edge 2 7),
  .coord (.edge 2 8),
  .coord (.edge 2 9),
  .coord (.edge 2 11),
  .coord (.edge 2 12),
  .coord (.edge 2 13),
  .coord (.edge 2 14),
  .coord (.edge 2 15),
  .coord (.edge 3 4),
  .coord (.edge 3 5),
  .coord (.edge 3 6),
  .coord (.edge 3 8),
  .coord (.edge 3 9),
  .coord (.edge 3 10),
  .coord (.edge 3 12),
  .coord (.edge 3 13),
  .coord (.edge 3 14),
  .coord (.edge 4 7),
  .coord (.edge 4 8),
  .coord (.edge 4 9),
  .coord (.edge 4 10),
  .coord (.edge 4 11),
  .coord (.edge 4 13),
  .coord (.edge 4 14),
  .coord (.edge 4 15),
  .coord (.edge 5 6),
  .coord (.edge 5 8),
  .coord (.edge 5 9),
  .coord (.edge 5 10),
  .coord (.edge 5 11),
  .coord (.edge 5 12),
  .coord (.edge 5 14),
  .coord (.edge 6 8),
  .coord (.edge 6 9),
  .coord (.edge 6 10),
  .coord (.edge 6 11),
  .coord (.edge 6 12),
  .coord (.edge 6 13),
  .coord (.edge 7 8),
  .coord (.edge 7 9),
  .coord (.edge 7 10),
  .coord (.edge 7 11),
  .coord (.edge 7 12),
  .coord (.edge 7 13),
  .coord (.edge 7 14),
  .coord (.edge 8 11),
  .coord (.edge 8 13),
  .coord (.edge 8 14),
  .coord (.edge 8 15),
  .coord (.edge 9 10),
  .coord (.edge 9 12),
  .coord (.edge 9 14),
  .coord (.edge 10 12),
  .coord (.edge 10 13),
  .coord (.edge 11 12),
  .coord (.edge 11 13),
  .coord (.edge 11 14),
  .coord (.edge 13 14),
  .cut 0 42,
  .cut 0 295,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30326,
  .cut 0 30549,
  .cut 0 30566,
  .cut 0 31868,
  .cut 0 32120,
  .cut 0 32720,
  .cut 1 16448,
  .cut 1 17408,
  .cut 1 20480,
  .cut 0 7,
  .cut 0 25,
  .cut 0 385,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32736,
  .cut 1 21845,
  .cut 1 24576
]

/-- Inherited zero face for leaf 48, exact original descriptor order. -/
def face48 : List Form := [
  .tight 0,
  .tight 1,
  .tight 2,
  .tight 3,
  .cut 0 7,
  .cut 0 25,
  .cut 0 42,
  .cut 0 295,
  .cut 0 385,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30069,
  .cut 0 30326,
  .cut 0 30566,
  .cut 0 32085,
  .cut 0 32120,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32708,
  .cut 0 32720,
  .cut 1 16384,
  .cut 1 16448,
  .cut 1 17408,
  .cut 1 20480,
  .cut 1 24576,
  .balance,
  .coord (.mass 1),
  .coord (.mass 2),
  .coord (.mass 3),
  .coord (.mass 4),
  .coord (.mass 5),
  .coord (.mass 6),
  .coord (.mass 8),
  .coord (.mass 9),
  .coord (.mass 10),
  .coord (.mass 12),
  .coord (.edge 1 2),
  .coord (.edge 1 4),
  .coord (.edge 1 6),
  .coord (.edge 1 7),
  .coord (.edge 1 8),
  .coord (.edge 1 10),
  .coord (.edge 1 11),
  .coord (.edge 1 12),
  .coord (.edge 1 13),
  .coord (.edge 1 14),
  .coord (.edge 1 15),
  .coord (.edge 2 4),
  .coord (.edge 2 5),
  .coord (.edge 2 7),
  .coord (.edge 2 8),
  .coord (.edge 2 9),
  .coord (.edge 2 11),
  .coord (.edge 2 12),
  .coord (.edge 2 13),
  .coord (.edge 2 14),
  .coord (.edge 2 15),
  .coord (.edge 3 4),
  .coord (.edge 3 5),
  .coord (.edge 3 6),
  .coord (.edge 3 8),
  .coord (.edge 3 9),
  .coord (.edge 3 10),
  .coord (.edge 3 12),
  .coord (.edge 3 13),
  .coord (.edge 3 14),
  .coord (.edge 4 7),
  .coord (.edge 4 8),
  .coord (.edge 4 9),
  .coord (.edge 4 10),
  .coord (.edge 4 11),
  .coord (.edge 4 13),
  .coord (.edge 4 14),
  .coord (.edge 4 15),
  .coord (.edge 5 6),
  .coord (.edge 5 8),
  .coord (.edge 5 9),
  .coord (.edge 5 10),
  .coord (.edge 5 11),
  .coord (.edge 5 12),
  .coord (.edge 5 14),
  .coord (.edge 6 8),
  .coord (.edge 6 9),
  .coord (.edge 6 10),
  .coord (.edge 6 11),
  .coord (.edge 6 12),
  .coord (.edge 6 13),
  .coord (.edge 7 8),
  .coord (.edge 7 9),
  .coord (.edge 7 10),
  .coord (.edge 7 11),
  .coord (.edge 7 12),
  .coord (.edge 7 13),
  .coord (.edge 7 14),
  .coord (.edge 8 11),
  .coord (.edge 8 13),
  .coord (.edge 8 14),
  .coord (.edge 8 15),
  .coord (.edge 9 10),
  .coord (.edge 9 12),
  .coord (.edge 9 14),
  .coord (.edge 10 12),
  .coord (.edge 10 13),
  .coord (.edge 11 12),
  .coord (.edge 11 13),
  .coord (.edge 11 14),
  .coord (.edge 13 14),
  .cut 0 42,
  .cut 0 295,
  .cut 0 570,
  .cut 0 642,
  .cut 0 913,
  .cut 0 2077,
  .cut 0 2184,
  .cut 0 2472,
  .cut 0 2694,
  .cut 0 30326,
  .cut 0 30566,
  .cut 0 31868,
  .cut 0 32085,
  .cut 0 32708,
  .cut 0 32720,
  .cut 1 16384,
  .cut 1 16448,
  .cut 1 17408,
  .cut 1 20480,
  .cut 1 26214,
  .cut 1 30840,
  .cut 1 32640,
  .cut 0 7,
  .cut 0 25,
  .cut 0 385,
  .cut 0 32358,
  .cut 0 32376,
  .cut 0 32736,
  .cut 1 21845,
  .cut 1 24576,
  .cut 1 29760
]

def inheritedFace (leaf : Nat) : List Form :=
  match leaf with
  | 41 => face41 | 44 => face44 | 46 => face46 | 48 => face48
  | _ => []

structure Equation where
  form : Form
  rhs : Int
  deriving Repr

def normalizedEquations : List Equation :=
  ((masks.filter (fun a => decide (pop a ≤ 2))).map fun a =>
    ⟨.coord (.size a), if pop a==1 then 4 else 2⟩) ++ [⟨.highSize,2⟩]

def touchesH : Var → Bool
  | .size a => a==15
  | .mass a => a==15
  | .edge a b => a==15 || b==15

/-- `emptyH=true` adds only coordinates forced zero by the physical empty cell.
Its legitimacy is conditional on the separate checked zero-H bound and the
actual graph's zero-cardinality implies zero-mass/edge property. -/
def equations (leaf : Nat) (emptyH : Bool) : List Equation :=
  ((inheritedFace leaf).map fun f => ⟨f,0⟩) ++ normalizedEquations ++
  (if emptyH then ((vars.filter touchesH).map fun v => ⟨.coord v,0⟩) else [])

def lowSize (s : Nat) : Nat :=
  ((masks.filter (has s)).map fun a =>
    if pop a==1 then 4 else if pop a==2 then 2 else 0).sum

def admissible (leaf : Nat) (ch : Chamber) (s : Nat) : Bool :=
  decide (0<s ∧ s<full) &&
  (((knownCuts ++ inheritedPath leaf).any fun t => s &&& t == s) ||
    decide (lowSize s ≤ 12) ||
    (lowSize s==14 &&
      match ch with
      | .balanced => decide ((highMasks.filter (has s)).length ≤ 1)
      | .heavy a => !(has s a)))

def inequalityValid (leaf : Nat) (ch : Chamber) (f : Form) : Bool :=
  match f with
  | .cut kind s => decide (kind<3) && admissible leaf ch s
  | .heavy a => highMasks.contains a && ch == .heavy a
  | .light a => highMasks.contains a && ch == .balanced
  | _ => false

structure Term where
  form : Form
  weight : Int
  deriving Repr
structure Dual where
  den : Nat
  terms : List Term
  eqs : List (Nat × Int)
  deriving Repr

def eqAt (E : List Equation) (j : Nat) : Equation := E[j]?.getD ⟨.balance,0⟩
def combination (d : Dual) (E : List Equation) (v : Var) : Int :=
  (d.terms.map fun t => t.weight*coef t.form v).sum +
  (d.eqs.map fun (j,w) => w*coef (eqAt E j).form v).sum

def rightSide (d : Dual) (E : List Equation) : Int :=
  (d.eqs.map fun (j,w) => w*(eqAt E j).rhs).sum

def commonOK (leaf : Nat) (ch : Chamber) (d : Dual) (E : List Equation) : Bool :=
  [41,44,46,48].contains leaf && chamberValid ch && decide (0<d.den) &&
  (d.terms.all fun t => decide (0<t.weight) && inequalityValid leaf ch t.form) &&
  (d.eqs.all fun (j,_) => decide (j<E.length))

/-- Exact Farkas contradiction: nonpositive coefficient vector, positive RHS. -/
def infeasibleOK (leaf : Nat) (ch : Chamber) (emptyH : Bool) (d : Dual) : Bool :=
  let E := equations leaf emptyH
  commonOK leaf ch d E &&
  (vars.all fun v => decide (combination d E v ≤ 0)) &&
  decide (0<rightSide d E)

/-- Exact lower bound `sign * target >= 0` with no rounded quantities. -/
def zeroBoundOK (leaf : Nat) (ch : Chamber) (d : Dual)
    (target : Form) (sign : Int) : Bool :=
  let E := equations leaf false
  commonOK leaf ch d E &&
  (vars.all fun v => decide (0 ≤ (d.den : Int)*sign*coef target v-combination d E v)) &&
  decide (rightSide d E=0)

def cert_41_balanced_certificate : Dual :=
  ⟨7362, [
    ⟨.cut 0 119, 220⟩,
    ⟨.cut 0 125, 215⟩,
    ⟨.cut 0 126, 145⟩,
    ⟨.cut 0 1799, 70⟩,
    ⟨.cut 0 1925, 140⟩,
    ⟨.cut 0 2433, 10⟩,
    ⟨.cut 0 2945, 75⟩,
    ⟨.cut 0 2946, 75⟩,
    ⟨.cut 0 6425, 140⟩,
    ⟨.cut 0 6552, 70⟩,
    ⟨.cut 0 10794, 150⟩,
    ⟨.cut 0 10914, 60⟩,
    ⟨.cut 1 17472, 120⟩,
    ⟨.cut 1 21568, 20⟩,
    ⟨.cut 0 30566, 140⟩,
    ⟨.cut 0 32085, 70⟩,
    ⟨.cut 1 32704, 110⟩,
    ⟨.cut 2 32408, 370⟩,
    ⟨.light 15, 14⟩
  ], [(1, -660), (2, -420), (3, -1160), (5, -60), (7, -60), (9, -70), (10, -40), (12, -140), (13, -30), (17, -10), (23, -50), (26, -488), (37, -440), (38, -240), (120, -110), (132, -350), (138, 220), (142, 460), (143, 20), (144, -120)]⟩

theorem checked_41_balanced_certificate : infeasibleOK 41 .balanced false cert_41_balanced_certificate = true := by decide

def cert_41_heavy7_zero_h : Dual :=
  ⟨4, [
    ⟨.cut 0 2945, 1⟩,
    ⟨.cut 1 16448, 1⟩,
    ⟨.cut 1 26214, 1⟩,
    ⟨.cut 0 32642, 1⟩,
    ⟨.cut 0 32648, 1⟩
  ], [(17, -1), (22, -1), (37, -4), (38, -4), (48, -4), (49, -4), (61, -4), (62, -4), (63, -4), (64, -4), (65, -4), (78, -4), (82, -4), (83, -4), (84, -4), (86, -4), (87, -4), (88, -8), (89, -8), (90, -8), (91, -4), (92, -8), (93, -8), (94, -4), (103, -4), (124, -1), (131, -1), (133, -1), (134, 2), (136, -4), (137, 2), (138, -2), (139, -4), (140, 2), (141, 2), (143, 2), (144, -6)]⟩

theorem checked_41_heavy7_zero_h : zeroBoundOK 41 (.heavy 7) cert_41_heavy7_zero_h (.coord (.size 15)) (-1) = true := by decide

def cert_41_heavy7_physical_exclusion : Dual :=
  ⟨33234, [
    ⟨.cut 0 15, 9⟩,
    ⟨.cut 0 27, 9⟩,
    ⟨.cut 0 43, 9⟩,
    ⟨.cut 0 87, 269⟩,
    ⟨.cut 0 103, 242⟩,
    ⟨.cut 0 110, 24⟩,
    ⟨.cut 0 121, 269⟩,
    ⟨.cut 0 1799, 511⟩,
    ⟨.cut 0 1925, 378⟩,
    ⟨.cut 0 1926, 269⟩,
    ⟨.cut 0 6425, 511⟩,
    ⟨.cut 0 6545, 378⟩,
    ⟨.cut 0 6552, 269⟩,
    ⟨.cut 0 10794, 511⟩,
    ⟨.cut 0 10914, 378⟩,
    ⟨.cut 0 10920, 269⟩,
    ⟨.cut 0 16477, 133⟩,
    ⟨.cut 0 16494, 136⟩,
    ⟨.cut 0 16506, 133⟩,
    ⟨.cut 0 21845, 48⟩,
    ⟨.cut 0 26214, 48⟩,
    ⟨.cut 1 29760, 780⟩,
    ⟨.cut 0 30840, 48⟩,
    ⟨.cut 0 32640, 477⟩,
    ⟨.cut 0 32641, 109⟩,
    ⟨.cut 0 32642, 109⟩,
    ⟨.cut 0 32648, 109⟩
  ], [(1, -2412), (2, -2412), (3, -3216), (7, -242), (9, -242), (11, -269), (12, -242), (14, -269), (15, -269), (22, -18), (23, -18), (26, -1296), (123, -402), (131, -18), (132, -1206), (134, 1652), (135, 1216), (137, 780), (140, 1176), (141, 2076), (142, 2076), (143, 2076), (146, -3216)]⟩

theorem checked_41_heavy7_physical_exclusion : infeasibleOK 41 (.heavy 7) true cert_41_heavy7_physical_exclusion = true := by decide

def cert_41_heavy11_certificate : Dual :=
  ⟨7299, [
    ⟨.cut 0 7, 21⟩,
    ⟨.cut 0 119, 134⟩,
    ⟨.cut 0 125, 204⟩,
    ⟨.cut 0 126, 148⟩,
    ⟨.cut 0 519, 34⟩,
    ⟨.cut 0 897, 33⟩,
    ⟨.cut 0 901, 3⟩,
    ⟨.cut 0 2090, 24⟩,
    ⟨.cut 0 2094, 51⟩,
    ⟨.cut 0 2433, 139⟩,
    ⟨.cut 0 2945, 14⟩,
    ⟨.cut 0 2946, 32⟩,
    ⟨.cut 0 2952, 82⟩,
    ⟨.cut 0 6552, 34⟩,
    ⟨.cut 1 17472, 188⟩,
    ⟨.cut 0 30069, 66⟩,
    ⟨.cut 0 30566, 184⟩,
    ⟨.cut 0 30842, 72⟩,
    ⟨.cut 0 32085, 123⟩,
    ⟨.cut 0 32358, 75⟩,
    ⟨.cut 2 32408, 558⟩
  ], [(1, -444), (2, -144), (3, -972), (5, -75), (9, -34), (12, -75), (13, -134), (15, -51), (17, -69), (21, -7), (23, -89), (25, -75), (26, -342), (37, -908), (38, -632), (51, -28), (120, -227), (132, -188), (138, 284), (142, 288), (144, -14)]⟩

theorem checked_41_heavy11_certificate : infeasibleOK 41 (.heavy 11) false cert_41_heavy11_certificate = true := by decide

def cert_41_heavy13_certificate : Dual :=
  ⟨14732, [
    ⟨.cut 0 119, 554⟩,
    ⟨.cut 0 126, 250⟩,
    ⟨.cut 0 389, 59⟩,
    ⟨.cut 0 554, 192⟩,
    ⟨.cut 0 898, 58⟩,
    ⟨.cut 0 901, 76⟩,
    ⟨.cut 0 2090, 76⟩,
    ⟨.cut 0 2433, 337⟩,
    ⟨.cut 0 10794, 59⟩,
    ⟨.cut 0 10914, 141⟩,
    ⟨.cut 1 20544, 116⟩,
    ⟨.cut 1 21568, 76⟩,
    ⟨.cut 0 21845, 352⟩,
    ⟨.cut 0 26215, 192⟩,
    ⟨.cut 0 26222, 217⟩,
    ⟨.cut 0 26342, 59⟩,
    ⟨.cut 0 30069, 118⟩,
    ⟨.cut 0 30566, 276⟩,
    ⟨.cut 2 32408, 1272⟩
  ], [(1, -936), (2, -232), (3, -1608), (5, -65), (9, -192), (11, -76), (12, -135), (13, -202), (17, -470), (23, -76), (26, -776), (37, -240), (38, -2184), (78, -304), (120, -60), (132, -744), (136, 152), (138, 120), (140, 472), (141, -576), (142, 632)]⟩

theorem checked_41_heavy13_certificate : infeasibleOK 41 (.heavy 13) false cert_41_heavy13_certificate = true := by decide

def cert_41_heavy14_certificate : Dual :=
  ⟨446, [
    ⟨.cut 0 42, 7⟩,
    ⟨.cut 0 46, 1⟩,
    ⟨.cut 0 119, 20⟩,
    ⟨.cut 0 125, 4⟩,
    ⟨.cut 0 263, 2⟩,
    ⟨.cut 0 385, 2⟩,
    ⟨.cut 0 902, 2⟩,
    ⟨.cut 0 2433, 9⟩,
    ⟨.cut 0 2946, 2⟩,
    ⟨.cut 0 6545, 10⟩,
    ⟨.cut 1 16448, 2⟩,
    ⟨.cut 0 21847, 4⟩,
    ⟨.cut 0 21853, 12⟩,
    ⟨.cut 1 24640, 6⟩,
    ⟨.cut 0 30566, 12⟩,
    ⟨.cut 0 32120, 6⟩,
    ⟨.cut 2 32408, 40⟩
  ], [(1, -36), (2, -16), (3, -48), (5, -12), (7, -2), (13, -8), (14, -4), (15, -3), (16, -3), (17, -1), (18, -2), (23, -6), (26, -24), (37, -8), (38, -28), (48, -12), (51, -8), (120, -2), (132, -18), (138, 52), (139, -12)]⟩

theorem checked_41_heavy14_certificate : infeasibleOK 41 (.heavy 14) false cert_41_heavy14_certificate = true := by decide

def cert_41_heavy15_certificate : Dual :=
  ⟨1095, [
    ⟨.cut 0 7, 3⟩,
    ⟨.cut 0 119, 34⟩,
    ⟨.cut 0 125, 19⟩,
    ⟨.cut 0 126, 27⟩,
    ⟨.cut 0 263, 2⟩,
    ⟨.cut 0 558, 2⟩,
    ⟨.cut 0 901, 1⟩,
    ⟨.cut 0 2090, 3⟩,
    ⟨.cut 0 2433, 2⟩,
    ⟨.cut 0 2437, 11⟩,
    ⟨.cut 0 2602, 9⟩,
    ⟨.cut 0 2945, 18⟩,
    ⟨.cut 0 2946, 16⟩,
    ⟨.cut 0 10794, 2⟩,
    ⟨.cut 1 16448, 6⟩,
    ⟨.cut 1 17472, 20⟩,
    ⟨.cut 0 30069, 5⟩,
    ⟨.cut 0 30566, 33⟩,
    ⟨.cut 0 32085, 12⟩,
    ⟨.cut 0 32120, 2⟩,
    ⟨.cut 0 32358, 12⟩,
    ⟨.cut 1 32704, 6⟩,
    ⟨.cut 2 32408, 80⟩
  ], [(1, -52), (2, -12), (3, -160), (5, -7), (9, -11), (10, -5), (12, -12), (13, -8), (15, -13), (17, -26), (22, -4), (23, -5), (25, -12), (26, -48), (37, -88), (38, -124), (40, -44), (120, -18), (131, -5), (132, -28), (138, 24), (142, 32), (143, 28), (144, -4)]⟩

theorem checked_41_heavy15_certificate : infeasibleOK 41 (.heavy 15) false cert_41_heavy15_certificate = true := by decide

def cert_44_balanced_certificate : Dual :=
  ⟨10478, [
    ⟨.cut 0 119, 265⟩,
    ⟨.cut 0 125, 300⟩,
    ⟨.cut 0 126, 117⟩,
    ⟨.cut 0 558, 26⟩,
    ⟨.cut 0 1799, 94⟩,
    ⟨.cut 0 1925, 261⟩,
    ⟨.cut 0 2952, 93⟩,
    ⟨.cut 0 6425, 264⟩,
    ⟨.cut 0 6545, 171⟩,
    ⟨.cut 0 6552, 143⟩,
    ⟨.cut 0 10794, 261⟩,
    ⟨.cut 0 10914, 118⟩,
    ⟨.cut 0 10920, 93⟩,
    ⟨.cut 1 21568, 106⟩,
    ⟨.cut 1 28736, 13⟩,
    ⟨.cut 1 29760, 145⟩,
    ⟨.cut 0 30549, 53⟩,
    ⟨.cut 0 30566, 157⟩,
    ⟨.cut 1 32704, 104⟩,
    ⟨.light 7, 14⟩
  ], [(1, -1156), (2, -272), (3, -1364), (4, -26), (6, -37), (7, -94), (8, -10), (9, -117), (11, -147), (12, -261), (13, -107), (14, -93), (19, -232), (27, -600), (29, -1156), (116, -106), (133, -472), (136, -314), (141, 44), (145, 144), (146, 44), (147, 884)]⟩

theorem checked_44_balanced_certificate : infeasibleOK 44 .balanced false cert_44_balanced_certificate = true := by decide

def cert_44_heavy7_certificate : Dual :=
  ⟨8798, [
    ⟨.cut 0 39, 42⟩,
    ⟨.cut 0 57, 46⟩,
    ⟨.cut 0 551, 30⟩,
    ⟨.cut 0 558, 77⟩,
    ⟨.cut 0 678, 23⟩,
    ⟨.cut 0 930, 99⟩,
    ⟨.cut 0 1925, 40⟩,
    ⟨.cut 0 1926, 104⟩,
    ⟨.cut 0 2728, 65⟩,
    ⟨.cut 0 6425, 102⟩,
    ⟨.cut 0 6545, 309⟩,
    ⟨.cut 0 6552, 249⟩,
    ⟨.cut 0 10794, 40⟩,
    ⟨.cut 0 10914, 10⟩,
    ⟨.cut 0 10920, 40⟩,
    ⟨.cut 1 20544, 150⟩,
    ⟨.cut 0 30326, 126⟩,
    ⟨.cut 0 30549, 96⟩,
    ⟨.cut 0 31868, 6⟩,
    ⟨.cut 0 32376, 144⟩,
    ⟨.cut 0 32641, 97⟩,
    ⟨.cut 0 32642, 40⟩,
    ⟨.cut 0 32648, 115⟩,
    ⟨.cut 2 28101, 510⟩
  ], [(1, -1320), (2, -576), (3, -504), (8, -119), (9, -45), (11, -105), (12, -40), (13, -96), (14, -151), (19, -6), (21, -276), (26, -402), (27, -492), (29, -300), (41, -600), (116, -60), (119, -6), (133, -180), (146, 192), (147, 336), (148, 408), (149, -24)]⟩

theorem checked_44_heavy7_certificate : infeasibleOK 44 (.heavy 7) false cert_44_heavy7_certificate = true := by decide

def cert_44_heavy11_certificate : Dual :=
  ⟨42, [
    ⟨.heavy 11, 1⟩
  ], [(123, -30), (139, 1), (140, 1), (141, 1), (142, 1), (143, 1), (144, 1), (145, 1), (146, 1), (147, 1), (148, 1), (149, 1)]⟩

theorem checked_44_heavy11_certificate : infeasibleOK 44 (.heavy 11) false cert_44_heavy11_certificate = true := by decide

def cert_44_heavy13_certificate : Dual :=
  ⟨661, [
    ⟨.cut 0 119, 22⟩,
    ⟨.cut 0 125, 1⟩,
    ⟨.cut 0 126, 25⟩,
    ⟨.cut 0 281, 4⟩,
    ⟨.cut 0 775, 4⟩,
    ⟨.cut 0 897, 6⟩,
    ⟨.cut 0 898, 6⟩,
    ⟨.cut 0 930, 1⟩,
    ⟨.cut 0 1926, 7⟩,
    ⟨.cut 0 2946, 2⟩,
    ⟨.cut 0 2952, 5⟩,
    ⟨.cut 0 10914, 10⟩,
    ⟨.cut 1 20544, 14⟩,
    ⟨.cut 0 26215, 11⟩,
    ⟨.cut 0 26222, 13⟩,
    ⟨.cut 0 30549, 10⟩,
    ⟨.cut 0 32085, 4⟩,
    ⟨.cut 0 32376, 11⟩,
    ⟨.cut 0 32720, 3⟩,
    ⟨.cut 2 32133, 42⟩
  ], [(1, -48), (2, -36), (3, -96), (4, -10), (6, -6), (7, -8), (9, -4), (11, -10), (16, -17), (19, -3), (25, -24), (27, -40), (41, -56), (130, -4), (133, -24), (136, -6), (141, 48), (145, 4), (147, 16)]⟩

theorem checked_44_heavy13_certificate : infeasibleOK 44 (.heavy 13) false cert_44_heavy13_certificate = true := by decide

def cert_44_heavy14_certificate : Dual :=
  ⟨84, [
    ⟨.cut 2 32133, 1⟩,
    ⟨.cut 2 28101, 1⟩,
    ⟨.heavy 14, 2⟩
  ], [(28, -58), (139, 4), (141, 4), (145, 4), (146, 4), (148, 4), (149, 2)]⟩

theorem checked_44_heavy14_certificate : infeasibleOK 44 (.heavy 14) false cert_44_heavy14_certificate = true := by decide

def cert_44_heavy15_certificate : Dual :=
  ⟨42, [
    ⟨.heavy 15, 1⟩
  ], [(29, -30), (139, 1), (140, 1), (141, 1), (142, 1), (143, 1), (144, 1), (145, 1), (146, 1), (147, 1), (148, 1), (149, 1)]⟩

theorem checked_44_heavy15_certificate : infeasibleOK 44 (.heavy 15) false cert_44_heavy15_certificate = true := by decide

def cert_46_balanced_certificate : Dual :=
  ⟨2327, [
    ⟨.cut 0 119, 70⟩,
    ⟨.cut 0 125, 45⟩,
    ⟨.cut 0 126, 65⟩,
    ⟨.cut 0 897, 5⟩,
    ⟨.cut 0 1799, 40⟩,
    ⟨.cut 0 1925, 20⟩,
    ⟨.cut 0 2946, 30⟩,
    ⟨.cut 0 2952, 20⟩,
    ⟨.cut 0 6425, 45⟩,
    ⟨.cut 0 6552, 15⟩,
    ⟨.cut 0 10794, 20⟩,
    ⟨.cut 0 10914, 40⟩,
    ⟨.cut 1 24640, 40⟩,
    ⟨.cut 0 30566, 20⟩,
    ⟨.cut 0 32120, 5⟩,
    ⟨.cut 0 32376, 45⟩,
    ⟨.cut 1 32704, 30⟩,
    ⟨.cut 2 32133, 120⟩,
    ⟨.light 15, 4⟩
  ], [(1, -200), (2, -200), (3, -360), (4, -20), (7, -40), (8, -15), (9, -15), (12, -20), (13, -10), (16, -40), (23, -15), (27, -148), (38, -80), (49, -160), (121, -5), (133, -60), (137, 60), (144, 160), (145, -40)]⟩

theorem checked_46_balanced_certificate : infeasibleOK 46 .balanced false cert_46_balanced_certificate = true := by decide

def cert_46_heavy7_certificate : Dual :=
  ⟨15607, [
    ⟨.cut 0 281, 155⟩,
    ⟨.cut 0 1925, 186⟩,
    ⟨.cut 0 2329, 42⟩,
    ⟨.cut 0 2602, 33⟩,
    ⟨.cut 0 2952, 197⟩,
    ⟨.cut 0 6545, 33⟩,
    ⟨.cut 0 6552, 33⟩,
    ⟨.cut 0 10914, 197⟩,
    ⟨.cut 0 10920, 111⟩,
    ⟨.cut 1 16448, 278⟩,
    ⟨.cut 1 24640, 10⟩,
    ⟨.cut 0 30549, 48⟩,
    ⟨.cut 0 30566, 124⟩,
    ⟨.cut 0 31868, 99⟩,
    ⟨.cut 0 32085, 81⟩,
    ⟨.cut 0 32120, 91⟩,
    ⟨.cut 0 32376, 288⟩,
    ⟨.cut 0 32641, 230⟩,
    ⟨.cut 0 32642, 350⟩,
    ⟨.cut 0 32648, 230⟩,
    ⟨.cut 1 32704, 387⟩,
    ⟨.cut 2 359, 810⟩
  ], [(1, -708), (2, -948), (3, -1620), (4, -47), (6, -110), (7, -197), (8, -172), (9, -33), (10, -66), (11, -33), (12, -75), (23, -124), (24, -4), (26, -91), (27, -656), (38, -100), (39, -16), (49, -1408), (132, -352), (133, -586), (137, -312), (139, -672), (141, -490), (142, 1334), (143, 642), (144, 798)]⟩

theorem checked_46_heavy7_certificate : infeasibleOK 46 (.heavy 7) false cert_46_heavy7_certificate = true := by decide

def cert_46_heavy11_certificate : Dual :=
  ⟨13624, [
    ⟨.cut 0 25, 4⟩,
    ⟨.cut 0 125, 160⟩,
    ⟨.cut 0 126, 542⟩,
    ⟨.cut 0 554, 15⟩,
    ⟨.cut 0 642, 200⟩,
    ⟨.cut 0 898, 158⟩,
    ⟨.cut 0 2690, 249⟩,
    ⟨.cut 0 2696, 98⟩,
    ⟨.cut 0 6425, 77⟩,
    ⟨.cut 0 6552, 135⟩,
    ⟨.cut 0 10794, 62⟩,
    ⟨.cut 1 17472, 288⟩,
    ⟨.cut 1 25664, 4⟩,
    ⟨.cut 0 30326, 277⟩,
    ⟨.cut 0 30566, 77⟩,
    ⟨.cut 0 30841, 384⟩,
    ⟨.cut 0 30842, 62⟩,
    ⟨.cut 0 32376, 154⟩,
    ⟨.cut 2 32133, 1148⟩
  ], [(1, -1008), (2, -892), (3, -1404), (4, -135), (8, -216), (12, -62), (15, -249), (16, -102), (23, -19), (27, -684), (38, -1568), (49, -408), (65, -76), (121, -373), (133, -350), (137, 12), (141, 492), (143, -472), (144, 816), (145, -192)]⟩

theorem checked_46_heavy11_certificate : infeasibleOK 46 (.heavy 11) false cert_46_heavy11_certificate = true := by decide

def cert_46_heavy13_certificate : Dual :=
  ⟨1547, [
    ⟨.cut 0 119, 39⟩,
    ⟨.cut 0 125, 4⟩,
    ⟨.cut 0 126, 65⟩,
    ⟨.cut 0 281, 7⟩,
    ⟨.cut 0 775, 14⟩,
    ⟨.cut 0 897, 1⟩,
    ⟨.cut 0 898, 13⟩,
    ⟨.cut 0 1926, 24⟩,
    ⟨.cut 0 2952, 14⟩,
    ⟨.cut 0 10914, 28⟩,
    ⟨.cut 1 20544, 30⟩,
    ⟨.cut 0 26215, 38⟩,
    ⟨.cut 0 26222, 18⟩,
    ⟨.cut 0 30549, 17⟩,
    ⟨.cut 0 32085, 14⟩,
    ⟨.cut 0 32376, 31⟩,
    ⟨.cut 1 32704, 6⟩,
    ⟨.cut 0 32720, 1⟩,
    ⟨.cut 2 32133, 108⟩,
    ⟨.cut 2 4666, 56⟩
  ], [(1, -112), (2, -108), (3, -216), (4, -31), (6, -3), (7, -21), (9, -14), (11, -11), (16, -1), (17, -30), (21, -18), (27, -96), (39, -116), (49, -4), (69, -16), (133, -58), (137, 124), (140, 28), (142, 4), (143, 8)]⟩

theorem checked_46_heavy13_certificate : infeasibleOK 46 (.heavy 13) false cert_46_heavy13_certificate = true := by decide

def cert_46_heavy14_certificate : Dual :=
  ⟨4226, [
    ⟨.cut 0 42, 34⟩,
    ⟨.cut 0 119, 45⟩,
    ⟨.cut 0 125, 130⟩,
    ⟨.cut 0 126, 95⟩,
    ⟨.cut 0 281, 5⟩,
    ⟨.cut 0 313, 27⟩,
    ⟨.cut 0 898, 31⟩,
    ⟨.cut 0 930, 28⟩,
    ⟨.cut 0 1925, 16⟩,
    ⟨.cut 0 2090, 16⟩,
    ⟨.cut 0 2946, 41⟩,
    ⟨.cut 0 2952, 68⟩,
    ⟨.cut 0 21847, 46⟩,
    ⟨.cut 0 21853, 4⟩,
    ⟨.cut 1 24640, 82⟩,
    ⟨.cut 0 30326, 39⟩,
    ⟨.cut 0 30549, 16⟩,
    ⟨.cut 0 30566, 66⟩,
    ⟨.cut 0 32120, 64⟩,
    ⟨.cut 0 32376, 80⟩,
    ⟨.cut 0 32720, 5⟩,
    ⟨.cut 2 32133, 320⟩
  ], [(1, -164), (2, -196), (3, -540), (4, -69), (7, -32), (8, -26), (12, -16), (13, -20), (14, -73), (16, -105), (19, -21), (23, -50), (26, -32), (27, -180), (38, -496), (49, -420), (69, -84), (121, -74), (133, -50), (137, 140), (142, 180)]⟩

theorem checked_46_heavy14_certificate : infeasibleOK 46 (.heavy 14) false cert_46_heavy14_certificate = true := by decide

def cert_46_heavy15_certificate : Dual :=
  ⟨7516, [
    ⟨.cut 0 119, 196⟩,
    ⟨.cut 0 125, 155⟩,
    ⟨.cut 0 126, 189⟩,
    ⟨.cut 0 313, 44⟩,
    ⟨.cut 0 554, 20⟩,
    ⟨.cut 0 897, 26⟩,
    ⟨.cut 0 930, 34⟩,
    ⟨.cut 0 1925, 28⟩,
    ⟨.cut 0 2329, 34⟩,
    ⟨.cut 0 2945, 11⟩,
    ⟨.cut 0 2946, 141⟩,
    ⟨.cut 0 2952, 74⟩,
    ⟨.cut 0 6425, 30⟩,
    ⟨.cut 0 10794, 10⟩,
    ⟨.cut 0 10914, 44⟩,
    ⟨.cut 1 16448, 14⟩,
    ⟨.cut 1 24640, 124⟩,
    ⟨.cut 0 30326, 20⟩,
    ⟨.cut 0 30549, 20⟩,
    ⟨.cut 0 30566, 88⟩,
    ⟨.cut 0 32120, 78⟩,
    ⟨.cut 0 32376, 196⟩,
    ⟨.cut 1 32704, 42⟩,
    ⟨.cut 2 32133, 540⟩
  ], [(1, -336), (2, -332), (3, -1080), (4, -58), (7, -78), (8, -116), (12, -44), (13, -10), (14, -60), (16, -182), (23, -48), (24, -20), (26, -78), (27, -336), (38, -632), (49, -880), (51, -64), (121, -110), (132, -38), (133, -68), (137, 220), (144, 444), (145, -124)]⟩

theorem checked_46_heavy15_certificate : infeasibleOK 46 (.heavy 15) false cert_46_heavy15_certificate = true := by decide

def cert_48_balanced_certificate : Dual :=
  ⟨2707, [
    ⟨.cut 0 119, 70⟩,
    ⟨.cut 0 125, 70⟩,
    ⟨.cut 0 126, 70⟩,
    ⟨.cut 0 1799, 70⟩,
    ⟨.cut 0 1925, 70⟩,
    ⟨.cut 0 1926, 70⟩,
    ⟨.cut 0 6425, 70⟩,
    ⟨.cut 0 6545, 70⟩,
    ⟨.cut 0 6552, 70⟩,
    ⟨.cut 0 10794, 70⟩,
    ⟨.cut 0 10914, 70⟩,
    ⟨.cut 0 10920, 70⟩,
    ⟨.cut 1 29760, 95⟩,
    ⟨.cut 0 30037, 20⟩,
    ⟨.cut 0 30310, 20⟩,
    ⟨.cut 0 31864, 20⟩,
    ⟨.cut 0 32704, 20⟩,
    ⟨.light 15, 14⟩
  ], [(7, -45), (9, -45), (11, -45), (12, -45), (14, -45), (15, -45), (30, -298), (131, -210), (132, -210), (133, -210), (140, -210), (145, 40), (147, 40), (148, 40), (150, 40), (151, 40), (152, 40), (153, -30)]⟩

theorem checked_48_balanced_certificate : infeasibleOK 48 .balanced false cert_48_balanced_certificate = true := by decide

def cert_48_heavy7_certificate : Dual :=
  ⟨9133, [
    ⟨.cut 0 775, 71⟩,
    ⟨.cut 0 1925, 98⟩,
    ⟨.cut 0 1926, 66⟩,
    ⟨.cut 0 2329, 80⟩,
    ⟨.cut 0 2440, 75⟩,
    ⟨.cut 0 2602, 5⟩,
    ⟨.cut 0 2952, 45⟩,
    ⟨.cut 0 6552, 142⟩,
    ⟨.cut 0 10914, 151⟩,
    ⟨.cut 0 10920, 13⟩,
    ⟨.cut 1 16448, 396⟩,
    ⟨.cut 0 30069, 151⟩,
    ⟨.cut 0 30326, 67⟩,
    ⟨.cut 0 30549, 53⟩,
    ⟨.cut 0 30566, 63⟩,
    ⟨.cut 0 31868, 129⟩,
    ⟨.cut 0 32085, 129⟩,
    ⟨.cut 0 32376, 138⟩,
    ⟨.cut 0 32641, 262⟩,
    ⟨.cut 0 32642, 143⟩,
    ⟨.cut 0 32648, 151⟩,
    ⟨.cut 1 32704, 356⟩,
    ⟨.cut 2 359, 278⟩,
    ⟨.cut 2 634, 278⟩
  ], [(6, -9), (7, -151), (9, -76), (12, -85), (23, -129), (24, -120), (30, -608), (42, -212), (131, -538), (132, -560), (133, -556), (139, -151), (140, -560), (142, -58), (145, -292), (149, -280), (150, 740), (151, 484), (152, 184)]⟩

theorem checked_48_heavy7_certificate : infeasibleOK 48 (.heavy 7) false cert_48_heavy7_certificate = true := by decide

def cert_48_heavy11_zero_h : Dual :=
  ⟨20, [
    ⟨.cut 0 25, 5⟩,
    ⟨.cut 0 2106, 5⟩,
    ⟨.cut 0 30841, 5⟩,
    ⟨.cut 0 30968, 5⟩
  ], [(2, -20), (18, -5), (23, -5), (30, -4), (41, -20), (45, -20), (143, 12), (144, -8), (145, -28), (146, 32), (147, 32), (148, 12), (149, -8), (150, -28), (151, -28), (152, 12), (153, -28)]⟩

theorem checked_48_heavy11_zero_h : zeroBoundOK 48 (.heavy 11) cert_48_heavy11_zero_h (.coord (.size 15)) (-1) = true := by decide

def cert_48_heavy11_physical_exclusion : Dual :=
  ⟨39572, [
    ⟨.cut 0 119, 955⟩,
    ⟨.cut 0 126, 435⟩,
    ⟨.cut 0 135, 16⟩,
    ⟨.cut 0 387, 16⟩,
    ⟨.cut 0 643, 16⟩,
    ⟨.cut 0 1287, 429⟩,
    ⟨.cut 0 1921, 283⟩,
    ⟨.cut 0 1922, 383⟩,
    ⟨.cut 0 6425, 52⟩,
    ⟨.cut 0 6545, 955⟩,
    ⟨.cut 0 6552, 383⟩,
    ⟨.cut 0 10794, 383⟩,
    ⟨.cut 0 10914, 955⟩,
    ⟨.cut 0 10920, 52⟩,
    ⟨.cut 0 18054, 429⟩,
    ⟨.cut 0 21831, 237⟩,
    ⟨.cut 0 21845, 134⟩,
    ⟨.cut 0 26214, 134⟩,
    ⟨.cut 0 26246, 237⟩,
    ⟨.cut 1 29760, 718⟩,
    ⟨.cut 0 30840, 228⟩,
    ⟨.cut 0 30841, 289⟩,
    ⟨.cut 0 30842, 289⟩,
    ⟨.cut 0 30968, 289⟩,
    ⟨.cut 0 32640, 134⟩
  ], [(7, -335), (11, -335), (15, -335), (20, -32), (22, -32), (27, -46), (30, -2304), (123, -32), (131, -2144), (132, -2190), (133, -2144), (140, -2144), (143, 816), (144, 3880), (147, 2548), (148, 2548), (149, 2348), (152, 2548), (155, -4380)]⟩

theorem checked_48_heavy11_physical_exclusion : infeasibleOK 48 (.heavy 11) true cert_48_heavy11_physical_exclusion = true := by decide

def cert_48_heavy13_zero_h : Dual :=
  ⟨10, [
    ⟨.cut 0 554, 5⟩,
    ⟨.cut 1 20480, 5⟩,
    ⟨.cut 0 26342, 5⟩
  ], [(0, -10), (21, -5), (29, -5), (30, -2), (58, -20), (59, -20), (69, -20), (72, -20), (90, -20), (91, -20), (97, -20), (106, -20), (107, -20), (109, -20), (143, -4), (144, 6), (145, -4), (146, 6), (147, -4), (148, 6), (149, 6), (150, -4), (151, 6), (152, -14), (153, -14)]⟩

theorem checked_48_heavy13_zero_h : zeroBoundOK 48 (.heavy 13) cert_48_heavy13_zero_h (.coord (.size 15)) (-1) = true := by decide

def cert_48_heavy13_physical_exclusion : Dual :=
  ⟨39572, [
    ⟨.cut 0 119, 435⟩,
    ⟨.cut 0 125, 955⟩,
    ⟨.cut 0 153, 16⟩,
    ⟨.cut 0 393, 16⟩,
    ⟨.cut 0 1925, 955⟩,
    ⟨.cut 0 1926, 435⟩,
    ⟨.cut 0 2185, 16⟩,
    ⟨.cut 0 4497, 429⟩,
    ⟨.cut 0 6169, 46⟩,
    ⟨.cut 0 6296, 383⟩,
    ⟨.cut 0 6529, 237⟩,
    ⟨.cut 0 10794, 52⟩,
    ⟨.cut 0 10914, 383⟩,
    ⟨.cut 0 10920, 955⟩,
    ⟨.cut 0 20945, 146⟩,
    ⟨.cut 0 21845, 134⟩,
    ⟨.cut 0 21969, 91⟩,
    ⟨.cut 0 22920, 283⟩,
    ⟨.cut 0 23937, 146⟩,
    ⟨.cut 0 26214, 228⟩,
    ⟨.cut 0 26215, 289⟩,
    ⟨.cut 0 26222, 289⟩,
    ⟨.cut 0 26342, 289⟩,
    ⟨.cut 1 29760, 718⟩,
    ⟨.cut 0 30745, 237⟩,
    ⟨.cut 0 30840, 134⟩,
    ⟨.cut 0 32640, 134⟩
  ], [(11, -335), (12, -335), (14, -335), (17, -32), (18, -32), (21, -32), (28, -46), (30, -2304), (131, -2190), (132, -2144), (133, -2144), (140, -2144), (143, 2348), (145, 2548), (146, 816), (148, 2548), (149, 3880), (151, 2548), (155, -4380)]⟩

theorem checked_48_heavy13_physical_exclusion : infeasibleOK 48 (.heavy 13) true cert_48_heavy13_physical_exclusion = true := by decide

def cert_48_heavy14_zero_h : Dual :=
  ⟨10, [
    ⟨.cut 0 23, 5⟩,
    ⟨.cut 0 21853, 5⟩
  ], [(0, -10), (30, -2), (52, -20), (139, -5), (143, 16), (144, 6), (145, 16), (146, 6), (147, 16), (148, -14), (149, -14), (150, -4), (151, -14), (152, -14), (153, -14)]⟩

theorem checked_48_heavy14_zero_h : zeroBoundOK 48 (.heavy 14) cert_48_heavy14_zero_h (.coord (.size 15)) (-1) = true := by decide

def cert_48_heavy14_physical_exclusion : Dual :=
  ⟨1916, [
    ⟨.cut 0 119, 19⟩,
    ⟨.cut 0 125, 2⟩,
    ⟨.cut 0 126, 47⟩,
    ⟨.cut 0 650, 2⟩,
    ⟨.cut 0 1799, 21⟩,
    ⟨.cut 0 1926, 45⟩,
    ⟨.cut 0 6425, 19⟩,
    ⟨.cut 0 6545, 2⟩,
    ⟨.cut 0 6552, 47⟩,
    ⟨.cut 0 8746, 32⟩,
    ⟨.cut 0 10882, 21⟩,
    ⟨.cut 0 21845, 10⟩,
    ⟨.cut 0 21847, 13⟩,
    ⟨.cut 0 21853, 15⟩,
    ⟨.cut 0 21973, 15⟩,
    ⟨.cut 0 26214, 6⟩,
    ⟨.cut 0 26666, 4⟩,
    ⟨.cut 0 26730, 13⟩,
    ⟨.cut 0 26792, 15⟩,
    ⟨.cut 1 29760, 34⟩,
    ⟨.cut 0 30762, 2⟩,
    ⟨.cut 0 30840, 6⟩,
    ⟨.cut 0 32386, 11⟩,
    ⟨.cut 0 32640, 6⟩
  ], [(9, -17), (13, -2), (14, -15), (15, -15), (16, -2), (19, -2), (29, -2), (30, -112), (131, -104), (132, -104), (133, -104), (140, -106), (144, 184), (145, 124), (146, 116), (147, 124), (149, 40), (150, 124), (155, -212)]⟩

theorem checked_48_heavy14_physical_exclusion : infeasibleOK 48 (.heavy 14) true cert_48_heavy14_physical_exclusion = true := by decide

def cert_48_heavy15_zero_triples : Dual :=
  ⟨8, [
    ⟨.cut 0 119, 2⟩,
    ⟨.cut 0 125, 2⟩,
    ⟨.cut 0 1799, 2⟩,
    ⟨.cut 0 1926, 2⟩,
    ⟨.cut 0 2952, 1⟩,
    ⟨.cut 0 6425, 2⟩,
    ⟨.cut 0 6545, 1⟩,
    ⟨.cut 0 6552, 1⟩,
    ⟨.cut 0 10914, 1⟩,
    ⟨.cut 0 10920, 3⟩,
    ⟨.cut 1 21568, 3⟩,
    ⟨.cut 1 29760, 1⟩,
    ⟨.cut 0 32376, 1⟩
  ], [(0, -4), (2, -4), (7, -2), (10, -1), (11, -2), (14, -3), (15, -1), (18, -2), (26, -1), (27, -3), (28, -1), (30, -2), (45, -8), (46, -8), (47, -4), (48, 4), (50, -4), (52, -12), (58, -4), (59, -8), (60, -4), (62, -4), (64, 4), (68, -8), (69, -16), (70, -8), (71, -4), (73, 4), (75, -4), (80, -4), (82, -12), (83, -8), (85, -8), (87, -24), (89, -8), (90, -8), (91, -16), (92, -8), (93, -16), (94, -16), (95, -4), (96, -16), (97, -12), (98, -16), (104, 4), (105, -8), (107, -16), (108, -8), (109, -4), (110, -8), (111, -16), (139, -3), (143, 6), (144, -2), (145, 2), (146, 10), (147, 10), (148, -6), (149, -6), (150, -10), (151, -2), (152, 2), (153, -12)]⟩

theorem checked_48_heavy15_zero_triples : zeroBoundOK 48 (.heavy 15) cert_48_heavy15_zero_triples .tripleSize (-1) = true := by decide

def chamberCases : List (Nat × Chamber) := [
  (41, .balanced),
  (41, (.heavy 7)),
  (41, (.heavy 11)),
  (41, (.heavy 13)),
  (41, (.heavy 14)),
  (41, (.heavy 15)),
  (44, .balanced),
  (44, (.heavy 7)),
  (44, (.heavy 11)),
  (44, (.heavy 13)),
  (44, (.heavy 14)),
  (44, (.heavy 15)),
  (46, .balanced),
  (46, (.heavy 7)),
  (46, (.heavy 11)),
  (46, (.heavy 13)),
  (46, (.heavy 14)),
  (46, (.heavy 15)),
  (48, .balanced),
  (48, (.heavy 7)),
  (48, (.heavy 11)),
  (48, (.heavy 13)),
  (48, (.heavy 14)),
  (48, (.heavy 15))
]

def allChambers : List Chamber := [.balanced, .heavy 7, .heavy 11, .heavy 13, .heavy 14, .heavy 15]
theorem exact_chamber_coverage : chamberCases = ([41,44,46,48].flatMap fun leaf => allChambers.map fun ch => (leaf,ch)) := by decide
theorem exact_variable_count : vars.length=135 := by decide
theorem exact_normalized_equation_count : normalizedEquations.length=11 := by decide

#print axioms checked_41_balanced_certificate
#print axioms checked_41_heavy7_zero_h
#print axioms checked_41_heavy7_physical_exclusion
#print axioms checked_41_heavy11_certificate
#print axioms checked_41_heavy13_certificate
#print axioms checked_41_heavy14_certificate
#print axioms checked_41_heavy15_certificate
#print axioms checked_44_balanced_certificate
#print axioms checked_44_heavy7_certificate
#print axioms checked_44_heavy11_certificate
#print axioms checked_44_heavy13_certificate
#print axioms checked_44_heavy14_certificate
#print axioms checked_44_heavy15_certificate
#print axioms checked_46_balanced_certificate
#print axioms checked_46_heavy7_certificate
#print axioms checked_46_heavy11_certificate
#print axioms checked_46_heavy13_certificate
#print axioms checked_46_heavy14_certificate
#print axioms checked_46_heavy15_certificate
#print axioms checked_48_balanced_certificate
#print axioms checked_48_heavy7_certificate
#print axioms checked_48_heavy11_zero_h
#print axioms checked_48_heavy11_physical_exclusion
#print axioms checked_48_heavy13_zero_h
#print axioms checked_48_heavy13_physical_exclusion
#print axioms checked_48_heavy14_zero_h
#print axioms checked_48_heavy14_physical_exclusion
#print axioms checked_48_heavy15_zero_triples
#print axioms exact_chamber_coverage
#print axioms exact_variable_count
#print axioms exact_normalized_equation_count
end CheegerAllOrder120
