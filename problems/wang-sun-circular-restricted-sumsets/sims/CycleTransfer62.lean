import Std

/-! Independent arithmetic and finite-image checks for circular restricted
sumsets. The manuscript proves the coefficient formula and applies CN;
this module checks the two-by-two algebra, not multivariate CN. -/
namespace CycleTransfer62
open Lean.Grind

structure Mat (R : Type u) where
  a : R
  b : R
  c : R
  e : R

section Ring
variable {R : Type u} [CommRing R]

def mul (A B : Mat R) : Mat R :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.e,
   A.c*B.a+A.e*B.c, A.c*B.b+A.e*B.e⟩
def scalar (k : R) : Mat R := ⟨k,0,0,k⟩
def det (A : Mat R) : R := A.a*A.e-A.b*A.c
def trace (A : Mat R) : R := A.a+A.e
def M (d : R) : Mat R := ⟨d,-1,d*(d-1),-d⟩
def f (d : R) (B : Mat R) : R := trace (mul (M d) B)

theorem det_mul (A B : Mat R) : det (mul A B) = det A * det B := by
  cases A; cases B; simp [det,mul]; grind

theorem det_M (d : R) : det (M d) = -d := by
  simp [det,M]; grind

theorem square_M (d : R) : mul (M d) (M d) = scalar d := by
  simp [mul,M,scalar]; congr <;> grind

theorem trace_formula (d : R) (B : Mat R) :
    f d B = B.b*d*d+(B.a-B.e-B.b)*d-B.c := by
  cases B; simp [f,trace,mul,M]; grind

theorem first_difference (d : R) (B : Mat R) :
    f d B - f (d-1) B = B.a-B.e+2*(d-1)*B.b := by
  rw [trace_formula,trace_formula]; grind

theorem second_difference (d : R) (B : Mat R) :
    f d B - 2*f (d-1) B + f (d-2) B = 2*B.b := by
  rw [trace_formula,trace_formula,trace_formula]; grind

-- A field of characteristic different from two has the displayed
-- injectivity property, so three consecutive roots force scalarity.
theorem three_roots_scalar (d : R) (B : Mat R)
    (h2 : ∀ x : R, 2*x=0 → x=0)
    (h0 : f d B=0) (h1 : f (d-1) B=0) (hm : f (d-2) B=0) :
    B = scalar B.e := by
  have hd := second_difference d B
  rw [h0,h1,hm] at hd
  have hb : B.b=0 := h2 _ (by grind)
  have hf := first_difference d B
  rw [h0,h1,hb] at hf
  have ha : B.a=B.e := by grind
  have hc : B.c=0 := by
    rw [trace_formula,hb,ha] at h0
    grind
  cases B
  simp_all [scalar]

-- If two consecutive roots vanish, the determinant is a sum of squares
-- with nonnegative second coefficient whenever d is a positive integer.
theorem two_roots_det (d : R) (B : Mat R)
    (h0 : f d B=0) (h1 : f (d-1) B=0) :
    det B = (B.e-(d-1)*B.b)^2+(d-1)*B.b^2 := by
  have h := first_difference d B
  rw [h0,h1] at h
  have ha : B.a = B.e-2*(d-1)*B.b := by grind
  rw [trace_formula,ha] at h0
  have hc : B.c = -d*(d-1)*B.b := by grind
  simp only [det]
  rw [ha,hc]
  grind

def scale (k : R) (A : Mat R) : Mat R := ⟨k*A.a,k*A.b,k*A.c,k*A.e⟩

theorem adjacent_M_not_proportional (d k : R) (h : M (d-1)=scale k (M d)) :
    (1:R)=0 := by
  have hb := congrArg Mat.b h
  have ha := congrArg Mat.a h
  simp [M,scale] at hb ha
  have hk : k=1 := by grind
  rw [hk] at ha
  grind

theorem endpoint_nonzero (u v d : R) (h : u+d*v=0) (h' : u+(d-1)*v=0) :
    u=0 ∧ v=0 := by grind

def entry (A : Mat R) (i j : Bool) : R :=
  match i,j with
  | false,false => A.a
  | false,true => A.b
  | true,false => A.c
  | true,true => A.e

def prodM : List (Mat R) → Mat R
  | [] => scalar 1
  | m::ms => mul m (prodM ms)

def pathWeight : List (Mat R) → Bool → Bool → R
  | [],i,j => if i=j then 1 else 0
  | m::ms,i,j => entry m i false*pathWeight ms false j+
                 entry m i true*pathWeight ms true j

theorem prod_entry_pathWeight (ms : List (Mat R)) (i j : Bool) :
    entry (prodM ms) i j=pathWeight ms i j := by
  induction ms generalizing i j with
  | nil => cases i <;> cases j <;> simp [prodM,pathWeight,entry,scalar]
  | cons m ms ih =>
    cases i <;> cases j <;>
      simp only [prodM,pathWeight,entry,mul] <;>
      simp only [← ih,entry]

end Ring

-- Independent literal image in the cyclic group of order seven.
def A (x : Fin 7) : Prop := x.val=0 ∨ x.val=1
def B (x : Fin 7) : Prop := x.val=0 ∨ x.val=1 ∨ x.val=3 ∨ x.val=4
def C (x : Fin 7) : Prop := x.val=3 ∨ x.val=4 ∨ x.val=6
def D (x : Fin 7) : Prop := x.val=0 ∨ x.val=1 ∨ x.val=3 ∨ x.val=4 ∨ x.val=6
instance (x : Fin 7) : Decidable (A x) := inferInstanceAs (Decidable (_ ∨ _))
instance (x : Fin 7) : Decidable (B x) := inferInstanceAs (Decidable (_ ∨ _))
instance (x : Fin 7) : Decidable (C x) := inferInstanceAs (Decidable (_ ∨ _))
instance (x : Fin 7) : Decidable (D x) := inferInstanceAs (Decidable (_ ∨ _))

def image (s : Fin 7) : Prop := ∃ x y z w : Fin 7,
  A x ∧ B y ∧ C z ∧ D w ∧ x≠y ∧ y≠z ∧ z≠w ∧ w≠x ∧ x+y+z+w=s

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_image : ∀ s : Fin 7, image s ↔ s≠2 := by
  unfold image
  decide

#print axioms det_mul
#print axioms det_M
#print axioms square_M
#print axioms trace_formula
#print axioms first_difference
#print axioms second_difference
#print axioms three_roots_scalar
#print axioms two_roots_det
#print axioms adjacent_M_not_proportional
#print axioms endpoint_nonzero
#print axioms prod_entry_pathWeight
#print axioms exact_image
end CycleTransfer62
