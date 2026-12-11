import Std

/-! Exact arithmetic for the irreducible four-interior-vertex quadrilateral
    collar at the Glazyrin--Pak (1/2,sqrt(3)) target.
    Coefficient arrays are in increasing degree. Arithmetic is reduced mod 7.
    The manuscript supplies the geometric and projective-resultant bridges. -/
namespace DomeCollar25

abbrev Vec := Int × Int × Int

def addV (a b : Vec) : Vec := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def subV (a b : Vec) : Vec := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def scaleV (k : Int) (a : Vec) : Vec := (k*a.1,k*a.2.1,k*a.2.2)
def dot (a b : Vec) : Int := a.1*b.1+3*a.2.1*b.2.1+3*a.2.2*b.2.2

def outer : List Vec := [(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
def mid : List Vec := [(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
def us : List Vec := [(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
def vs : List Vec := [(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
def vget (xs : List Vec) (i : Nat) : Vec := xs[i]?.getD (0,0,0)
def edgeData (i : Nat) : Bool :=
  let a := vget outer i
  let b := vget outer ((i+1)%4)
  let m := vget mid i
  let u := vget us i
  let v := vget vs i
  let d := subV b a
  decide (scaleV 2 m = addV a b ∧ dot d d = 1600 ∧
          dot u u = 1200 ∧ dot v v = 1200 ∧ dot u v = 0 ∧
          dot d u = 0 ∧ dot d v = 0)

theorem literal_circle_bases : (List.range 4).all edgeData = true := by decide

theorem literal_outer_diagonals :
  dot (subV (vget outer 0) (vget outer 2)) (subV (vget outer 0) (vget outer 2)) = 400 ∧
  dot (subV (vget outer 1) (vget outer 3)) (subV (vget outer 1) (vget outer 3)) = 4800 := by decide

def dc (i : Nat) : Int := if i=1 then 0 else 1
def nc (i k : Nat) : Vec :=
  if k=0 then vget us i else if k=1 then scaleV 2 (vget vs i) else scaleV (-1) (vget us i)
def coeff (i j a b : Nat) : Int :=
  let d := subV (vget mid i) (vget mid j)
  let ni := nc i a
  let nj := nc j b
  (dot d d+800)*dc a*dc b+2*dot d ni*dc b-2*dot d nj*dc a-2*dot ni nj

def table (i j : Nat) : List (List Int) :=
  (List.range 3).map fun a => (List.range 3).map fun b => coeff i j a b

def t01 : List (List Int) := [[3,10,-1],[10,-20,-14],[-1,-14,11]]
def t12 : List (List Int) := [[-5,30,55],[-54,-36,-6],[31,-66,19]]
def t23 : List (List Int) := [[3,-10,-1],[-10,-20,14],[-1,14,11]]
def t03 : List (List Int) := t12
def t02 : List (List Int) := [[35,-10,15],[-22,-108,-78],[-17,-18,107]]
def scaleTable (k : Int) (t : List (List Int)) := t.map (List.map (k*·))

theorem literal_five_equations :
  table 0 1 = scaleTable 300 t01 ∧ table 1 2 = scaleTable 80 t12 ∧
  table 2 3 = scaleTable 300 t23 ∧ table 0 3 = scaleTable 80 t03 ∧
  table 0 2 = scaleTable 60 t02 := by decide

abbrev Poly := List Nat

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def plus : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)%7 :: plus p q

def smul (a : Nat) (p : Poly) : Poly := p.map fun b => (a*b)%7

def times : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => plus (smul a q) (0 :: times p q)

def pa (p q : Poly) := trim (plus p q)
def pm (p q : Poly) := trim (times p q)
def pn (p : Poly) := trim (smul 6 p)
def mod7 (a : Int) : Nat := (a % 7).toNat

def cp (p : Poly) (k : Nat) : Nat := p[k]?.getD 0

def det : Nat → List (List Poly) → Poly
  | 0, _ => [1]
  | _+1, [] => []
  | n+1, r::rs =>
    (r.zipIdx).foldl (fun acc (x,j) =>
      if x.isEmpty then acc else
      let a := pm x (det n (rs.map fun row => row.eraseIdx j))
      pa acc (if j%2=0 then a else pn a)) []

-- Input coefficients in ascending degree; output rows use descending degree.
def syl (f g : List Poly) (m n : Nat) : List (List Poly) :=
  let row (p : List Poly) (k : Nat) := List.replicate k [] ++ p.reverse ++ List.replicate (m+n-k-p.length) []
  (List.range n).map (row f) ++ (List.range m).map (row g)

def res (f g : List Poly) (m n : Nat) : Poly := det (m+n) (syl f g m n)

def coeffRow (t : List (List Int)) (i : Nat) : Poly :=
  ((t[i]?.getD []).map mod7)
def col (t : List (List Int)) (i : Nat) : Poly :=
  (t.map fun row => mod7 (row[i]?.getD 0))

-- Encode x^i z^j by degree i+5*j. In a first 4x4 resultant,
-- the degree in x is at most four, so the encoding has no collisions.
def liftZ (p : Poly) : Poly := trim ((p.zipIdx).foldl (fun acc (v,i) =>
  pa acc (List.replicate (5*i) 0 ++ [v])) [])

def rEnc : Poly := res ((List.range 3).map (col t01)) ((List.range 3).map fun i => liftZ (coeffRow t12 i)) 2 2
def sEnc : Poly := res ((List.range 3).map (col t03)) ((List.range 3).map fun i => liftZ (col t23 i)) 2 2

def decode (p : Poly) : List Poly := (List.range 5).map fun j =>
  trim ((List.range 5).map fun i => cp p (i+5*j))

def fz : List Poly := (List.range 3).map (col t02)
def rz : List Poly := decode rEnc
def sz : List Poly := decode sEnc

-- Coefficient tables below are literal, computed independently from symbolic resultants.
-- The final resultants and Bezout are checked using the actual circle equations.
def aa : Poly := [2,0,0,0,1,2,5,0,1,2,0,2,3,1,5,3,6]
def bb : Poly := [4,5,5,0,5,6,3,6,2,1,6,3,1,4,5,5,6]
def gg : Poly := [2,0,4,1,6,1,1,1,2,5,1,3,3,3,0,6]
def hh : Poly := [1,4,4,0,6,2,4,2,2,4,6,3,5,0,2,1]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_resultant_left : res fz rz 2 4 = aa := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_resultant_right : res fz sz 2 4 = bb := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bezout_mod_seven : pa (pm gg aa) (pm hh bb) = [1] := by decide

theorem infinity_excluded : cp aa 16 = 6 ∧ cp bb 16 = 6 := by decide

#print axioms literal_circle_bases
#print axioms literal_outer_diagonals
#print axioms literal_five_equations
#print axioms final_resultant_left
#print axioms final_resultant_right
#print axioms bezout_mod_seven
#print axioms infinity_excluded
end DomeCollar25
