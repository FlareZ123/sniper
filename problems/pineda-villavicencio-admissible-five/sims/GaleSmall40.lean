import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace GaleSmall40
abbrev V := Int × Int × Int

def zero : V := (0,0,0)
def cross (a b : V) : V :=
  (a.2.1*b.2.2-a.2.2*b.2.1,
   a.2.2*b.1-a.1*b.2.2,
   a.1*b.2.1-a.2.1*b.1)
def dot (a b : V) : Int := a.1*b.1+a.2.1*b.2.1+a.2.2*b.2.2
def det (a b c : V) : Int := dot a (cross b c)
def nz (a : V) : Bool := a != zero

def rank3 (xs : List V) : Nat :=
  if xs.any (fun a => xs.any (fun b => xs.any (fun c => det a b c != 0))) then 3
  else if xs.any (fun a => xs.any (fun b => nz (cross a b))) then 2
  else if xs.any nz then 1 else 0

def positive (xs : List Int) : Bool := xs.all (· > 0) || xs.all (· < 0)
def positiveCircuit (xs : List V) : Bool := match xs with
  | [a] => a == zero
  | [a,b] => nz a && nz b && !nz (cross a b) && dot a b < 0
  | [a,b,c] =>
    let n := cross a b
    nz n && dot n c == 0 && dot n (cross b c) > 0 && dot n (cross c a) > 0
  | [a,b,c,d] => positive [det b c d, -det a c d, det a b d, -det a b c]
  | _ => false

def selected (G : List V) (mask : Nat) : List V :=
  (List.range G.length).filterMap fun i => if mask.testBit i then some (G.getD i zero) else none

def circuits (G : List V) : List Nat :=
  (List.range (2^G.length)).filter fun s => positiveCircuit (selected G s)

def G4 : List V := [(0,0,1),(0,1,1),(0,-1,-2),(2,0,1),(-1,0,-1),(-1,-1,0),(-1,0,0),(2,1,0)]
def G5 : List V := [(0,1,1),(0,1,-1),(0,-2,-1),(1,0,2),(-3,0,-1),(2,0,-1),(1,1,0),(-2,1,0),(1,-2,0)]

def avoid (cs : List Nat) (z : Nat) : List Nat := cs.filter (fun s => s &&& z == 0)
def unionMasks (cs : List Nat) : Nat := cs.foldl (· ||| ·) 0
def commonMasks (cs : List Nat) (m : Nat) : Nat := cs.foldl (· &&& ·) (2^m-1)
def normal3 (G : List V) (s : Nat) : List V := match selected G s with
  | [a,b,_] => [cross a b]
  | _ => []
def normRank (G : List V) (cs : List Nat) : Nat := rank3 (cs.flatMap (normal3 G))

def facetChecks (G : List V) : Bool :=
  let cs := circuits G
  (List.range G.length).all fun j =>
    let a := avoid cs (2^j)
    unionMasks a == (2^G.length-1)-2^j && commonMasks a G.length == 0 && normRank G a == 2

theorem exactCircuits4 : circuits G4 = [7,25,46,58,78,88,149,166,177,178,197,204,224] := by decide

theorem ranks4 : rank3 G4 = 3 ∧ normRank G4 (circuits G4) = 3 := by decide

theorem fullFacets4 : facetChecks G4 = true := by decide

theorem triangle4 : avoid (circuits G4) 3 = [88,204,224] ∧
    (selected G4 (unionMasks (avoid (circuits G4) 3))).length = 6 ∧
    rank3 (selected G4 (unionMasks (avoid (circuits G4) 3))) = 3 := by decide

-- All circuits for both constructions have size 3 or 4. Thus normals for
-- rank deficiency are exactly the cross products returned by normal3.
def only34 (G : List V) : Bool := (circuits G).all fun s =>
  let n := (selected G s).length
  n == 3 || n == 4

theorem noShortCircuit4 : only34 G4 = true := by decide

theorem exactCircuits5 : circuits G5 = [7,30,53,56,85,92,142,165,172,197,204,275,282,305,337,344,387,394,417,424,448] := by decide

theorem count5 : (circuits G5).length = 21 := by decide

theorem indecomp3face5 :
  let a := avoid (circuits G5) 20
  a = [387,394,417,424,448] ∧
  unionMasks a = 491 ∧ (selected G5 (unionMasks a)).length = 7 ∧
  rank3 (selected G5 (unionMasks a)) = 3 ∧ commonMasks a G5.length = 384 ∧
  (selected G5 (commonMasks a G5.length)).length = 2 ∧ normRank G5 a = 1 := by decide

theorem triangle5 :
  let a := avoid (circuits G5) 21
  a = [394,424,448] ∧ (selected G5 (unionMasks a)).length = 6 ∧
  rank3 (selected G5 (unionMasks a)) = 3 := by decide

theorem ranks5 : rank3 G5 = 3 ∧ normRank G5 (circuits G5) = 3 := by decide

theorem noShortCircuit5 : only34 G5 = true := by decide

theorem fullFacets5 : facetChecks G5 = true := by decide

#print axioms exactCircuits4
#print axioms ranks4
#print axioms fullFacets4
#print axioms triangle4
#print axioms noShortCircuit4
#print axioms exactCircuits5
#print axioms count5
#print axioms indecomp3face5
#print axioms triangle5
#print axioms ranks5
#print axioms noShortCircuit5
#print axioms fullFacets5
end GaleSmall40
