import Std
open Lean.Grind
namespace YuS5Nine55
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Two variables of the unit-ratio group and one each of the other
groups. The three relevant degree-three coefficients vanish exactly. -/
theorem short_core {R : Type u} [CommRing R] (x y z r s : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z^3=0)
    (hp : r*s=1) (hs : r+s= -4) :
    (x+y+z)*(r*x+s*y+z)*(z-(r+1)*x-(s+1)*y)=0 := by
  grind

/-- Three unit-ratio variables give the R6 long core. -/
theorem long_core {R : Type u} [CommRing R] (x y z r s : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z^4=0)
    (hp : r*s=1) (hs : r+s= -4) :
    let u := x+y+z
    let v := r*x+s*y+z
    let f := z*z-(r+1)*x*z-(s+1)*y*z
    let p := -(r+2)*x-(s+2)*y+z
    let q := -(2*r+1)*x-(2*s+1)*y+z
    u*p=f ∧ v*q=f ∧ u*v*f=0 := by
  dsimp
  constructor
  · clear hz hp
    grind
  constructor
  · clear hz
    grind
  · grind

theorem single_lift {R : Type u} [CommRing R] (u v f p q w b : R)
    (hw : w*w=0) (h1 : u*p=f) (h2 : v*q=f) (h3 : u*v*f=0) :
    (u+w)*(v+b*w)*(f-w*(p+b*q))=0 := by grind

theorem pair_lift {R : Type u} [CommRing R] (u v f a b c : R)
    (ha : a*a=0) (hb : b*b=0) (hf : u*v*f=0) :
    (u+a+b)*(v+c*(a+b))*(f*(a-b))=0 := by grind

theorem two_square_zero_cube {R : Type u} [CommRing R] (a b : R)
    (ha : a*a=0) (hb : b*b=0) : (a+b)^3=0 := by grind

theorem three_square_zero_fourth {R : Type u} [CommRing R] (a b c : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) : (a+b+c)^4=0 := by grind

/-- Deletion of a unit-ratio variable. All eight retained variables
are used in the actual forms. -/
theorem delete_unit {R : Type u} [CommRing R]
    (x y z1 z2 a b c d r s : R)
    (hx : x*x=0) (hy : y*y=0) (hz1 : z1*z1=0) (hz2 : z2*z2=0)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) (hd : d*d=0)
    (hp : r*s=1) (hs : r+s= -4) :
    let u := x+y+(z1+z2)+a+b+c+d
    let v := r*x+s*y+(z1+z2)+r*(a+b)+s*(c+d)
    let f := (z1+z2-(r+1)*x-(s+1)*y)*(a-b)*(c-d)
    u*v*f=0 := by
  let z := z1+z2
  let f := z-(r+1)*x-(s+1)*y
  have h := short_core x y z r s hx hy (two_square_zero_cube z1 z2 hz1 hz2) hp hs
  have h1 := pair_lift (x+y+z) (r*x+s*y+z) f a b r ha hb h
  have h2 := pair_lift (x+y+z+a+b) (r*x+s*y+z+r*(a+b)) (f*(a-b)) c d s hc hd h1
  exact h2

/-- Deletion of either exceptional-ratio variable. b is the deleted
group's ratio, c is the other exceptional ratio. -/
theorem delete_exceptional {R : Type u} [CommRing R]
    (x y z1 z2 z3 w a b r s B C : R)
    (hx : x*x=0) (hy : y*y=0)
    (hz1 : z1*z1=0) (hz2 : z2*z2=0) (hz3 : z3*z3=0)
    (hw : w*w=0) (ha : a*a=0) (hb : b*b=0)
    (hp : r*s=1) (hs : r+s= -4) :
    let z := z1+z2+z3
    let u := x+y+z+w+a+b
    let v := r*x+s*y+z+B*w+C*(a+b)
    let f := (z*z-(r+1)*x*z-(s+1)*y*z
       -w*((-(r+2)*x-(s+2)*y+z)+B*(-(2*r+1)*x-(2*s+1)*y+z)))*(a-b)
    u*v*f=0 := by
  let z := z1+z2+z3
  let u := x+y+z
  let v := r*x+s*y+z
  let f := z*z-(r+1)*x*z-(s+1)*y*z
  let p := -(r+2)*x-(s+2)*y+z
  let q := -(2*r+1)*x-(2*s+1)*y+z
  have h := long_core x y z r s hx hy (three_square_zero_fourth z1 z2 z3 hz1 hz2 hz3) hp hs
  have h1 := single_lift u v f p q w B hw h.1 h.2.1 h.2.2
  exact pair_lift (u+w) (v+B*w) (f-w*(p+B*q)) a b C ha hb h1

#print axioms short_core
#print axioms long_core
#print axioms single_lift
#print axioms pair_lift
#print axioms two_square_zero_cube
#print axioms three_square_zero_fourth
#print axioms delete_unit
#print axioms delete_exceptional

/- Literal sparse squarefree coefficient model over Z[r]/(r²+4r+1).
   A term's mask records its subset of the nine independent generators.
   Coefficients are integer pairs, and terms with intersecting masks
   multiply to zero. -/
abbrev Q := Int × Int
def qadd (a b : Q) : Q := (a.1+b.1,a.2+b.2)
def qneg (a : Q) : Q := (-a.1,-a.2)
def qmul (a b : Q) : Q :=
  (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1-4*a.2*b.2)
