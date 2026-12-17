import Lean

open Lean

def rows : List (Prod Int Int) :=
  [(350000, 1), (-1, -750000), (-116663, 249998),
   (-116669, 250003), (-116667, 249998)]

def u : List Int := rows.map Prod.fst
def v : List Int := rows.map Prod.snd

def posPart (z : Int) : Nat := if z > 0 then z.toNat else 0
def weight (xs : List Int) : Nat := xs.foldl (fun n z => n + posPart z) 0

def ray (a b : Int) : List Int := rows.map (fun r => a * r.1 + b * r.2)

def pairMinors : List (Prod Int Int) -> List Int
  | [] => []
  | (a,b)::tail => tail.map (fun (c,d) => a*d-b*c) ++ pairMinors tail

def gcdList (xs : List Nat) : Nat := xs.foldl Nat.gcd 0
def saturationGcd : Nat := gcdList ((pairMinors rows).map Int.natAbs)

/--
The first two rows give r1 = 350000*a+b and r2 = -a-750000*b.
For any active zero-sum ray, |r1|,|r2| <= H. Cramer's rule with
N=350000*750000-1 gives |a|*N <= H*(750000+1) and
|b|*N <= H*(350000+1). The two numeric inequalities below force
|a| <= 2 and |b| <= 1, so the following coefficient rectangle is exhaustive.
-/
def aCandidates : List Int := (List.range 5).map (fun n => (Int.ofNat n) - 2)
def bCandidates : List Int := [0, 1]
def candidatePairs : List (Prod Int Int) :=
  aCandidates.flatMap (fun a => bCandidates.map (fun b => (a,b)))
def primitive (a b : Int) : Bool := Nat.gcd a.natAbs b.natAbs == 1
def representative (a b : Int) : Bool := b > 0 || (b == 0 && a > 0)
def activePairs : List (Prod Int Int) :=
  candidatePairs.filter (fun p => primitive p.1 p.2 && representative p.1 p.2 && weight (ray p.1 p.2) <= 1000000)

def noDupNat : List Nat -> Bool
  | [] => true
  | x::xs => !(xs.contains x) && noDupNat xs

def rowValues (r : Prod Int Int) : List Int := activePairs.map (fun p => p.1*r.1+p.2*r.2)
def genericRow (r : Prod Int Int) : Bool :=
  (rowValues r).all (fun z => z != 0) && noDupNat ((rowValues r).map Int.natAbs)
def genericRows : Bool := rows.all genericRow

def cornerVector (r : List Int) (anchor : Nat) : List Nat :=
  r.map (fun x =>
    let y := if r.getD anchor 0 > 0 then -x else x
    if y > 0 then y.toNat else 0)

def leList : List Nat -> List Nat -> Bool
  | [], [] => true
  | x::xs, y::ys => x <= y && leList xs ys
  | _, _ => false

def dominates (anchor : Nat) (p q : Prod Int Int) : Bool :=
  leList (cornerVector (ray q.1 q.2) anchor) (cornerVector (ray p.1 p.2) anchor)

def isMinimum (anchor : Nat) (p : Prod Int Int) : Bool :=
  !(activePairs.any (fun q => q != p && dominates anchor p q))
def minima (anchor : Nat) : List (Prod Int Int) := activePairs.filter (isMinimum anchor)
def allAnchorMinima : Bool := (List.range 5).all (fun i => minima i == [(0,1),(1,0)])

def weights : List Nat := activePairs.map (fun p => weight (ray p.1 p.2))
def zeroColumnSums : Bool := u.sum == 0 && v.sum == 0

def H : Nat := 1000000
def N : Nat := 350000 * 750000 - 1

def firstCoordinate (a b : Int) : Int := 350000 * a + b
def secondCoordinate (a b : Int) : Int := -a - 750000 * b

theorem cramer_a_identity (a b : Int) :
    750000 * firstCoordinate a b + secondCoordinate a b = (Int.ofNat N) * a := by
  simp [firstCoordinate, secondCoordinate, N]
  omega

theorem cramer_b_identity (a b : Int) :
    350000 * secondCoordinate a b + firstCoordinate a b = -(Int.ofNat N) * b := by
  simp [firstCoordinate, secondCoordinate, N]
  omega

theorem cramer_a_numeric_bound : 3 * N > H * 750001 := by decide
theorem cramer_b_numeric_bound : 2 * N > H * 350001 := by decide

theorem columns_are_zero : zeroColumnSums = true := by decide
theorem lattice_is_saturated : saturationGcd = 1 := by decide
theorem exact_active_sign_classes : activePairs = [(0,1),(1,0),(1,1),(2,1)] := by decide
theorem active_weights : weights = [750000,350000,750001,750002] := by decide
theorem active_rays_are_generic : genericRows = true := by decide
theorem two_minima_in_every_anchor : allAnchorMinima = true := by decide

def sumMediantWeight : Nat := weight (ray 1 1)
def differenceMediantWeight : Nat := weight (ray (-1) 1)
theorem sum_mediant_active : sumMediantWeight = 750001 := by decide
theorem difference_mediant_inactive : differenceMediantWeight = 1099998 := by decide

#print axioms columns_are_zero
#print axioms lattice_is_saturated
#print axioms exact_active_sign_classes
#print axioms active_rays_are_generic
#print axioms two_minima_in_every_anchor
