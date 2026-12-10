import Std
open Lean.Grind
namespace YuS5Nine
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Original five-variable core, due to Agent30; Agent48 used the lift.
def U {R : Type u} [CommRing R] (x y z : R) : R := x+y+z
def V {R : Type u} [CommRing R] (x y z t : R) : R := x+t*t*y+t*z
def F {R : Type u} [CommRing R] (x y z t : R) : R := z*((1+t)*x+t*(1+t)*y-t*z)
def P {R : Type u} [CommRing R] (x y z t : R) : R := (1+2*t)*(x-y)-t*z
def Q {R : Type u} [CommRing R] (x y z t : R) : R := (-7-2*t)*x+(1+2*t)*y-z

theorem core {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) :
    U x y z * P x y z t = F x y z t ∧
    V x y z t * Q x y z t = F x y z t ∧
    U x y z * V x y z t * F x y z t = 0 := by
  unfold U V F P Q
  constructor
  · grind
  constructor <;> grind

theorem single {R : Type u} [CommRing R] (u v f p q w b : R)
    (hp : u*p=f) (hq : v*q=f) (hf : u*v*f=0) (hw : w*w=0) :
    (u+w)*(v+b*w)*(f-w*(p+b*q))=0 := by grind

theorem pair {R : Type u} [CommRing R] (u v f r s b : R)
    (hf : u*v*f=0) (hr : r*r=0) (hs : s*s=0) :
    (u+(r+s))*(v+b*(r+s))*(f*(r-s))=0 := by grind

theorem triple {R : Type u} [CommRing R] (a b c : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) :
    (a+b+c)*(a+b+c)*(a+b+c)*(a+b+c)=0 := by grind

def outerW {R : Type u} [CommRing R] (x y z t w b r s : R) : R :=
    (F x y z t - w*(P x y z t+b*Q x y z t))*(r-s)

theorem outer_deletion {R : Type u} [CommRing R]
    (x y z t w b r s c : R) (hx : x*x=0) (hy : y*y=0)
    (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) (hw : w*w=0) (hr : r*r=0) (hs : s*s=0) :
    (U x y z+w+(r+s))*(V x y z t+b*w+c*(r+s))*outerW x y z t w b r s=0 := by
  obtain ⟨hp,hq,hf⟩ := core x y z t hx hy hz ht
  exact pair _ _ _ r s c (single _ _ _ _ _ w b hp hq hf hw) hr hs

-- New four-variable identity, the key to removing two variables from S5.
def L {R : Type u} [CommRing R] (x y z t : R) : R := z+(3+t)*x-(1+t)*y

theorem middle_core {R : Type u} [CommRing R] (x y a b t : R)
    (hx : x*x=0) (hy : y*y=0) (ha : a*a=0) (hb : b*b=0) (ht : t*t+4*t+1=0) :
    U x y (a+b) * V x y (a+b) t * L x y (a+b) t = 0 := by
  unfold U V L
  grind

def middleW {R : Type u} [CommRing R] (x y z t r s d e : R) : R :=
    L x y z t*(r-s)*(d-e)

theorem middle_deletion {R : Type u} [CommRing R] (x y a b t r s d e : R)
    (hx : x*x=0) (hy : y*y=0) (ha : a*a=0) (hb : b*b=0) (ht : t*t+4*t+1=0)
    (hr : r*r=0) (hs : s*s=0) (hd : d*d=0) (he : e*e=0) :
    (U x y (a+b)+(r+s)+(d+e))*(V x y (a+b) t+1*(r+s)+t*t*(d+e))*
      middleW x y (a+b) t r s d e=0 := by
  have h := pair _ _ _ r s 1 (middle_core x y a b t hx hy ha hb ht) hr hs
  exact pair _ _ _ d e (t*t) h hd he

-- Exact literal model: a+b*t, t^2=-4*t-1. Squarefree monomials use masks.
structure C where
  re : Int
  im : Int
  deriving DecidableEq, BEq, Repr

