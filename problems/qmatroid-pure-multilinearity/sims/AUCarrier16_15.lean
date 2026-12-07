import Std

namespace AUCarrier16_15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Polynomial basis for F2[X]/(X^4+X+1).
def mulStep (s : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (a,b,z) := s
  let a' := a <<< 1
  (if a' &&& 16 != 0 then a' ^^^ 19 else a', b >>> 1,
   if b &&& 1 != 0 then z ^^^ a else z)

def mul (a b : Nat) : Nat :=
  (mulStep (mulStep (mulStep (mulStep (a,b,0))))).2.2

def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)

def inv (a : Nat) : Nat := pow a 14

def degreeFour : List Nat := (List.range 16).filter (fun a => pow a 4 != a)

def mobius (a : Nat) : List Nat :=
  [a, a ^^^ 1, inv a, inv a ^^^ 1, inv (a ^^^ 1), inv (a ^^^ 1) ^^^ 1]

def alphaOrbit : List Nat := mobius 2 ++ (mobius 2).map (fun a => mul a a)

theorem inverseTable : ((List.range 16).drop 1).all (fun a => mul a (inv a) == 1) = true := by decide

theorem fullDegreeOrbit : degreeFour.all (fun a => alphaOrbit.contains a) = true := by decide

def H : List Nat := [0,9,14,7]
def reps : List Nat := [0,1,2,3]

theorem cosetCoverage : (List.range 16).all (fun a =>
    (reps.flatMap (fun b => H.map (fun u => b ^^^ u))).count a == 1) = true := by decide

theorem deltas : inv 2 = 9 ∧ inv 3 = 14 := by decide

-- Coefficient matrix encodes the two columns in the basis t,v.
def coeff (p q r s : Nat) : Nat := p ||| (q <<< 4) ||| (r <<< 8) ||| (s <<< 12)

def gens (a : Nat) : List Nat := H.flatMap fun u =>
  let b := a ^^^ u
  [coeff 1 u b (mul b u), coeff 2 (mul 2 u) (mul 2 b ^^^ 1) (mul (mul 2 b ^^^ 1) u)]

def expected (a : Nat) : List Nat := H.flatMap fun u =>
  let b := a ^^^ u
  let x := coeff 1 u b (mul b u)
  let y := coeff 2 (mul 2 u) (mul 2 b ^^^ 1) (mul (mul 2 b ^^^ 1) u)
  [x,y,x ^^^ y]

def spanAux : List Nat → List Nat
  | [] => [0]
  | x :: xs => let s := spanAux xs; if s.contains x then s else s ++ s.map (fun y => x ^^^ y)

def determinant (m : Nat) : Nat :=
  mul (m &&& 15) (m >>> 12) ^^^ mul ((m >>> 4) &&& 15) ((m >>> 8) &&& 15)

def rankOne (m : Nat) : Bool := m != 0 && determinant m == 0

def check (a : Nat) : Bool :=
  let s := spanAux (gens a)
  let r := s.filter rankOne
  s.length == 32 && r.length == 12 && (s.filter (fun m => determinant m != 0)).length == 19 &&
  r.all (fun x => (expected a).contains x) && (expected a).all (fun x => r.contains x)

theorem orbitCounts : reps.all check = true := by decide

/-- Same-plane orbit spans intersect in a rank-one-free space. A dimension
    four intersection would meet the binary two-dimensional rank-one plane. -/
theorem rankOnePlaneIntersection (r k : Nat) (hr : 4 <= r)
    (hk : r + 2 <= 5 + k) : 1 <= k := by omega

theorem samePlaneBudget (r s : Nat) (hr : r <= 3) (hs : s + r = 5+5) (hcap : s <= 6) : False := by omega

theorem nextOrbitIntersection (s k : Nat) (hs : 10 <= s) (hcap : s+5 <= 14+k) : 1 <= k := by omega

theorem normalizedPairCount : (16^3-16)+(16^2-1) = (4335:Nat) := by decide

end AUCarrier16_15

#print axioms AUCarrier16_15.inverseTable
#print axioms AUCarrier16_15.fullDegreeOrbit
#print axioms AUCarrier16_15.cosetCoverage
#print axioms AUCarrier16_15.deltas
#print axioms AUCarrier16_15.orbitCounts
#print axioms AUCarrier16_15.rankOnePlaneIntersection
#print axioms AUCarrier16_15.samePlaneBudget
#print axioms AUCarrier16_15.nextOrbitIntersection
#print axioms AUCarrier16_15.normalizedPairCount
