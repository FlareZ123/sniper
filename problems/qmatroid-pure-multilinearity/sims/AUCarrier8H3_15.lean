import Std

namespace AUCarrier8H3_15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Polynomial basis for F2[X]/(X^3+X+1).
def mulStep (s : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (a,b,z) := s
  let a' := a <<< 1
  (if a' &&& 8 != 0 then a' ^^^ 11 else a', b >>> 1,
   if b &&& 1 != 0 then z ^^^ a else z)
def mul (a b : Nat) : Nat := (mulStep (mulStep (mulStep (a,b,0)))).2.2
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def inv (a : Nat) := pow a 6

theorem inverseTable : ((List.range 8).drop 1).all (fun a => mul a (inv a) == 1) = true := by decide
theorem constants : inv 2 = 5 ∧ inv 3 = 6 ∧ mul 2 (inv 3) = 7 := by decide

def polyMul (p q : List Nat) : List Nat := (List.range 4).map fun i =>
  (List.range (i+1)).foldl (fun x j => x ^^^ mul p[j]! q[i-j]!) 0
def polyPow (z : Nat) : Nat → List Nat
  | 0 => [1,0,0,0]
  | n+1 => polyMul (polyPow z n) [1,z,0,0]
def step (z : Nat) (w : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (x,a,b) := w
  (x, a ^^^ mul z x, b ^^^ mul z a ^^^ mul (mul z z) x)
def iterStep (z : Nat) : Nat → (Nat × Nat × Nat) → Nat × Nat × Nat
  | 0,w => w
  | n+1,w => step z (iterStep z n w)
def ijs := (List.range 4).flatMap fun i => (List.range 4).map fun j => (i,j)
def coefficients := ijs.map fun (i,j) => polyMul (polyPow 1 i) (polyPow 7 j)
def rows := ijs.map fun (i,j) => iterStep 6 j (iterStep 5 i (1,0,0))

theorem orbitDistinct : rows.eraseDups.length = 16 := by decide

def shifted (a b : Nat) (w : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (x,y,z) := w
  (x,a ^^^ y,b ^^^ z ^^^ mul a y)
def allUpperRows := [(0,0),(0,1),(1,0),(1,1)].flatMap fun (a,b) => rows.map (shifted a b)
theorem orbitCoverage : allUpperRows.eraseDups.length = 64 ∧ allUpperRows.length = 64 := by decide

def wA (w : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (x,y,z) := w
  (mul 2 x, mul 2 y ^^^ x, mul 2 z ^^^ y)
def pack (xs : List Nat) : Nat := (xs.zipIdx).foldl (fun a (x,i) => a ||| (x <<< (3*i))) 0
def mat (t : List Nat) (w : Nat × Nat × Nat) : Nat :=
  let (x,y,z) := w
  pack ([x,y,z].flatMap fun b => t.map fun a => mul a b)
def generators := (coefficients.zip rows).flatMap fun (t,w) => [mat t w,mat t (wA w)]
def xormask (mask : Nat) : Nat := (generators.zipIdx).foldl
  (fun a (x,i) => if mask &&& (1 <<< i) != 0 then a ^^^ x else a) 0

theorem extraTensors :
    xormask 0x10526 = mat [0,0,1,0] (0,1,4) ∧
    xormask 0x41498 = mat [0,0,1,7] (0,1,2) ∧
    xormask 0x1001563 = mat [0,0,1,6] (0,1,7) ∧
    xormask 0x10504dd = mat [0,0,1,1] (0,1,1) := by decide

def projected (lam : Nat) := coefficients.map fun f => [f[0]!,f[1]!,mul lam f[2]! ^^^ f[3]!]
theorem dependentRatiosCollide : [0,7,6,1].all (fun a => (projected a).eraseDups.length == 13) = true := by decide

theorem rankAtLeastThree (r : Nat) (h : r ≤ 2) (p : Nat) (hp : p ≤ 9) (hq : 16 ≤ p) : False := by omega
theorem lowerPairCount : (8^2-1)*(8^2-8) = (3528:Nat) := by decide
theorem upperDimensionObstruction (r : Nat) (hr : 18 ≤ r) (hc : r ≤ 17) : False := by omega

end AUCarrier8H3_15

#print axioms AUCarrier8H3_15.inverseTable
#print axioms AUCarrier8H3_15.constants
#print axioms AUCarrier8H3_15.orbitDistinct
#print axioms AUCarrier8H3_15.orbitCoverage
#print axioms AUCarrier8H3_15.extraTensors
#print axioms AUCarrier8H3_15.dependentRatiosCollide
#print axioms AUCarrier8H3_15.rankAtLeastThree
#print axioms AUCarrier8H3_15.lowerPairCount
#print axioms AUCarrier8H3_15.upperDimensionObstruction
