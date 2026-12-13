import Std

/-! Finite sign certificates for chains of twin pairs.
The parameter x=4u clears all rational endpoints. Polynomials are ascending
integer coefficient lists, with trailing zeros removed. -/
namespace TwinPathCertificate
abbrev P := List Int

def norm (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def coeff (p : P) (i : Nat) : Int := p[i]?.getD 0

def add (p q : P) : P := norm ((List.range (max p.length q.length)).map
  (fun i => coeff p i + coeff q i))

def scale (c : Int) (p : P) : P := norm (p.map (c * ·))

def mul (p q : P) : P := norm ((List.range (p.length + q.length)).map
  (fun k => (List.range (k+1)).foldl (fun s i => s + coeff p i * coeff q (k-i)) 0))

def sum (ps : List P) : P := ps.foldl add []

def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)

def compose (p q : P) : P := sum (p.zipIdx.map (fun (c,i) => scale c (pow q i)))

def interval (lo hi : Int) (p : P) : P :=
  sum (p.zipIdx.map (fun (c,i) => scale c (mul (pow [lo,hi] i)
    (pow [1,1] (p.length-1-i)))))

def nonneg (p : P) : Bool := p.all (fun c => c >= 0)
def positive (p : P) : Bool := !p.isEmpty && p.all (fun c => c > 0)

-- 64u D(w), with x=4u and w the scaled recurrence variable.
def d : List P := [[0,16],[-112,32,-1],[32,-24],[0,-16]]
def ns : List (List P) := [
  [[1],[1]],
  [[8],[-4,3],[0,2]],
  [[256,-64,16],[-64,16,36,-1],[0,32,8]]]
def q1 : List P := [[100],[-54],[62]]
def q2 : List P := [[100],[-67],[85],[-41],[45]]
def q3 : List P := [[1000],[-677],[681],[-343],[345]]
def q4 : List P := [[100],[-70],[72],[-44],[47],[-21],[23]]
def q5 : List P := [[100],[-66],[66],[-33],[33]]
def q6 : List P := [[100],[-50],[56]]

def wmul (p q : List P) : List P := (List.range (p.length+q.length-1)).map
  (fun k => sum ((List.range (k+1)).map (fun i => mul (p[i]?.getD []) (q[k-i]?.getD []))))

def check (q : List P) (tr : P → P) : Bool :=
  let den := (wmul d q).drop 1
  den.all (fun p => nonneg (tr (scale (-1) p))) &&
  ns.all (fun n => (wmul n q).all (fun p => nonneg (tr p))) &&
  positive (tr (scale (-1) (den[0]?.getD [])))

-- The differences h_1-3h_0, h_2-3h_1, for the three sequences.
-- Here the variable is u (not x). Substitute u=y/(3+3y).
def smallDiffs : List P := [
  [4,-4,1], [28,-80,67,-12,1],
  [8,-20,14], [56,-208,278,-100,14],
  [16,-52,56], [112,-512,940,-704,196]]
def smallTransform (p : P) : P :=
  sum (p.zipIdx.map (fun (c,i) => scale c (mul (pow [0,1] i)
    (pow [3,3] (p.length-1-i)))))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem small : smallDiffs.all (fun p => positive (smallTransform p)) = true := by decide
theorem region1 : check q1 (interval 4 6) = true := by decide
theorem region2 : check q2 (interval 6 8) = true := by decide
theorem region3 : check q3 (interval 8 10) = true := by decide
theorem region4 : check q4 (interval 10 13) = true := by decide
theorem region5 : check q5 (interval 13 18) = true := by decide
theorem region6 : check q6 (interval 18 28) = true := by decide

#print axioms small
#print axioms region1
#print axioms region2
#print axioms region3
#print axioms region4
#print axioms region5
#print axioms region6
end TwinPathCertificate
