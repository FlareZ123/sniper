import Std

namespace FourQuotient95

abbrev V := Int × Int
structure M where
  a : Int
  b : Int
  c : Int
  d : Int

def mul (A B : M) : M :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,
   A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def det (A : M) : Int := A.a*A.d-A.b*A.c
def adj (A : M) : M := ⟨A.d,-A.b,-A.c,A.a⟩
def act (A : M) (v : V) : V := (A.a*v.1+A.b*v.2,A.c*v.1+A.d*v.2)
def wedge (u v : V) : Int := u.1*v.2-u.2*v.1
def shear (n : Int) : M := ⟨1,-n,0,1⟩
def one : M := ⟨1,0,0,1⟩

theorem det_mul (A B : M) : det (mul A B)=det A*det B := by
  cases A; cases B; simp [det,mul]; grind

theorem det_adj (A : M) : det (adj A)=det A := by
  cases A; simp [det,adj]; grind

theorem adj_left (A : M) (h : det A=1) : mul (adj A) A=one := by
  cases A; simp [det,adj,mul,one] at *; grind

theorem adj_right (A : M) (h : det A=1) : mul A (adj A)=one := by
  cases A; simp [det,adj,mul,one] at *; grind

theorem det_shear (n : Int) : det (shear n)=1 := by
  simp [det,shear]

theorem alignment_det (R S : M) (n : Int) (hR : det R=1) (hS : det S=1) :
    det (mul (mul R (shear n)) (adj S))=1 := by
  rw [det_mul,det_mul,det_adj,hR,hS,det_shear]; decide

theorem wedge_act (A : M) (u v : V) : wedge (act A u) (act A v)=det A*wedge u v := by
  cases A; cases u; cases v; simp [wedge,act,det]; grind

theorem action_comp (A B : M) (v : V) : act (mul A B) v=act A (act B v) := by
  cases A; cases B; cases v; simp [act,mul]; constructor <;> grind

theorem inverse_align (R S : M) (n : Int) (hR : det R=1) (hS : det S=1) (v : V) :
    act (mul (mul S (shear (-n))) (adj R)) (act (mul (mul R (shear n)) (adj S)) v)=v := by
  rw [← action_comp]
  cases R; cases S; cases v
  simp [act,mul,shear,adj,det] at *
  constructor <;> grind

-- The x-coordinate numerator for the common-ray gluing is a weighted
-- interpolation. These identities are the cleared-denominator equations
-- for the two prescribed edge lengths.
theorem middle_balance (a b l r : Int) :
    a*((a*l+b*r)-(a+b)*l)=b*((a+b)*r-(a*l+b*r)) := by grind

theorem middle_left (a b l r : Int) :
    (a*l+b*r)-(a+b)*l=b*(r-l) := by grind

theorem middle_right (a b l r : Int) :
    (a+b)*r-(a*l+b*r)=a*(r-l) := by grind

-- Affine deviations on an interior slice obey this identity even after
-- clearing denominators; it permits a single flat direction to bound all
-- vertices, not only the selected generator lifts.
theorem affine_deviation (n k y v f g : Int) :
    k*y+(n-k)*v-(k*f+(n-k)*g)=k*(y-f)+(n-k)*(v-g) := by grind

theorem affine_anchor (n k y v f : Int) :
    k*y+(n-k)*v-(k*f+(n-k)*v)=k*(y-f) := by grind

-- A two-dimensional slack quotient has these cleared-denominator
-- coefficients; one vanishes at each prescribed x-extreme.
theorem left_slack (alpha delta p x : Int) :
    alpha*delta+alpha*(x-p)=alpha*(delta+x-p) := by grind

theorem right_slack (beta p q x : Int) :
    beta*(q-p)-beta*(x-p)=beta*(q-x) := by grind

theorem left_endpoint (alpha delta p : Int) :
    alpha*(delta+(p-delta)-p)=0 := by grind

theorem right_endpoint (beta q : Int) : beta*(q-q)=0 := by grind

#print axioms det_mul
#print axioms det_adj
#print axioms adj_left
#print axioms adj_right
#print axioms det_shear
#print axioms alignment_det
#print axioms wedge_act
#print axioms action_comp
#print axioms inverse_align
#print axioms middle_balance
#print axioms middle_left
#print axioms middle_right
#print axioms affine_deviation
#print axioms affine_anchor
#print axioms left_slack
#print axioms right_slack
#print axioms left_endpoint
#print axioms right_endpoint

end FourQuotient95
