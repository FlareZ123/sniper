import Std
namespace IntegralLorentz114
open Lean.Grind

-- Matrix coordinates for the integral split order and its index-two lattice.
structure Mat (R : Type) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

def mul [CommRing R] (A B : Mat R) : Mat R :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def det [CommRing R] (A : Mat R) := A.a*A.d-A.b*A.c
def adj [CommRing R] (A : Mat R) : Mat R := ⟨A.d,-A.b,-A.c,A.a⟩
def scale [CommRing R] (u : R) (A : Mat R) : Mat R := ⟨u*A.a,u*A.b,u*A.c,u*A.d⟩
def one [CommRing R] : Mat R := ⟨1,0,0,1⟩
def P [CommRing R] : Mat R := ⟨1,0,1,1⟩
def W [CommRing R] : Mat R := ⟨0,1,2,0⟩

theorem ext {A B : Mat R} (ha : A.a=B.a) (hb : A.b=B.b) (hc : A.c=B.c) (hd : A.d=B.d) : A=B := by
  cases A; cases B; simp_all

theorem det_mul [CommRing R] (A B : Mat R) : det (mul A B)=det A*det B := by
  simp [mul,det]; grind

theorem adj_mul [CommRing R] (A : Mat R) : mul A (adj A)=scale (det A) one := by
  apply ext <;> simp [mul,adj,scale,det,one] <;> grind

theorem edge_coordinate_change [CommRing R] (A : Mat R) :
  mul (mul (adj P) A) P = ⟨A.a+A.b,A.b,A.c+A.d-A.a-A.b,A.d-A.b⟩ := by
  apply ext <;> simp [mul,adj,P] <;> grind

def paired (A : Mat Int) : Prop := A.a%2=A.d%2 ∧ A.b%2=A.c%2
def edgeOrder (A : Mat Int) : Prop := A.c%2=0 ∧ A.a%2=A.d%2

theorem edge_order_iff (A : Mat Int) : paired A ↔ edgeOrder (mul (mul (adj P) A) P) := by
  rw [edge_coordinate_change]
  simp [paired,edgeOrder]
  constructor <;> omega

theorem W_square [CommRing R] : mul (W : Mat R) W = scale 2 one := by
  apply ext <;> simp [W,mul,scale,one] <;> grind

theorem W_det [CommRing R] : det (W : Mat R) = -2 := by simp [det,W]; grind

-- Exact conjugation by W on the Iwahori-shaped suborder; division by 2 is avoided.
theorem W_conj [CommRing R] (a b c d : R) :
  mul (mul W ⟨a,b,2*c,d⟩) W = scale 2 ⟨d,c,2*b,a⟩ := by
  apply ext <;> simp [W,mul,scale] <;> grind

theorem W_normalizes_edge_order (a b c d : Int) (h : a%2=d%2) :
  edgeOrder ⟨d,c,2*b,a⟩ := by simp [edgeOrder]; omega

theorem original_W [CommRing R] : mul (mul (P : Mat R) W) (adj P) = ⟨-1,1,1,1⟩ := by
  apply ext <;> simp [P,W,mul,adj] <;> grind

-- Numerator of conjugation by any matrix. The trace-zero lattice is preserved
-- on precisely the integral pairs for which these three images are integral.
def mu [CommRing R] (x t r s : R) : Mat R := ⟨x+s,r-t,r+t,x-s⟩

theorem mu_det [CommRing R] (x t r s : R) : det (mu x t r s)=x*x+t*t-r*r-s*s := by
  simp [det,mu]; grind

theorem mu_injective [Field F] (h2 : (2:F)≠0) (x t r s y u v w : F)
    (h : mu x t r s=mu y u v w) : x=y ∧ t=u ∧ r=v ∧ s=w := by
  have ha := congrArg Mat.a h
  have hb := congrArg Mat.b h
  have hc := congrArg Mat.c h
  have hd := congrArg Mat.d h
  simp [mu] at ha hb hc hd
  have cancel (z : F) (hz : 2*z=0) : z=0 := (Field.of_mul_eq_zero hz).resolve_left h2
  have hx : x-y=0 := cancel _ (by grind)
  have ht : t-u=0 := cancel _ (by grind)
  have hr : r-v=0 := cancel _ (by grind)
  have hs : s-w=0 := cancel _ (by grind)
  grind

-- Primitive matrix-to-coordinate rescaling: the four doubled inverse coordinates
-- are all even exactly when the original matrix belongs to the paired order.
theorem parity_rescale_iff (a b c d : Int) :
    (a+d)%2=0 ∧ (c-b)%2=0 ∧ (b+c)%2=0 ∧ (a-d)%2=0 ↔ paired ⟨a,b,c,d⟩ := by
  simp [paired]; omega

-- Unimodularity modulo an arbitrary odd prime is not needed for this identity:
-- rank-one cancellation in the primitive-product normal form is controlled by one entry.
theorem smith_middle [CommRing R] (u v a b c d : R) :
    mul (mul ⟨1,0,0,u⟩ ⟨a,b,c,d⟩) ⟨1,0,0,v⟩ = ⟨a,b*v,u*c,u*d*v⟩ := by
  apply ext <;> simp [mul] <;> grind

theorem rank_one_units [Field F] (a b c d : F) (h : a*d-b*c ≠ 0) (ha : a=0) : b≠0 ∧ c≠0 := by
  constructor
  · intro hb; apply h; simp [ha,hb]; grind
  · intro hc; apply h; simp [ha,hc]; grind

#print axioms edge_order_iff
#print axioms W_conj
#print axioms W_normalizes_edge_order
#print axioms original_W
#print axioms mu_injective
#print axioms parity_rescale_iff
#print axioms smith_middle
#print axioms rank_one_units
end IntegralLorentz114
