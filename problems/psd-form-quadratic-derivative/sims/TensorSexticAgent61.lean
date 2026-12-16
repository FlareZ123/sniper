import Std

/- Exact finite positive moment certificates for O(2) x B_r and S_3 x S_5.
   Entries are unnormalized weights (their sum is the radial Laplacian).
   Analytic invariant theory, positivity and differential identities are in the manuscript. -/
namespace TensorSexticAgent61

abbrev Q := Rat
abbrev Atom := Nat × Bool × Q
abbrev Row := Nat × Nat × List Atom

def moments (k : Nat) (tight : Bool) : List Q :=
  let x : Q := k
  let a := 1 / x^2
  let b := (x-1) / x^2
  let c := (x-1)*(x-2)/(6*x^2)
  let d := if tight then (x-2)/(2*x^2) else b
  let e := (x-2)*d/2
  [a,b,c,d,e]

def target (r id : Nat) : List Q :=
  let x : Q := r
  let (a,d) : Q × Q :=
    if id == 0 then (1,0) else if id == 1 then (1/2,0)
    else if id == 2 then (1/x,(x-1)/(2*x))
    else (1/x,(x-2)/(4*x))
  let b := (1-a)/2
  [36*a,32*b+4*(x-1)*a,4*(x-2)*b,24*d+4*b+2*(x-1)*a,4*(x-2)*(d+b)]

def sumV (vs : List (List Q)) (n : Nat) : List Q :=
  (List.range n).map fun i => (vs.map fun v => v[i]!).foldl (· + ·) 0

def validRow (row : Row) : Bool :=
  let (r,id,atoms) := row
  (2 ≤ r && r ≤ 10 && id < 4) &&
  atoms.all (fun (k,t,w) => 1 ≤ k && k ≤ r && (!t || 2 ≤ k) && w > 0) &&
  (sumV (atoms.map fun (k,t,w) => (moments k t).map (w * ·)) 5 == target r id)

-- t=false means parallel unit vectors, t=true equal-norm planar tight frame.
def rows : List Row := [
 (2,0,[(1,false,32),(2,false,8),(2,true,8)]),
 (2,1,[(1,false,8),(2,false,8),(2,true,32)]),
 (2,2,[(1,false,8),(2,false,32),(2,true,8)]),
 (2,3,[(1,false,8),(2,false,8),(2,true,32)]),
 (3,0,[(1,false,28),(2,false,16),(2,true,16)]),
 (3,1,[(1,false,9),(2,false,4),(2,true,20),(3,false,3),(3,true,24)]),
 (3,2,[(1,false,8/3),(2,false,64/3),(3,false,20),(3,true,16)]),
 (3,3,[(1,false,8/3),(2,false,16/3),(2,true,16),(3,false,8),(3,true,28)]),
 (4,0,[(1,false,24),(2,false,24),(2,true,24)]),
 (4,1,[(1,false,88/9),(2,false,8/3),(2,true,8),(3,true,48),(4,false,32/9)]),
 (4,2,[(1,false,3/2),(2,false,6),(3,false,81/2),(4,true,24)]),
 (4,3,[(1,false,16/9),(2,false,8/3),(3,true,48),(4,false,104/9),(4,true,8)]),
 (5,0,[(1,false,20),(2,false,32),(2,true,32)]),
 (5,1,[(1,false,41/4),(3,false,9/2),(3,true,63),(5,false,5/4),(5,true,5)]),
 (5,2,[(1,false,4/5),(3,false,216/5),(5,false,8),(5,true,32)]),
 (5,3,[(1,false,4/5),(3,false,36/5),(3,true,36),(5,false,8),(5,true,32)]),
 (6,0,[(1,false,16),(2,false,40),(2,true,40)]),
 (6,1,[(1,false,28/3),(2,false,8/3),(3,false,4),(3,true,64),(6,true,16)]),
 (6,2,[(3,false,40),(6,false,16),(6,true,40)]),
 (6,3,[(3,false,8),(3,true,32),(6,false,8),(6,true,48)]),
 (7,0,[(1,false,12),(2,false,48),(2,true,48)]),
 (7,1,[(1,false,8),(2,false,8),(3,true,135/2),(7,true,49/2)]),
 (7,2,[(3,false,108/7),(4,false,256/7),(7,false,8),(7,true,48)]),
 (7,3,[(3,false,6),(3,true,66/7),(4,true,256/7),(7,false,10),(7,true,46)]),
 (8,0,[(1,false,8),(2,false,56),(2,true,56)]),
 (8,1,[(1,false,8),(2,false,8),(3,true,216/5),(4,true,48),(8,true,64/5)]),
 (8,2,[(4,false,56),(8,false,8),(8,true,56)]),
 (8,3,[(4,false,8),(4,true,48),(8,false,8),(8,true,56)]),
 (9,0,[(1,false,4),(2,false,64),(2,true,64)]),
 (9,1,[(1,false,8),(2,false,8),(3,true,27),(4,true,64),(5,true,25)]),
 (9,2,[(3,false,8/9),(4,false,512/27),(5,false,1300/27),(9,true,64)]),
 (9,3,[(3,false,4),(3,true,4/3),(5,true,200/3),(9,false,12),(9,true,48)]),
 (10,0,[(2,false,72),(2,true,72)]),
 (10,1,[(1,false,8),(2,false,8),(4,true,128)]),
 (10,2,[(5,false,72),(10,true,72)]),
 (10,3,[(5,false,8),(5,true,64),(10,false,8),(10,true,64)])]

