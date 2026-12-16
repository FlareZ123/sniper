import Lean

/-! Finite signed-square checks for the two-interval rotation witness.
A pair (a,b) represents (a+b*sqrt 2)/6. The real interpretation,
unique ergodicity and substitution-incidence arguments are in prose. -/
namespace RotationGapRank
abbrev Q2 := Int × Int
abbrev Interval := Q2 × Q2

def add (x y : Q2) : Q2 := (x.1+y.1, x.2+y.2)
def sub (x y : Q2) : Q2 := (x.1-y.1, x.2-y.2)
def pos (x : Q2) : Bool :=
  if x.1 ≥ 0 then
    if x.2 ≥ 0 then x.1 > 0 || x.2 > 0
    else x.1*x.1 > 2*x.2*x.2
  else if x.2 ≤ 0 then false else 2*x.2*x.2 > x.1*x.1

def lt (x y : Q2) : Bool := pos (sub y x)
def le (x y : Q2) : Bool := !(lt y x)
def shift (x : Q2) (n k : Int) : Q2 := (x.1-6*k,x.2+6*n)
def J : List Interval := [((1,0),(3,0)),((4,0),(5,0))]
def ks : List Int := (List.range 17).map (fun (n : Nat) => (Int.ofNat n)-8)
def inside (x : Q2) : Bool := J.any (fun ab => lt ab.1 x && lt x ab.2)
def hit (x : Q2) (n : Int) : Bool := ks.any (fun k => inside (shift x n k))
def splitOK (e : Q2) (a b : Nat) : Bool :=
  hit e (-(a : Int)) && hit e (b : Int) &&
  (List.range (a-1)).all (fun n => !hit e (-((n+1 : Nat) : Int))) &&
  (List.range (b-1)).all (fun n => !hit e ((n+1 : Nat) : Int))

theorem singletonSplits :
  splitOK (1,0) 1 3 = true ∧ splitOK (3,0) 2 2 = true ∧
  splitOK (4,0) 1 2 = true ∧ splitOK (5,0) 1 1 = true := by decide

def returnAtoms : List (Interval × Nat) :=
  [(((1,0),(10,-6)),3), (((10,-6),(11,-6)),1),
   (((11,-6),(3,0)),2), (((4,0),(21,-12)),2),
   (((21,-12),(13,-6)),4), (((13,-6),(5,0)),1)]
def intersects (a b : Q2) (w : Interval) : Bool := lt a w.2 && lt w.1 b
def noHit (w : Interval) (n : Nat) : Bool :=
  ks.all (fun k => J.all (fun v => !intersects (shift w.1 n k) (shift w.2 n k) v))
def fullHit (w : Interval) (n : Nat) : Bool :=
  ks.any (fun k => J.any (fun v => le v.1 (shift w.1 n k) && le (shift w.2 n k) v.2))
def atomOK (w : Interval) (n : Nat) : Bool :=
  lt w.1 w.2 && fullHit w n && (List.range (n-1)).all (fun j => noHit w (j+1))

theorem fullReturns : returnAtoms.all (fun w => atomOK w.1 w.2) = true := by decide

theorem completePartition :
  lt (1,0) (10,-6) = true ∧ lt (10,-6) (11,-6) = true ∧
  lt (11,-6) (3,0) = true ∧ lt (4,0) (21,-12) = true ∧
  lt (21,-12) (13,-6) = true ∧ lt (13,-6) (5,0) = true := by decide

def mass (n : Nat) : Q2 := returnAtoms.foldl (fun x w => if w.2 == n then add x (sub w.1.2 w.1.1) else x) (0,0)
theorem exactMasses : mass 1 = (-7,6) ∧ mass 2 = (9,-6) ∧ mass 3 = (9,-6) ∧ mass 4 = (-8,6) := by decide

theorem rankOne (a b c d : Rat) (h2 : b = 2*a) (h3 : c = a+b) (h4 : d = a+c) :
    (a,b,c,d) = (a,2*a,3*a,4*a) := by
  have hc : c = 3*a := by grind
  have hd : d = 4*a := by grind
  rw [h2,hc,hd]

#print axioms singletonSplits
#print axioms fullReturns
#print axioms completePartition
#print axioms exactMasses
#print axioms rankOne
end RotationGapRank