def cz : C := ⟨0,0⟩
def co : C := ⟨1,0⟩
def ct : C := ⟨0,1⟩
def ca (a b : C) : C := ⟨a.re+b.re,a.im+b.im⟩
def cn (a : C) : C := ⟨-a.re,-a.im⟩
def cm (a b : C) : C := ⟨a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re-4*a.im*b.im⟩
abbrev Poly := List (Nat × C)
def atom (m : Nat) (c : C) : Poly := [(m,c)]
def xvar (i : Nat) : Poly := atom (2^i) co
def sumVars (is : List Nat) : Poly := is.flatMap xvar
def scale (c : C) (p : Poly) : Poly := p.map (fun t => (t.1,cm c t.2))
def neg (p : Poly) : Poly := p.map (fun t => (t.1,cn t.2))
def mul (p q : Poly) : Poly := p.flatMap (fun x => q.filterMap (fun y =>
  if x.1 &&& y.1 == 0 then some (x.1 ||| y.1,cm x.2 y.2) else none))
def coeff (p : Poly) (m : Nat) : C := p.foldl (fun c t => if t.1 == m then ca c t.2 else c) cz
def isZero (p : Poly) : Bool := ((p.map Prod.fst).eraseDups).all (fun m => coeff p m == cz)
def deg (m : Nat) : Nat := ((List.range 9).filter (Nat.testBit m)).length

def ratio (i : Nat) : C := if i<3 then co else if i<6 then cm ct ct else ct
def rem (i : Nat) (l : List Nat) : List Nat := l.filter (· != i)
def A (i : Nat) := rem i [0,1,2]
def B (i : Nat) := rem i [3,4,5]
def Z (i : Nat) := rem i [6,7,8]
def xi (i : Nat) := (A i).head!
def yi (i : Nat) := (B i).head!
def wi (i : Nat) := if i<3 then (A i)[1]! else (B i)[1]!
def outerPair (i : Nat) := if i<3 then (B i).drop 1 else (A i).drop 1
def diff (l : List Nat) := xvar l.head! ++ neg (xvar l[1]!)
def f (i : Nat) := mul (sumVars (Z i))
  (scale (ca co ct) (xvar (xi i)) ++ scale (cm ct (ca co ct)) (xvar (yi i)) ++ scale (cn ct) (sumVars (Z i)))
def p (i : Nat) := scale ⟨1,2⟩ (xvar (xi i) ++ neg (xvar (yi i))) ++ scale (cn ct) (sumVars (Z i))
def q (i : Nat) := scale ⟨-7,-2⟩ (xvar (xi i)) ++ scale ⟨1,2⟩ (xvar (yi i)) ++ neg (sumVars (Z i))
def witness (i : Nat) : Poly := if i<6 then
    mul (f i ++ neg (mul (xvar (wi i)) (p i ++ scale (ratio (wi i)) (q i)))) (diff (outerPair i))
  else mul (mul (sumVars (Z i) ++ scale ⟨3,1⟩ (xvar (xi i)) ++ scale ⟨-1,-1⟩ (xvar (yi i)))
    (diff ((A i).drop 1))) (diff ((B i).drop 1))
def witnessMask (i : Nat) := if i<6 then 2^(Z i).head!+2^(Z i)[1]!+2^(outerPair i).head!
  else 2^(Z i).head!+2^(A i)[1]!+2^(B i)[1]!
def uRestr (i : Nat) := sumVars (rem i (List.range 9))
def vRestr (i : Nat) := (rem i (List.range 9)).flatMap (fun j => atom (2^j) (ratio j))
def fullU := sumVars (List.range 9)
def fullV := (List.range 9).flatMap (fun j => atom (2^j) (ratio j))

theorem full_support : (List.range 9).all (fun i => coeff fullU (2^i) != cz && coeff fullV (2^i) != cz) = true := by decide
theorem all_degrees : (List.range 9).all (fun i => (witness i).all (fun term => term.1<512 && deg term.1==3)) = true := by decide
theorem all_avoid_deleted : (List.range 9).all (fun i => (witness i).all (fun term => !(term.1.testBit i))) = true := by decide
theorem all_nonzero : (List.range 9).all (fun i => coeff (witness i) (witnessMask i) == (if i<6 then ⟨0,-2⟩ else co)) = true := by decide


-- Actual ring expressions on the nine original labels, with genuine deletion.
def ratioR {R : Type u} [CommRing R] (t : R) (i : Nat) : R :=
    if i<3 then 1 else if i<6 then t*t else t

def uR {R : Type u} [CommRing R] (X : Nat → R) (i : Nat) : R :=
    (rem i (List.range 9)).foldr (fun j acc => X j+acc) 0

def vR {R : Type u} [CommRing R] (X : Nat → R) (t : R) (i : Nat) : R :=
    (rem i (List.range 9)).foldr (fun j acc => ratioR t j*X j+acc) 0

