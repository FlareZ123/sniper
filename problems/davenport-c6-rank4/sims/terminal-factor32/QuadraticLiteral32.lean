import QuadraticCore32

namespace Davenport32

-- Base-five encoded exponents. Each digit is one coordinate exponent.
def f (n : Nat) : F := ⟨n%5, Nat.mod_lt _ (by decide)⟩
def pow5 (j : Nat) : Nat := 5^j
def digit (m j : Nat) : Nat := m / pow5 j % 5

def fpow (a : F) : Nat → F
  | 0 => 1
  | n+1 => a * fpow a n

def invFact : Nat → F
  | 0 => 1
  | 1 => 1
  | 2 => 3
  | 3 => 1
  | _ => 4

-- Sparse truncated polynomial arithmetic. Terms with any exponent >=5 vanish.
abbrev Poly := List (Nat × F)

def insertTerm (m : Nat) (c : F) : Poly → Poly
  | [] => if c=0 then [] else [(m,c)]
  | (n,d)::ps =>
    if c=0 then (n,d)::ps
    else if m=n then if c+d=0 then ps else (m,c+d)::ps
    else if m<n then (m,c)::(n,d)::ps
    else (n,d)::insertTerm m c ps

def padd (p q : Poly) : Poly := q.foldl (fun a (m,c) => insertTerm m c a) p

def pscale (c : F) (p : Poly) : Poly :=
  if c=0 then [] else p.map (fun (m,d) => (m,c*d))

def noCarry (m n : Nat) : Bool :=
  (List.range 4).all (fun j => digit m j + digit n j < 5)

def pmul (p q : Poly) : Poly :=
  p.foldl (fun a (m,c) => q.foldl (fun b (n,d) =>
    if noCarry m n then insertTerm (m+n) (c*d) b else b) a) []

def ppow (p : Poly) : Nat → Poly
  | 0 => [(0,1)]
  | n+1 => pmul p (ppow p n)

def coeff (p : Poly) (m : Nat) : F :=
  p.foldl (fun c (n,d) => if m=n then c+d else c) 0

def lin3 (u : Nat) : Poly :=
  (List.range 3).foldl (fun p j => insertTerm (pow5 j) (f (digit u j)) p) []

def tShift (r : Nat) (p : Poly) : Poly :=
  pmul [(125*r,1)] p

structure LiftGroup where
  u : Nat
  n : Nat
  e1 : F
  e2 : F
  deriving Repr, DecidableEq

-- The exact formal group polynomial below omits the terms with r=3,4.
def groupLow (g : LiftGroup) : Poly :=
  let L := lin3 g.u
  let p := ppow L g.n
  let p := if g.n≥1 then padd p (pscale g.e1 (tShift 1 (ppow L (g.n-1)))) else p
  if g.n≥2 then padd p (pscale g.e2 (tShift 2 (ppow L (g.n-2)))) else p

-- Coefficient polynomial of the variable e_r (r=3 or 4).
def groupHigh (g : LiftGroup) (r : Nat) : Poly :=
  if r≤g.n then tShift r (ppow (lin3 g.u) (g.n-r)) else []

-- Unknown high coefficient columns are (group index, r), in that order.
def highKeys (gs : List LiftGroup) : List (Nat × Nat) :=
  (gs.zipIdx.filterMap (fun (g,i) => if g.n≥3 then some (i,3) else none)) ++
  (gs.zipIdx.filterMap (fun (g,i) => if g.n≥4 then some (i,4) else none))

def product (gs : List LiftGroup) (key : Option (Nat × Nat)) : Poly :=
  gs.zipIdx.foldl (fun p (g,i) =>
    pmul p (match key with
      | some (j,r) => if i=j then groupHigh g r else groupLow g
      | none => groupLow g)) [(0,1)]

-- Compute covariance directly from the counts and first two coefficients.
def covariance (gs : List LiftGroup) : Poly :=
  gs.foldl (fun p g =>
    let L := lin3 g.u
    let a := pscale (f g.n) (pmul L L)
    let b := pscale (2*g.e1) (tShift 1 L)
    let c : Poly := [(250,g.e1*g.e1-2*g.e2)]
    padd (padd (padd p a) b) c) []

def centered (ys : List Nat) (mask : Nat) : List F :=
  (List.range 4).map (fun j => ys.zipIdx.foldl (fun a (y,g) =>
    a + (if mask.testBit g then 2 else 3) * f (digit y j)) 0)

def qValue (p M : Poly) (z : List F) : F :=
  let top := p.foldl (fun a (m,c) =>
    a + c * (List.range 4).foldl (fun d j =>
      let b := 4-digit m j
      d * fpow (z[j]?.getD 0) b * invFact b) 1) 0
  let pm := pmul p M
  top + 4 * (List.range 4).foldl (fun a j =>
    a + (z[j]?.getD 0) * coeff pm (624-pow5 j)) 0

def maskRhs (m : Nat) : F := if m=0 then 1 else if m=4095 then 4 else 0

def binaryZero (m : Nat) : Bool :=
  m<4096 && (List.range 12).foldl (fun a g => if m.testBit g then a ^^^ (g+4) else a) 0 == 0

structure Branch where
  id : Nat
  y : List Nat
  groups : List LiftGroup
  m2 : F
  masks : List Nat
  deriving Repr, DecidableEq

def literalRows (b : Branch) : List Row :=
  let P0 := product b.groups none
  let cols := (highKeys b.groups).map (fun k => product b.groups (some k))
  let M := covariance b.groups
  b.masks.map (fun m =>
    let z := centered b.y m
    ⟨cols.map (fun p => qValue p M z), maskRhs m-qValue P0 M z⟩)

def wellFormed (b : Branch) : Bool :=
  b.y.length == 12 && b.y.all (· < 625) &&
  b.groups.all (fun g => g.u<125 && 0<g.n && g.n≤8 && (g.n≥2 || g.e2==0)) &&
  (b.groups.map (·.n)).sum == 13 &&
  (b.groups.map (fun g => g.n-4)).sum ≤ 4 &&
  (List.range 3).all (fun j =>
    b.groups.foldl (fun a g => a+f g.n*f (digit g.u j)) 0 +
      b.y.foldl (fun a y => a+f (digit y j)) 0 == 0) &&
  b.groups.foldl (fun a g => a+g.e1) 0 +
      b.y.foldl (fun a y => a+f (digit y 3)) 0 == 0 &&
  b.groups.foldl (fun a g => a+g.e1*g.e1-2*g.e2) 0 == b.m2 &&
  b.masks.all binaryZero

def checkBranch (b : Branch) : Bool :=
  wellFormed b && impossible (highKeys b.groups).length (literalRows b)

-- This is the literal affine high-coefficient system in the paper.
-- It is generated from singleton labels, quotient counts and e1,e2, not from
-- C++ echelon rows or externally supplied coefficients.
theorem rejectBranch (b : Branch) (h : checkBranch b = true) :
    ¬ ∃ xs : List F, xs.length = (highKeys b.groups).length ∧
      ∀ r ∈ literalRows b, Holds r xs := by
  have hi := (Bool.and_eq_true_iff.mp h).2
  exact noSolutionOfImpossible _ _ hi

end Davenport32

#print axioms Davenport32.rejectBranch
