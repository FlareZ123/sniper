import Std
import Lean

namespace SunTwistTransfer111
open Lean.Grind

structure Mat (F : Type) where
  a : F
  b : F
  c : F
  d : F

def mul {F : Type} [CommRing F] (X Y : Mat F) : Mat F :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩
def tr {F : Type} [CommRing F] (X : Mat F) : F := X.a+X.d
def M {F : Type} [CommRing F] (z x : F) : Mat F :=
  ⟨x*z,-1,x*(x-1)*z,-x⟩
def pair {F : Type} [CommRing F] (z S x : F) : Mat F :=
  mul (M z x) (M z (S-x))
def f {F : Type} [CommRing F] (z S x : F) (A : Mat F) : F :=
  tr (mul A (pair z S x))

theorem pair_relation {F : Type} [CommRing F] (z S x : F) :
    z*(pair z S x).d-(pair z S x).a+z*(1-S)*(pair z S x).b = 0 := by
  simp [pair,mul,M]; grind

theorem third_difference {F : Type} [CommRing F] (z S x : F) (A : Mat F) :
    f z S x A - 3*f z S (x-1) A + 3*f z S (x-2) A - f z S (x-3) A =
      -6*z*(z+1)*A.b := by
  simp [f,tr,pair,mul,M]; grind

theorem second_difference {F : Type} [CommRing F] (z S x : F) (A : Mat F)
    (hb : A.b=0) :
    f z S x A - 2*f z S (x-1) A + f z S (x-2) A =
      -2*(z+1)*(z*A.a+A.d) := by
  simp [f,tr,pair,mul,M,hb]; grind

theorem first_difference {F : Type} [CommRing F] (z S x : F) (A : Mat F)
    (hb : A.b=0) (hd : A.d= -z*A.a) :
    f z S x A - f z S (x-1) A =
      (z+1)*(z*(S-1)*A.a-A.c) := by
  simp [f,tr,pair,mul,M,hb,hd]; grind

theorem four_zeros_annihilator {F : Type} [Field F] (z S x : F) (A : Mat F)
    (hz : z ≠ 0) (hplus : z+1 ≠ 0) (h2 : (2:F) ≠ 0) (h6 : (6:F) ≠ 0)
    (h0 : f z S x A=0) (h1 : f z S (x-1) A=0)
    (h'2 : f z S (x-2) A=0) (h3 : f z S (x-3) A=0) :
    A.b=0 ∧ A.d= -z*A.a ∧ A.c=z*(S-1)*A.a := by
  have h := third_difference z S x A
  rw [h0,h1,h'2,h3] at h
  have hb : A.b=0 := by grind
  have h := second_difference z S x A hb
  rw [h0,h1,h'2] at h
  have hd : A.d= -z*A.a := by grind
  have h := first_difference z S x A hb hd
  rw [h0,h1] at h
  have hc : A.c=z*(S-1)*A.a := by grind
  exact ⟨hb,hd,hc⟩

-- If the overlapping pairs each have the annihilator shape, their common
-- outside product cannot exist when the first and third base exponents match.
theorem overlapping_annihilators {F : Type} [Field F] (z a b R u v : F)
    (ha : a ≠ 0) (hv : v ≠ 0) (hz : z ≠ 0) (hz2 : z*z ≠ 1)
    (h12 : -u=z*v)
    (h11 : u*a*z=v*z*(R+1-b))
    (h22 : u*z*(R+1-b)=a*z*v) : False := by
  have hfirst : a*z=b-R-1 := by grind
  have hsecond : z*(b-R-1)=a := by grind
  grind

def det3 {F : Type} [CommRing F] (a b c d e f g h i : F) : F :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 {F : Type} [CommRing F] (A B C D : Mat F) : F :=
  A.a*det3 B.b B.c B.d C.b C.c C.d D.b D.c D.d -
  A.b*det3 B.a B.c B.d C.a C.c C.d D.a D.c D.d +
  A.c*det3 B.a B.b B.d C.a C.b C.d D.a D.b D.d -
  A.d*det3 B.a B.b B.c C.a C.b C.c D.a D.b D.c

theorem exact_two_pair_minor {F : Type} [CommRing F] (z x : F) :
    let A := pair z (2*x-2) x
    let B := pair z (2*x-2) (x-1)
    let C := pair z (2*x-2) (x-2)
    det3 A.b A.c A.d B.b B.c B.d C.b C.c C.d =
      -2*z*(x-2)*(x-1)*(z-1)*(x*(z-1)^2+6*z) := by
  simp [pair,mul,M,det3]; grind

def triple {F : Type} [CommRing F] (z a b c : F) : Mat F :=
  mul (mul (M z a) (M z b)) (M z c)
def J {F : Type} [CommRing F] (z x : F) : F :=
  x*(x*(z-1)^2)^2-x*(x*(z-1)^2)*(z^2-10*z+3)+
  x*(-8*z^3+30*z^2-18*z+2)-12*z^2+4*z

set_option maxHeartbeats 2000000 in
theorem exact_two_triple_minor {F : Type} [CommRing F] (z x : F) :
    det4 (triple z x x (x-2)) (triple z x (x-1) (x-1))
      (triple z (x-1) x (x-1)) (triple z (x-1) (x-1) x) =
    x*z^2*(x-1)^3*(z-1)^2*(x*(z-1)^2+4*z)*J z x := by
  simp [det4,det3,triple,mul,M,J]; grind

theorem exceptional_J {F : Type} [CommRing F] (z x : F)
    (h : x*(z-1)^2+6*z=0) :
    (z-1)^2*J z x= -4*z*(z+2)*(2*z+1) := by
  have hx : x*(z-1)^2= -6*z := by grind
  unfold J
  rw [hx]
  grind

theorem exceptional_linear {F : Type} [CommRing F] (z x : F)
    (h : x*(z-1)^2+6*z=0) (hroot : z+2=0 ∨ 2*z+1=0) :
    3*(3*x-4)=0 := by
  rcases hroot with hroot|hroot <;> grind

theorem saturation_range (n x p : Nat) (hn : 4 ≤ n) (hx : 3 ≤ x)
    (h : n*(x-1)=p+1) : 0<3*x-4 ∧ 3*x-4<p := by
  have hh : 4*(x-1) ≤ n*(x-1) := Nat.mul_le_mul_right (x-1) hn
  omega

#print axioms pair_relation
#print axioms third_difference
#print axioms second_difference
#print axioms first_difference
#print axioms four_zeros_annihilator
#print axioms overlapping_annihilators
#print axioms exact_two_pair_minor
#print axioms exact_two_triple_minor
#print axioms exceptional_J
#print axioms exceptional_linear
#print axioms saturation_range
end SunTwistTransfer111
