import Std
open Lean.Grind

namespace YuR630
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All ring identities are universal, not an experiment at a numerical root.
def U {R : Type u} [CommRing R] (x y z : R) : R := x+y+z
def V {R : Type u} [CommRing R] (x y z t : R) : R := x+t*t*y+t*z
def F {R : Type u} [CommRing R] (x y z t : R) : R := z*((1+t)*x+t*(1+t)*y-t*z)
def HU {R : Type u} [CommRing R] (x y z t : R) : R := (1+2*t)*(x-y)-t*z
def HV {R : Type u} [CommRing R] (x y z t : R) : R := (-7-2*t)*x+(1+2*t)*y-z

theorem u_factor {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (ht : t*t+4*t+1=0) :
    U x y z * HU x y z t = F x y z t := by
  unfold U HU F
  grind

theorem v_factor {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (ht : t*t+4*t+1=0) :
    V x y z t * HV x y z t = F x y z t := by
  unfold V HV F
  grind

theorem uv_annihilation {R : Type u} [CommRing R] (x y z t : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) :
    U x y z * V x y z t * F x y z t = 0 := by
  unfold U V F
  grind

-- A common image element in ker(uv) lifts into EVERY eigenspace.
-- This is the exact pair-of-coefficients model of adjoining a square-zero y.
def sqMul {R : Type u} [CommRing R] (p q : R × R) : R × R :=
  (p.1*q.1,p.1*q.2+p.2*q.1)

theorem common_image_lift {R : Type u} [CommRing R]
    (u v f p q a b : R) (hu : u*p=f) (hv : v*q=f) (hf : u*v*f=0) :
    sqMul (sqMul (u,a) (v,b)) (f,-a*p-b*q) = (0,0) := by
  simp [sqMul]
  constructor <;> grind

theorem every_parameter_lift {R : Type u} [CommRing R] (x y z t a b : R)
    (hx : x*x=0) (hy : y*y=0) (hz : z*z*z*z=0) (ht : t*t+4*t+1=0) :
    sqMul (sqMul (U x y z,a) (V x y z t,b))
      (F x y z t,-a*HU x y z t-b*HV x y z t) = (0,0) := by
  exact common_image_lift _ _ _ _ _ _ _
    (u_factor x y z t hx hy ht) (v_factor x y z t hx hy ht)
    (uv_annihilation x y z t hx hy hz ht)

-- Propagation to all higher odd dimensions by adjoining a disjoint pair.
theorem extend_pair {R : Type u} [CommRing R]
    (u v f p q s t c : R) (hu : u*p=f) (hv : v*q=f) (hf : u*v*f=0)
    (hs : s*s=0) (ht : t*t=0) :
    (u+s+t)*(p*(s-t)) = f*(s-t) ∧
    (v+c*(s+t))*(q*(s-t)) = f*(s-t) ∧
    (u+s+t)*(v+c*(s+t))*(f*(s-t))=0 := by
  constructor
  · grind
  constructor <;> grind

-- The exact zero-diagonal symmetric four-by-four determinant expansion.
def det4 {R : Type u} [CommRing R] (p q r s t w : R) : R :=
  p*p*w*w+q*q*t*t+r*r*s*s-2*(p*w*q*t+p*w*r*s+q*t*r*s)

theorem k1_determinant {R : Type u} [CommRing R] (a b c d : R) :
    det4 (c+d) (b+d) (b+c) (a+d) (a+c) (a+b) =
      -4*((a*b+a*c+b*c)*d*d+
        ((a+b+c)*(a*b+a*c+b*c)-3*a*b*c)*d+
        (a+b+c)*a*b*c) := by
  unfold det4
  grind

theorem k1_nonzero_coeff {R : Type u} [CommRing R] (a b c : R)
    (h : 3*a*b*c ≠ 0) :
    ¬ ((a*b+a*c+b*c)=0 ∧
      (a+b+c)*(a*b+a*c+b*c)-3*a*b*c=0) := by
  grind

-- Finite exact squarefree coefficient model over Z[t]/(t^2+4t+1).
-- A monomial mask represents precisely the indicated subset of the six
-- squarefree variables. The two independent parameter degrees model a,b.
structure Q where
  re : Int
  im : Int
  deriving DecidableEq, BEq, Repr

def zero : Q := ⟨0,0⟩
def one : Q := ⟨1,0⟩
def root : Q := ⟨0,1⟩
def qa (x y : Q) : Q := ⟨x.re+y.re,x.im+y.im⟩
def qn (x : Q) : Q := ⟨-x.re,-x.im⟩
def qm (x y : Q) : Q := ⟨x.re*y.re-x.im*y.im,x.re*y.im+x.im*y.re-4*x.im*y.im⟩

structure Key where
  mask : Nat
  a : Nat
  b : Nat
  deriving DecidableEq, BEq, Repr

structure Term where
  key : Key
  c : Q
  deriving DecidableEq, BEq, Repr

abbrev Poly := List Term

def atom (m a b : Nat) (c : Q) : Poly := [⟨⟨m,a,b⟩,c⟩]
def sqvar (i : Nat) : Poly := atom (2^i) 0 0 one
def const (c : Q) : Poly := atom 0 0 0 c
def neg (p : Poly) : Poly := p.map fun x => ⟨x.key,qn x.c⟩
def add (p q : Poly) : Poly := p++q
def mul (p q : Poly) : Poly := p.flatMap fun x => q.filterMap fun y =>
  if x.key.mask &&& y.key.mask == 0 then
    some ⟨⟨x.key.mask ||| y.key.mask,x.key.a+y.key.a,x.key.b+y.key.b⟩,qm x.c y.c⟩
  else none

def coeff (p : Poly) (k : Key) : Q := p.foldl (fun c t => if t.key == k then qa c t.c else c) zero

def isZero (p : Poly) : Bool := p.all fun t => coeff p t.key == zero
def eqPoly (p q : Poly) : Bool := isZero (add p (neg q))
def zeroExtra (p : Poly) : Poly := p.filter fun t => (t.key.mask &&& 32)==0

def deg (m : Nat) : Nat := ((List.range 6).filter fun i => m.testBit i).length

def homogeneous (p : Poly) (d : Nat) : Bool := p.all fun t => (t.key.mask<64) && (deg t.key.mask==d)

def fullSupport (p : Poly) : Bool := (List.range 5).all fun i => !(coeff p ⟨2^i,0,0⟩ == zero)

def xP := sqvar 0
def yP := sqvar 1
def zP := sqvar 2 ++ sqvar 3 ++ sqvar 4
def extra := sqvar 5
def pA := atom 0 1 0 one
def pB := atom 0 0 1 one
def uP := xP++yP++zP
def vP := xP++mul (const (qm root root)) yP++mul (const root) zP
def fP := mul zP (mul (const (qa one root)) xP ++
  mul (const (qm root (qa one root))) yP ++ mul (const (qn root)) zP)
def huP := mul (const ⟨1,2⟩) (xP++neg yP) ++ mul (const (qn root)) zP
def hvP := mul (const ⟨-7,-2⟩) xP ++ mul (const ⟨1,2⟩) yP ++ neg zP
def uExt := uP++mul extra pA
def vExt := vP++mul extra pB
def liftP := fP++neg (mul extra (mul pA huP++mul pB hvP))

theorem root_relation : qa (qa (qm root root) (qm ⟨4,0⟩ root)) one = zero := by decide

theorem f_nonzero_coefficient : coeff fP ⟨12,0,0⟩ = ⟨0,-2⟩ := by decide

theorem f_nonzero : isZero fP = false := by decide

theorem input_full_support : fullSupport uP = true ∧ fullSupport vP = true := by decide

theorem input_and_lift_degrees : homogeneous uP 1 = true ∧ homogeneous vP 1 = true ∧
    homogeneous fP 2 = true ∧ homogeneous huP 1 = true ∧ homogeneous hvP 1 = true ∧
    homogeneous uExt 1 = true ∧ homogeneous vExt 1 = true ∧ homogeneous liftP 2 = true := by decide

theorem exact_u_factor : eqPoly (mul uP huP) fP = true := by decide

theorem exact_v_factor : eqPoly (mul vP hvP) fP = true := by decide

theorem exact_uv_annihilation : isZero (mul (mul uP vP) fP) = true := by decide

theorem exact_lift_restriction : eqPoly (zeroExtra liftP) fP = true := by decide

theorem exact_all_parameter_lift : isZero (mul (mul uExt vExt) liftP) = true := by decide

#print axioms u_factor
#print axioms v_factor
#print axioms uv_annihilation
#print axioms common_image_lift
#print axioms every_parameter_lift
#print axioms extend_pair
#print axioms k1_determinant
#print axioms k1_nonzero_coeff
#print axioms root_relation
#print axioms f_nonzero_coefficient
#print axioms f_nonzero
#print axioms input_full_support
#print axioms input_and_lift_degrees
#print axioms exact_u_factor
#print axioms exact_v_factor
#print axioms exact_uv_annihilation
#print axioms exact_lift_restriction
#print axioms exact_all_parameter_lift
end YuR630
