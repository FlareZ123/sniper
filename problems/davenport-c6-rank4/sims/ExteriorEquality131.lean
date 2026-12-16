import Std.Tactic

-- The binary profiles below are independent of p and the masses.
def bitDot (g w : Nat) : Bool := ((List.range 4).countP (fun i => (g.testBit i && w.testBit i))) % 2 == 1

def gap (gs : List Nat) (ds : List Int) (w : Nat) : Int :=
  ((gs.zip ds).filter (fun x => bitDot x.1 w)).foldl (fun s x => s + 1 - 2*x.2) 0

def gaps (gs : List Nat) (ds : List Int) : List Int :=
  (List.range 16).map (gap gs ds)

def unmarkedTriple : List Nat := [5,6,7,9,10,11,13,14,15]

theorem interiorTripleProfile : gaps unmarkedTriple [0,0,0,0,0,0,1,1,1] =
  [0,2,2,2,0,2,2,2,0,2,2,2,6,0,0,0] := by decide

theorem exteriorBaseline : gaps [4,8,12] [0,0,0] =
  [0,0,0,0,2,2,2,2,2,2,2,2,2,2,2,2] := by decide

theorem exteriorSwap : gaps [4,8,12] [1,0,-1] =
  [0,0,0,0,2,2,2,2,4,4,4,4,0,0,0,0] := by decide

theorem exteriorDouble : gaps [4,8,12] [2,-1,-1] =
  [0,0,0,0,0,0,0,0,6,6,6,6,0,0,0,0] := by decide

def rowGs : List Nat := List.range' 4 12

def rowDeficit (i : Nat) : List Int :=
  (List.range 12).map (fun j => if j == i then -1 else if j >= 8 then 1 else 0)

theorem rowDeficitGaps : (List.range 4).all (fun i =>
  let g := gaps rowGs (rowDeficit i)
  (g.all (fun a => a >= 0)) && ((List.range 16).filter (fun w => g[w]! == 0) == [0,8])) = true := by decide

-- Polynomial identities over the integers, hence universal commutative-ring identities.
theorem weightedEq (a b c s x y z : Int) :
  a*((b+c-a)*s+b*y+c*z-(b+c)*x) +
  b*((a+c-b)*s+a*x+c*z-(a+c)*y) +
  c*((a+b-c)*s+a*x+b*y-(a+b)*z) =
  -s*((a+b+c)^2 - 4*(a*b+a*c+b*c)) := by grind

theorem cubicMoment (a b c : Int) :
  4*(a^3+b^3+c^3) - (a+b+c)^3 - 12*a*b*c =
  3*(a+b+c)*((a+b+c)^2-4*(a*b+a*c+b*c)) := by grind

theorem quarticMoment (a b c : Int) :
  8*(a^4+b^4+c^4) - (a+b+c)^4 - 32*(a+b+c)*a*b*c =
  ((a+b+c)^2-4*(a*b+a*c+b*c)) * (7*(a+b+c)^2-4*(a*b+a*c+b*c)) := by grind

#print axioms interiorTripleProfile
#print axioms exteriorBaseline
#print axioms exteriorSwap
#print axioms exteriorDouble
#print axioms rowDeficitGaps
#print axioms weightedEq
#print axioms cubicMoment
#print axioms quarticMoment
