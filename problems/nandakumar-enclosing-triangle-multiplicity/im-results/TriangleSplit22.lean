import Std

/-! Rational algebra for the all-order exact-multiplicity splitting construction.
The geometric continuity, support-line argument, and finite-shape separation
are proved in the accompanying manuscript, not asserted as Lean theorems. -/
namespace TriangleSplit22

-- N has rows (1,-1), (-1,-1); p_+ = (1/2,-1/2),
-- p_- = (-1/2,-1/2). Rotate by (c,-s;s,c).
theorem rotated_midpoint_plus (c s : Rat) :
    let x := (c+s)/2
    let y := (s-c)/2
    x-y=c ∧ -x-y = -s := by grind

theorem rotated_midpoint_minus (c s : Rat) :
    let x := (s-c)/2
    let y := (-s-c)/2
    (-x-y=c ∧ x-y=s) := by grind

-- Rotated flush normals are (c+s,s-c), (s-c,-s-c).
theorem determinant_both (c s : Rat) (h : c*c+s*s = 1) :
    (c+s)*(-s-c)-(s-c)*(s-c) = -2 := by grind

theorem determinant_mixed_left (c s : Rat) :
    (c+s)*(-1)-(s-c)*(-1) = -2*c := by grind

theorem determinant_mixed_right (c s : Rat) :
    (-s-c)-(-1)*(s-c) = -2*c := by grind

-- Linear change of one flush line about its fixed pivot.
theorem determinant_retune (a b c d p q t : Rat) :
    (a+t*p)*d-(b+t*q)*c=(a*d-b*c)+t*(p*d-q*c) := by grind

theorem pivot_direction (x y c d : Rat) :
    (-y)*x+x*y=0 ∧ (-y)*d-x*c= -(x*c+y*d) := by grind

theorem determinant_covariance (a b c d x y u v : Rat) :
    (a*x+b*y)*(c*u+d*v)-(c*x+d*y)*(a*u+b*v)
      = (a*d-b*c)*(x*v-y*u) := by grind

theorem area_determinant (a b c d x y u v : Rat)
    (h1 : a*x+b*y=1) (h2 : c*x+d*y=1)
    (h3 : a*u+b*v=1) (h4 : c*u+d*v= -1) :
    (a*d-b*c)*(x*v-y*u)= -2 := by
  have h := determinant_covariance a b c d x y u v
  rw [h1,h2,h3,h4] at h
  grind

-- The one-parameter rational affine shape separator:
-- squared length under ((1+e,e^2),(0,1)).
theorem shape_polynomial (x y e : Rat) :
    ((1+e)*x+e*e*y)*((1+e)*x+e*e*y)+y*y
    = x*x+y*y+2*e*x*x+e*e*(x*x+2*x*y)+2*e*e*e*x*y+e*e*e*e*y*y := by grind

theorem fixed_base_defect (H h : Rat) : H*H-4*h*(H-h)=(H-2*h)*(H-2*h) := by grind

-- Exact homogeneous-integer certificate for the rational 8-gon seed.
structure Pt where
  x : Int
  y : Int
  z : Int
  deriving Repr, Inhabited
structure Line where
  a : Int
  b : Int
  c : Int
  deriving Repr, Inhabited

def pos (x y z : Int) : Pt := if z<0 then ⟨-x,-y,-z⟩ else ⟨x,y,z⟩
def meet (L M : Line) : Pt := pos (L.c*M.b-L.b*M.c) (L.a*M.c-L.c*M.a) (L.a*M.b-L.b*M.a)
def add (p q : Pt) : Pt := ⟨p.x*q.z+q.x*p.z,p.y*q.z+q.y*p.z,p.z*q.z⟩
def neg (p : Pt) : Pt := ⟨-p.x,-p.y,p.z⟩
def mid (p q : Pt) : Pt := let t:=add p q; ⟨t.x,t.y,2*t.z⟩
def same (p q : Pt) : Bool := p.x*q.z==q.x*p.z && p.y*q.z==q.y*p.z
def slack (L : Line) (p : Pt) : Int := L.c*p.z-L.a*p.x-L.b*p.y
def dx (p q : Pt) : Int := q.x*p.z-p.x*q.z
def dy (p q : Pt) : Int := q.y*p.z-p.y*q.z
def orient (p q r : Pt) : Int := dx p q*dy p r-dy p q*dx p r
def inrel (p a b : Pt) : Bool := orient a b p == 0 && dx p a*dx p b+dy p a*dy p b<0