def zR {R : Type u} [CommRing R] (X : Nat → R) (i : Nat) : R :=
    if i<6 then X ((Z i).head!)+X ((Z i)[1]!)+X ((Z i)[2]!)
    else X ((Z i).head!)+X ((Z i)[1]!)

def witnessR {R : Type u} [CommRing R] (X : Nat → R) (t : R) (i : Nat) : R :=
    if i<6 then outerW (X (xi i)) (X (yi i)) (zR X i) t (X (wi i)) (ratioR t (wi i))
      (X ((outerPair i).head!)) (X ((outerPair i)[1]!))
    else middleW (X (xi i)) (X (yi i)) (zR X i) t (X ((A i)[1]!)) (X ((A i)[2]!))
      (X ((B i)[1]!)) (X ((B i)[2]!))

/-- Universal annihilation for the actual restricted indexed sums, all nine labels. -/
theorem actual_all_deletions {R : Type u} [CommRing R] (X : Nat → R) (t : R)
    (hx : ∀ i : Nat, i<9 → X i*X i=0) (ht : t*t+4*t+1=0) (i : Fin 9) :
    uR X i.val * vR X t i.val * witnessR X t i.val=0 := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have hu : uR X 0 = U (X 1) (X 3) (X 6+X 7+X 8)+X 2+(X 4+X 5) := by
      change (X 1+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 0 = V (X 1) (X 3) (X 6+X 7+X 8) t+1*X 2+(t*t)*(X 4+X 5) := by
      change (1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 0 = outerW (X 1) (X 3) (X 6+X 7+X 8) t (X 2) 1 (X 4) (X 5) := by rfl
    change uR X 0 * vR X t 0 * witnessR X t 0 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 1) (X 3) (X 6+X 7+X 8) t (X 2) 1 (X 4) (X 5) (t*t) (hx 1 (by decide)) (hx 3 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR X 1 = U (X 0) (X 3) (X 6+X 7+X 8)+X 2+(X 4+X 5) := by
      change (X 0+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 1 = V (X 0) (X 3) (X 6+X 7+X 8) t+1*X 2+(t*t)*(X 4+X 5) := by
      change (1*X 0+(1*X 2+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 1 = outerW (X 0) (X 3) (X 6+X 7+X 8) t (X 2) 1 (X 4) (X 5) := by rfl
    change uR X 1 * vR X t 1 * witnessR X t 1 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 0) (X 3) (X 6+X 7+X 8) t (X 2) 1 (X 4) (X 5) (t*t) (hx 0 (by decide)) (hx 3 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR X 2 = U (X 0) (X 3) (X 6+X 7+X 8)+X 1+(X 4+X 5) := by
      change (X 0+(X 1+(X 3+(X 4+(X 5+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 2 = V (X 0) (X 3) (X 6+X 7+X 8) t+1*X 1+(t*t)*(X 4+X 5) := by
      change (1*X 0+(1*X 1+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 2 = outerW (X 0) (X 3) (X 6+X 7+X 8) t (X 1) 1 (X 4) (X 5) := by rfl
    change uR X 2 * vR X t 2 * witnessR X t 2 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 0) (X 3) (X 6+X 7+X 8) t (X 1) 1 (X 4) (X 5) (t*t) (hx 0 (by decide)) (hx 3 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 1 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR X 3 = U (X 0) (X 4) (X 6+X 7+X 8)+X 5+(X 1+X 2) := by
      change (X 0+(X 1+(X 2+(X 4+(X 5+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 3 = V (X 0) (X 4) (X 6+X 7+X 8) t+(t*t)*X 5+1*(X 1+X 2) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 3 = outerW (X 0) (X 4) (X 6+X 7+X 8) t (X 5) (t*t) (X 1) (X 2) := by rfl
    change uR X 3 * vR X t 3 * witnessR X t 3 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 0) (X 4) (X 6+X 7+X 8) t (X 5) (t*t) (X 1) (X 2) 1 (hx 0 (by decide)) (hx 4 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 5 (by decide)) (hx 1 (by decide)) (hx 2 (by decide))
  · have hu : uR X 4 = U (X 0) (X 3) (X 6+X 7+X 8)+X 5+(X 1+X 2) := by
      change (X 0+(X 1+(X 2+(X 3+(X 5+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 4 = V (X 0) (X 3) (X 6+X 7+X 8) t+(t*t)*X 5+1*(X 1+X 2) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 5+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 4 = outerW (X 0) (X 3) (X 6+X 7+X 8) t (X 5) (t*t) (X 1) (X 2) := by rfl
    change uR X 4 * vR X t 4 * witnessR X t 4 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 0) (X 3) (X 6+X 7+X 8) t (X 5) (t*t) (X 1) (X 2) 1 (hx 0 (by decide)) (hx 3 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 5 (by decide)) (hx 1 (by decide)) (hx 2 (by decide))
  · have hu : uR X 5 = U (X 0) (X 3) (X 6+X 7+X 8)+X 4+(X 1+X 2) := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 6+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 5 = V (X 0) (X 3) (X 6+X 7+X 8) t+(t*t)*X 4+1*(X 1+X 2) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 4+(t*X 6+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 5 = outerW (X 0) (X 3) (X 6+X 7+X 8) t (X 4) (t*t) (X 1) (X 2) := by rfl
    change uR X 5 * vR X t 5 * witnessR X t 5 = 0
    rw [hu,hv,hw]
    exact outer_deletion (X 0) (X 3) (X 6+X 7+X 8) t (X 4) (t*t) (X 1) (X 2) 1 (hx 0 (by decide)) (hx 3 (by decide)) (triple (X 6) (X 7) (X 8) (hx 6 (by decide)) (hx 7 (by decide)) (hx 8 (by decide))) ht (hx 4 (by decide)) (hx 1 (by decide)) (hx 2 (by decide))
  · have hu : uR X 6 = U (X 0) (X 3) (X 7+X 8)+(X 1+X 2)+(X 4+X 5) := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 7+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 6 = V (X 0) (X 3) (X 7+X 8) t+1*(X 1+X 2)+t*t*(X 4+X 5) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 7+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 6 = middleW (X 0) (X 3) (X 7+X 8) t (X 1) (X 2) (X 4) (X 5) := by rfl
    change uR X 6 * vR X t 6 * witnessR X t 6 = 0
    rw [hu,hv,hw]
    exact middle_deletion (X 0) (X 3) (X 7) (X 8) t (X 1) (X 2) (X 4) (X 5) (hx 0 (by decide)) (hx 3 (by decide)) (hx 7 (by decide)) (hx 8 (by decide)) ht (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR X 7 = U (X 0) (X 3) (X 6+X 8)+(X 1+X 2)+(X 4+X 5) := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 6+(X 8+0)))))))) = _
      unfold U; grind
    have hv : vR X t 7 = V (X 0) (X 3) (X 6+X 8) t+1*(X 1+X 2)+t*t*(X 4+X 5) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 8+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 7 = middleW (X 0) (X 3) (X 6+X 8) t (X 1) (X 2) (X 4) (X 5) := by rfl
    change uR X 7 * vR X t 7 * witnessR X t 7 = 0
    rw [hu,hv,hw]
    exact middle_deletion (X 0) (X 3) (X 6) (X 8) t (X 1) (X 2) (X 4) (X 5) (hx 0 (by decide)) (hx 3 (by decide)) (hx 6 (by decide)) (hx 8 (by decide)) ht (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))
  · have hu : uR X 8 = U (X 0) (X 3) (X 6+X 7)+(X 1+X 2)+(X 4+X 5) := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+0)))))))) = _
      unfold U; grind
    have hv : vR X t 8 = V (X 0) (X 3) (X 6+X 7) t+1*(X 1+X 2)+t*t*(X 4+X 5) := by
      change (1*X 0+(1*X 1+(1*X 2+((t*t)*X 3+((t*t)*X 4+((t*t)*X 5+(t*X 6+(t*X 7+0)))))))) = _
      unfold V; grind
    have hw : witnessR X t 8 = middleW (X 0) (X 3) (X 6+X 7) t (X 1) (X 2) (X 4) (X 5) := by rfl
    change uR X 8 * vR X t 8 * witnessR X t 8 = 0
    rw [hu,hv,hw]
    exact middle_deletion (X 0) (X 3) (X 6) (X 7) t (X 1) (X 2) (X 4) (X 5) (hx 0 (by decide)) (hx 3 (by decide)) (hx 6 (by decide)) (hx 7 (by decide)) ht (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide))

#print axioms actual_all_deletions
#print axioms core
#print axioms single
#print axioms pair
#print axioms triple
#print axioms outer_deletion
#print axioms middle_core
#print axioms middle_deletion
#print axioms full_support
#print axioms all_degrees
#print axioms all_avoid_deleted
#print axioms all_nonzero
end YuS5Nine