def qzero : Q := (0,0)
def qone : Q := (1,0)
def qr : Q := (0,1)
def qs : Q := (-4,-1)
def qtwo : Q := (2,0)

abbrev Poly := List (Nat × Q)
def insertTerm (m : Nat) (q : Q) : Poly → Poly
  | [] => if q = qzero then [] else [(m,q)]
  | (n,r)::xs =>
    if q = qzero then (n,r)::xs
    else if m < n then (m,q)::(n,r)::xs
    else if m = n then
      let v := qadd q r
      if v = qzero then xs else (m,v)::xs
    else (n,r)::insertTerm m q xs

def padd (a b : Poly) : Poly :=
  b.foldl (fun acc t => insertTerm t.1 t.2 acc) a
def pneg (a : Poly) : Poly := a.map fun t => (t.1,qneg t.2)
def psub (a b : Poly) : Poly := padd a (pneg b)
def pscale (c : Q) (a : Poly) : Poly :=
  a.foldl (fun acc t => insertTerm t.1 (qmul c t.2) acc) []
def pmul (a b : Poly) : Poly :=
  a.foldl (fun acc t =>
    b.foldl (fun acc' s =>
      if t.1 &&& s.1 = 0 then insertTerm (t.1+s.1) (qmul t.2 s.2) acc'
      else acc') acc) []
def xv (i : Nat) : Poly := [(2^i,qone)]
def sumVars (is : List Nat) : Poly :=
  is.foldl (fun acc i => padd acc (xv i)) []
def coeff (a : Poly) (m : Nat) : Q :=
  a.foldl (fun c t => if t.1=m then qadd c t.2 else c) qzero

def ratio (i : Nat) : Q := if i<3 then qone else if i<6 then qr else qs
def remaining (d : Nat) : List Nat := (List.range 9).filter (fun i => i != d)
def actualU (d : Nat) : Poly := sumVars (remaining d)
def actualV (d : Nat) : Poly :=
  (remaining d).foldl (fun acc i => padd acc (pscale (ratio i) (xv i))) []

def shortWitness (z1 z2 x a b y c d : Nat) : Poly :=
  let z := sumVars [z1,z2]
  let f := psub (psub z (pscale (qadd qr qone) (xv x)))
                     (pscale (qadd qs qone) (xv y))
  pmul (pmul f (psub (xv a) (xv b))) (psub (xv c) (xv d))

def longWitness (z1 z2 z3 x y w a b : Nat) (B : Q) : Poly :=
  let z := sumVars [z1,z2,z3]
  let X := xv x
  let Y := xv y
  let f := psub (psub (pmul z z) (pscale (qadd qr qone) (pmul X z)))
                     (pscale (qadd qs qone) (pmul Y z))
  let p := padd (padd (pscale (qneg (qadd qr qtwo)) X)
                     (pscale (qneg (qadd qs qtwo)) Y)) z
  let q := padd (padd (pscale (qneg (qadd (qmul qtwo qr) qone)) X)
                     (pscale (qneg (qadd (qmul qtwo qs) qone)) Y)) z
  pmul (psub f (pmul (xv w) (padd p (pscale B q)))) (psub (xv a) (xv b))

def witness (d : Nat) : Poly × Nat × Q :=
  let A := (remaining d).filter (fun i => i<3)
  let B := (remaining d).filter (fun i => i>=3 && i<6)
  let C := (remaining d).filter (fun i => i>=6)
  match A,B,C with
  | [z1,z2],[x,a,b],[y,c,e] =>
    (shortWitness z1 z2 x a b y c e,2^z1+2^a+2^c,qone)
  | [z1,z2,z3],[x,w],[y,a,b] =>
    (longWitness z1 z2 z3 x y w a b qr,2^z1+2^z2+2^a,qtwo)
  | [z1,z2,z3],[x,a,b],[y,w] =>
    (longWitness z1 z2 z3 x y w a b qs,2^z1+2^z2+2^a,qtwo)
  | _,_,_ => ([],0,qzero)

def deg (m : Nat) : Nat :=
  (List.range 9).foldl (fun a i => a + if m.testBit i then 1 else 0) 0

def checkSupport (d : Nat) : Bool :=
  (List.range 9).all fun i =>
    if i=d then coeff (actualU d) (2^i)==qzero && coeff (actualV d) (2^i)==qzero
    else coeff (actualU d) (2^i)==qone && coeff (actualV d) (2^i)==ratio i &&
      ratio i != qzero

def checkWitness (d : Nat) : Bool :=
  let (f,m,c) := witness d
  f.all (fun t => t.1<512 && !(t.1.testBit d) && deg t.1==3 && t.2 != qzero) &&
    coeff f m == c && c != qzero &&
    (pmul (pmul (actualU d) (actualV d)) f).isEmpty

theorem literal_ratio_relations :
    qmul qr qs = qone ∧ qadd qr qs = (-4,0) ∧ qr ≠ qzero ∧ qs ≠ qzero := by decide

theorem literal_full_support : (List.range 9).all checkSupport = true := by decide

theorem literal_all_nine : (List.range 9).all checkWitness = true := by decide

#print axioms literal_ratio_relations
#print axioms literal_full_support
#print axioms literal_all_nine

end YuS5Nine55