theorem planarCertificates : rows.all validRow = true := by decide +kernel

theorem planarCoverage : rows.map (fun (r,id,_) => (r,id)) =
    (List.range 9).flatMap (fun j => (List.range 4).map (fun i => (j+2,i))) := by decide +kernel

-- Gaussian-integer arithmetic (real, imaginary) for the centered five-column case.
abbrev ZI := Int × Int

def cmul (a b : ZI) : ZI := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def cadd (a b : ZI) : ZI := (a.1+b.1,a.2+b.2)
def cconj (a : ZI) : ZI := (a.1,-a.2)
def cpow (a : ZI) : Nat → ZI
  | 0 => (1,0)
  | n+1 => cmul a (cpow a n)
def ps (xs : List ZI) (a b : Nat) : ZI :=
  (xs.map (fun z => cmul (cpow z a) (cpow (cconj z) b))).foldl cadd (0,0)
def abs2 (a : ZI) : Int := a.1^2+a.2^2

def eval5 (xs : List ZI) : List Q :=
  let t := (ps xs 1 1).1
  let u := ps xs 2 0
  let a := (ps xs 2 2).1
  let v := ps xs 1 3
  [t^3,t*abs2 u,t*a,(cmul u v).1,abs2 (ps xs 3 0),abs2 (ps xs 2 1),(ps xs 3 3).1].map
    (fun (z : Int) => (z : Q)/(t^3 : Int))

def profiles : List (List ZI) := [
 [(0,-1),(0,-1),(0,-1),(0,-1),(0,4)],
 [(0,-1),(0,-1),(0,0),(0,1),(0,1)],
 [(0,-1),(0,0),(0,0),(0,0),(0,1)],
 [(-1,-1),(-1,0),(0,1),(1,0),(1,0)],
 [(-1,-1),(-1,1),(0,0),(1,-1),(1,1)],
 [(-1,-1),(-1,1),(0,0),(1,0),(1,0)],
 [(-1,-1),(-1,0),(0,1),(1,-1),(1,1)],
 [(-1,-1),(0,0),(0,0),(0,1),(1,0)],
 [(-1,-1),(-1,-1),(-1,-1),(-1,4),(4,-1)],
 [(-2,-2),(-2,-2),(-2,3),(3,-2),(3,3)],
 [(-1,-1),(-1,-1),(0,1),(1,0),(1,1)]]

def profileValid (xs : List ZI) : Bool :=
  xs.length == 5 && ps xs 1 0 == (0,0) && (ps xs 1 1).1 > 0

def target5 (a s : Q) : List Q :=
  [72,16+32*s,64/5+32*a,24*a+48*s/5,36*a-36*s/5,
   20*a-16/5-4*s/5,144*a/5]

abbrev Row5 := Q × Q × List (Nat × Q)

def rows5 : List Row5 := [
 (1/5,0,[(1,64/25),(2,108/25),(3,648/25),(4,224/25),(5,756/25)]),
 (7/20,0,[(0,6),(2,49/50),(6,384/25),(4,338/25),(5,351/50),(7,728/25)]),
 (1/5,17/21,[(1,16048/525),(2,176/21),(6,11776/525),(3,1224/175),(4,272/75)]),
 (13/20,1,[(0,82/5),(8,128/5),(1,6),(2,24)]),
 (7/30,1,[(0,268/255),(1,1508/51),(9,864/85),(10,160/17),(2,568/51),(6,32/3)])]

def valid5 (row : Row5) : Bool :=
  let (a,s,atoms) := row
  atoms.all (fun (i,w) => i < profiles.length && w > 0) &&
  sumV (atoms.map fun (i,w) => (eval5 profiles[i]!).map (w * ·)) 7 == target5 a s

theorem centeredProfiles : profiles.all profileValid = true := by decide +kernel

theorem centeredCertificates : rows5.all valid5 = true := by decide +kernel

theorem centeredCoverage : rows5.map (fun (a,s,_) => (a,s)) =
  [(1/5,0),(7/20,0),(1/5,17/21),(13/20,1),(7/30,1)] := by decide +kernel

#print axioms planarCertificates
#print axioms planarCoverage
#print axioms centeredProfiles
#print axioms centeredCertificates
#print axioms centeredCoverage
end TensorSexticAgent61