def ls : Array Line := #[⟨7,3,7⟩,⟨309,821,821⟩,⟨-197,443,443⟩,⟨-7,3,7⟩,
                         ⟨-219,-101,219⟩,⟨-359,-871,871⟩,⟨207,-433,433⟩,⟨423,-167,423⟩]
def getL (i : Nat) : Line := ls[i]!
def V (i : Nat) : Pt := meet (getL ((i+7)%8)) (getL i)
def W (k : Nat) : Pt := V ((2*k+6)%8)
def T (k : Nat) : Pt × Pt × Pt :=
  let l:=getL (2*k); let m:=getL ((2*k+3)%8); let w:=W k
  let p:=meet l m
  let d:=meet ⟨l.a*w.z,l.b*w.z,slack l w⟩ ⟨m.a*w.z,m.b*w.z,-slack m w⟩
  (p,add w d,add w (neg d))

def checkConvex : Bool := (List.range 8).all fun i =>
  (V i).z>0 && orient (V i) (V ((i+1)%8)) (V ((i+2)%8))>0 &&
  (List.range 8).all (fun j => if j==i || j==(i+1)%8 then slack (getL i) (V j)==0 else slack (getL i) (V j)>0)

def checkPair (k : Nat) : Bool :=
  let i:=2*k; let j:=(i+3)%8; let (p,u,v):=T k; let w:=W k
  p.z>0 && u.z>0 && v.z>0 &&
  inrel (mid p u) (V i) (V ((i+1)%8)) && inrel (mid p v) (V j) (V ((j+1)%8)) &&
  same (mid u v) w && orient u v p != 0 &&
  (List.range 8).all (fun q => if same (V q) w then orient u v (V q)==0 else orient u v (V q)*orient u v p>0)

def checkArea (k : Nat) : Bool :=
  let (p,u,v):=T k
  -- doubled area = |orient|/(p.z*p.z*u.z*v.z) = 200/21.
  (orient p u v).natAbs * 21 == (p.z*p.z*u.z*v.z).natAbs * 200

-- Squared Euclidean side-length sum as numerator and positive denominator.
def sq (p q : Pt) : Int × Int := (dx p q*dx p q+dy p q*dy p q,p.z*p.z*q.z*q.z)
def plus (a b : Int × Int) : Int × Int := (a.1*b.2+b.1*a.2,a.2*b.2)
def sig (k : Nat) : Int × Int := let (p,u,v):=T k; plus (plus (sq p u) (sq u v)) (sq v p)
def distinctSig : Bool := (List.range 4).all fun i => (List.range 4).all fun j =>
  if i==j then true else (sig i).1*(sig j).2 != (sig j).1*(sig i).2

theorem seed_convex : checkConvex = true := by decide
theorem seed_midpoint_contacts : (List.range 4).all checkPair = true := by decide
theorem seed_equal_area : (List.range 4).all checkArea = true := by decide
theorem seed_noncongruent : distinctSig = true := by decide
theorem seed_contact_independent : (List.range 8).all (fun i =>
    !( (List.range 4).any (fun k => same (V i) (W k)) &&
       (List.range 4).any (fun k => same (V ((i+1)%8)) (W k)) )) = true := by decide

theorem seed_partition : (List.range 8).all (fun i =>
    ((List.range 4).flatMap (fun k => [2*k,(2*k+3)%8])).count i == 1) = true := by decide

#print axioms rotated_midpoint_plus
#print axioms rotated_midpoint_minus
#print axioms determinant_both
#print axioms determinant_mixed_left
#print axioms determinant_mixed_right
#print axioms determinant_retune
#print axioms pivot_direction
#print axioms determinant_covariance
#print axioms area_determinant
#print axioms shape_polynomial
#print axioms fixed_base_defect
#print axioms seed_convex
#print axioms seed_midpoint_contacts
#print axioms seed_equal_area
#print axioms seed_noncongruent
#print axioms seed_contact_independent
#print axioms seed_partition
end TriangleSplit22
