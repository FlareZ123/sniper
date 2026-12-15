import Std

namespace BLL57

abbrev Vec := List Int

def patterns : List (List Nat) := [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]]
def pat (x y z : Nat) : List Nat :=
  [1 + (if y < x then 1 else 0) + (if z < x then 1 else 0),
   1 + (if x < y then 1 else 0) + (if z < y then 1 else 0),
   1 + (if x < z then 1 else 0) + (if y < z then 1 else 0)]
def unit (x y z : Nat) : Vec := patterns.map (fun p => if p == pat x y z then 1 else 0)
def sub (x y : Vec) : Vec := List.zipWith (· - ·) x y
def add (x y : Vec) : Vec := List.zipWith (· + ·) x y
def scale (k : Int) (x : Vec) : Vec := x.map (k * ·)
def dot (x y : Vec) : Int := (List.zipWith (· * ·) x y).sum

-- Explicit distinct representative triples, avoiding ties at endpoints.
def v : List Vec := [sub (unit 1 2 3) (unit 1 3 2),
  sub (unit 2 1 3) (unit 2 3 1), sub (unit 3 1 2) (unit 3 2 1),
  sub (unit 2 3 1) (unit 3 2 1), sub (unit 1 3 2) (unit 3 1 2),
  sub (unit 1 2 3) (unit 2 1 3)]

theorem literalContrastTable : v = [[1,-1,0,0,0,0],[0,0,1,-1,0,0],
  [0,0,0,0,1,-1],[0,0,0,1,0,-1],[0,1,0,0,-1,0],[1,0,-1,0,0,0]] := by decide

def ascending (p : List Nat) : Int :=
  (if p[0]! < p[1]! then 1 else 0) + (if p[0]! < p[2]! then 1 else 0) +
  (if p[1]! < p[2]! then 1 else 0)
def asc : Vec := patterns.map ascending
theorem ascVector : asc = [3,2,2,1,1,0] := by decide
theorem contrastConservation : v.map (fun x => (x.sum,dot asc x)) =
  List.replicate 6 (0,1) := by decide

def getV (i : Nat) : Vec := v[i]!
def incs : List Vec := [sub (getV 0) (getV 1), sub (getV 1) (getV 2),
                         sub (getV 3) (getV 4), sub (getV 4) (getV 5)]
-- Column determinant by expansion in the first column.
def det : Nat → List Vec → Int
  | 0, _ => 1
  | n+1, cols => match cols with
    | [] => 0
    | c::cs => ((List.range (n+1)).map fun i =>
        (if i % 2 = 0 then 1 else -1) * c[i]! *
          det n (cs.map fun col => col.take i ++ col.drop (i+1))).sum

theorem torusUnimodular : det 4 (incs.map (·.take 4)) = 1 := by decide

def w (x i : Nat) : Vec := add (scale x (getV i)) (scale (4-(x:Int)) (getV (i+3)))
def derivatives : List Vec := [sub (w 1 0) (w 1 1), sub (w 1 1) (w 1 2),
                               sub (w 3 0) (w 3 1), sub (w 3 1) (w 3 2)]
theorem derivativeRank : (det 4 (derivatives.map (·.take 4))).natAbs = 64 := by decide

-- T scaled by 24: x is scaled by 4, a,b by 6.
def t (x a b : Nat) : Vec := add (scale a (w x 0))
  (add (scale ((b:Int)-a) (w x 1)) (scale (6-(b:Int)) (w x 2)))
def coarse : List Vec := [t 1 1 3,t 1 1 5,t 1 3 5,t 3 1 3,t 3 1 5]
theorem coarseRank : (det 5 (coarse.map (·.take 5))).natAbs = 61440 := by decide

-- G_x(a) = (a - 3a^2/2) W1 + (1/2-a) W2 + (1/2 - 2a + 3a^2/2) W3.
-- These are G'_x(0) and G''_x(0), with W scaled by 4.
def g1 (x : Nat) : Vec := add (w x 0) (add (scale (-1) (w x 1)) (scale (-2) (w x 2)))
def g2 (x : Nat) : Vec := add (scale (-3) (w x 0)) (scale 3 (w x 2))
def firstOrder : List Vec := [g1 1,g2 1,g1 3,g2 3]
def parity : Vec := [1,-1,-1,1,1,-1]
theorem firstOrderOrthogonal : firstOrder.map (fun z => (z.sum,dot parity z)) =
  List.replicate 4 (0,0) := by decide
theorem firstOrderRank : (det 4 (firstOrder.map (·.take 4))).natAbs = 1728 := by decide

-- Integer reconstruction for every target lattice coordinate.
def reconstruct (n N A x1 x2 x3 x4 : Int) : Vec :=
  [x1,x2,x3,x4,(n-2)*A-3*x1-2*x2-2*x3-x4,
   N+2*x1+x2+x3-(n-2)*A]
theorem reconstructTotal (n N A x1 x2 x3 x4 : Int) :
  (reconstruct n N A x1 x2 x3 x4).sum = N := by
  simp [reconstruct, List.sum_cons]
  omega
theorem reconstructAsc (n N A x1 x2 x3 x4 : Int) :
  dot asc (reconstruct n N A x1 x2 x3 x4) = (n-2)*A := by
  simp [dot, ascVector, reconstruct, List.zipWith, List.sum_cons]
  omega

-- Admissibility is periodic modulo 36, checked on a complete residue system.
def allowed (n : Nat) : Bool := n % 36 ∈ [0,1,9,20,28,29]
def modularConditions (n : Nat) : Bool :=
  (n*(n+35)*(n+34) % 36 == 0) && (n*(n+35) % 4 == 0)
theorem admissibleResidues : (List.range 36).all (fun n => allowed n == modularConditions n) = true := by decide

-- Alpha coefficient vectors scaled by 3. Integrating their products
-- uses 60/(i+j+1), an integer for i,j<=2, so the covariance is C/540.
def alphaCoeffs : List Vec := [[2,-6,3],[-1,6,-6],[-1,0,3]]
def integralProduct (p q : Vec) : Int :=
  ((List.range p.length).flatMap fun i => (List.range q.length).map fun j =>
    p[i]! * q[j]! * (60 / ((i+j+1 : Nat) : Int))).sum

def covariance : List Vec := alphaCoeffs.map (fun p => alphaCoeffs.map (integralProduct p))
theorem covarianceExact : covariance = [[48,-6,-42],[-6,12,-6],[-42,-6,48]] := by decide

def matvec (m : List Vec) (v : Vec) : Vec := m.map fun row => dot row v
theorem covarianceEigen1 : matvec covariance [1,0,-1] = [90,0,-90] := by decide
theorem covarianceEigen2 : matvec covariance [1,-2,1] = [18,-36,18] := by decide
-- Reciprocal square root of the four-dimensional covariance determinant.
theorem gaussianDeterminant : (192 : Int)*960*960*4800 = 921600*921600 := by decide

#print axioms literalContrastTable
#print axioms torusUnimodular
#print axioms derivativeRank
#print axioms coarseRank
#print axioms firstOrderRank
#print axioms reconstructTotal
#print axioms reconstructAsc
#print axioms admissibleResidues
#print axioms covarianceExact
#print axioms covarianceEigen1
#print axioms covarianceEigen2
#print axioms gaussianDeterminant

end BLL57
