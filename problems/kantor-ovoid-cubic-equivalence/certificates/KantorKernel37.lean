import Lean
open Lean.Grind

namespace KantorKernel37
variable {K : Type} [CommRing K] [IsCharP K 2]

def N (x y : K) : K := x^2+x*y+y^2
def F1 (x y z : K) : K := x+N y z
def F2 (x y z : K) : K := y^3+z^3+x*z
def F3 (x y z : K) : K := z^3+y^2*z+y*z^2+x*y

def G1 (a c x y z : K) : K := F1 x y z+c*y+a*z
def G2 (C D b c x y z : K) : K := F2 x y z+C*y^2+(C+D)*z^2+c*x+C^2*y+b*z
def G3 (C D a b x y z : K) : K := F3 x y z+(C+D)*y^2+D*z^2+a*x+b*y+D^2*z

def PF (x y z U V W : K) : K :=
  U*(F1 (x+U) (y+V) (z+W)+F1 x y z)+
  V*(F2 (x+U) (y+V) (z+W)+F2 x y z)+
  W*(F3 (x+U) (y+V) (z+W)+F3 x y z)
def PG (C D a b c x y z U V W : K) : K :=
  U*(G1 a c (x+U) (y+V) (z+W)+G1 a c x y z)+
  V*(G2 C D b c (x+U) (y+V) (z+W)+G2 C D b c x y z)+
  W*(G3 C D a b (x+U) (y+V) (z+W)+G3 C D a b x y z)

set_option maxHeartbeats 2000000 in
theorem kernelDifference (C D a b c x y z U V W : K) :
    PG C D a b c x y z U V W = PF x y z U V W +
      (C*V+D*W)^2 + (C*V+D*W)*N V W := by
  unfold PG PF G1 G2 G3 F1 F2 F3 N
  grind

set_option maxHeartbeats 2000000 in
theorem kernelTranslation (r s t x y z U V W : K) :
    PF (x+r) (y+s) (z+t) U V W = PF x y z U V W +
      ((V+W)*s+W*t)^2 + ((V+W)*s+W*t)*N V W := by
  unfold PF F1 F2 F3 N
  grind

theorem familyKernel (C D a b c x y z U V W : K) :
    PG C D a b c x y z U V W = PF x (y+C) (z+(C+D)) U V W := by
  rw [kernelDifference]
  have h := kernelTranslation (0:K) C (C+D) x y z U V W
  have h0 : x + (0:K) = x := by grind
  rw [h0] at h
  grind

-- No polynomial hypothesis: a zero pairing difference determines an alternating shear.
set_option maxHeartbeats 2000000 in
theorem arbitraryRigidity (H1 H2 H3 : K → K → K → K)
    (h1 : H1 0 0 0=0) (h2 : H2 0 0 0=0) (h3 : H3 0 0 0=0)
    (h : ∀ x y z X Y Z : K,
      (x+X)*(H1 x y z+H1 X Y Z)+(y+Y)*(H2 x y z+H2 X Y Z)+
      (z+Z)*(H3 x y z+H3 X Y Z)=0) (x y z : K) :
    H1 x y z = H2 1 0 0*y+H3 1 0 0*z ∧
    H2 x y z = H2 1 0 0*x+H3 0 1 0*z ∧
    H3 x y z = H3 1 0 0*x+H3 0 1 0*y := by
  have p := h x y z 0 0 0
  have e1 := h 1 0 0 0 0 0
  have e2 := h 0 1 0 0 0 0
  have e3 := h 0 0 1 0 0 0
  have p1 := h x y z 1 0 0
  have p2 := h x y z 0 1 0
  have p3 := h x y z 0 0 1
  have c12 := h 1 0 0 0 1 0
  have c13 := h 1 0 0 0 0 1
  have c23 := h 0 1 0 0 0 1
  constructor
  · grind
  constructor <;> grind

-- All normalized affine translations followed by alternating output shears.
set_option maxHeartbeats 2000000 in
theorem translationParameters (r s t A B E x y z : K) :
    F1 (x+r) (y+s) (z+t)+F1 r s t+A*y+B*z = G1 (s+B) (t+A) x y z ∧
    F2 (x+r) (y+s) (z+t)+F2 r s t+A*x+E*z =
      G2 s (s+t) (t^2+r+E) (t+A) x y z ∧
    F3 (x+r) (y+s) (z+t)+F3 r s t+B*x+E*y =
      G3 s (s+t) (s+B) (t^2+r+E) x y z := by
  unfold G1 G2 G3 F1 F2 F3 N
  constructor
  · grind
  constructor <;> grind

section FieldCase
variable {L : Type} [Field L] [IsCharP L 2]

-- Evaluating a quadratic at 1 and at a third field element determines its coefficients.
theorem quadraticCoefficient (a b w : L) (hw0 : w ≠ 0) (hw1 : w ≠ 1)
    (h1 : a+b=0) (h2 : a*w^2+b*w=0) : a=0 ∧ b=0 := by
  have hw : w+1 ≠ 0 := by grind
  have hp : a*w*(w+1)=0 := by grind
  have hz : w*(w+1) ≠ 0 := by grind
  grind

-- A five-parameter family pointwise equals the canonical graph only at zero parameters
-- over fields with more than two elements. It suffices to evaluate four test points.
theorem parameterUniqueness (C D a b c w : L) (hw0 : w ≠ 0) (hw1 : w ≠ 1)
    (h : ∀ x y z : L, G1 a c x y z=F1 x y z ∧
      G2 C D b c x y z=F2 x y z ∧ G3 C D a b x y z=F3 x y z) :
    C=0 ∧ D=0 ∧ a=0 ∧ b=0 ∧ c=0 := by
  have hy := h 0 1 0
  have hz := h 0 0 1
  have hyw := h 0 w 0
  have hzw := h 0 0 w
  unfold G1 G2 G3 at hy hz hyw hzw
  have hc : c=0 := by grind
  have ha : a=0 := by grind
  have hC1 : C+C^2=0 := by grind
  have hC2 : C*w^2+C^2*w=0 := by grind
  have hC := (quadraticCoefficient C (C^2) w hw0 hw1 hC1 hC2).1
  have hD1 : D+D^2=0 := by grind
  have hD2 : D*w^2+D^2*w=0 := by grind
  have hD := (quadraticCoefficient D (D^2) w hw0 hw1 hD1 hD2).1
  grind
end FieldCase

-- The only parameter collapse in the two-element field, represented here by x²=x.
theorem binaryParameterCollapse (C D a b c : K) (hb : ∀ x : K, x^2=x) :
    (∀ x y z : K, G1 a c x y z=F1 x y z ∧
      G2 C D b c x y z=F2 x y z ∧ G3 C D a b x y z=F3 x y z) ↔
    a=0 ∧ c=0 ∧ b=C+D := by
  constructor
  · intro h
    have hy := h 0 1 0
    have hz := h 0 0 1
    have hC := hb C
    have hD := hb D
    unfold G1 G2 G3 at hy hz
    grind
  · rintro ⟨ha,hc,he⟩ x y z
    have hC := hb C
    have hD := hb D
    have hy := hb y
    have hz := hb z
    unfold G1 G2 G3
    constructor
    · grind
    constructor <;> grind

structure P8 (K : Type) where
  s : K
  x : K
  y : K
  z : K
  p : K
  q : K
  r : K
  t : K

def Q (v : P8 K) : K := v.s*v.t+v.x*v.p+v.y*v.q+v.z*v.r

def tr (h1 h2 h3 k1 k2 k3 : K) (v : P8 K) : P8 K :=
  ⟨v.s,v.x+v.s*h1,v.y+v.s*h2,v.z+v.s*h3,
    v.p+v.s*k1,v.q+v.s*k2,v.r+v.s*k3,
    v.t+h1*v.p+h2*v.q+h3*v.r+k1*v.x+k2*v.y+k3*v.z+
      v.s*(h1*k1+h2*k2+h3*k3)⟩

def sh (A B E : K) (v : P8 K) : P8 K :=
  ⟨v.s,v.x,v.y,v.z,v.p+A*v.y+B*v.z,v.q+A*v.x+E*v.z,
    v.r+B*v.x+E*v.y,v.t⟩

theorem translateIsometry (h1 h2 h3 k1 k2 k3 : K) (v : P8 K) :
    Q (tr h1 h2 h3 k1 k2 k3 v)=Q v := by
  cases v
  unfold Q tr
  grind

theorem shearIsometry (A B E : K) (v : P8 K) : Q (sh A B E v)=Q v := by
  cases v
  unfold Q sh
  grind

theorem translateInvolution (h1 h2 h3 k1 k2 k3 : K) (v : P8 K) :
    tr h1 h2 h3 k1 k2 k3 (tr h1 h2 h3 k1 k2 k3 v)=v := by
  cases v
  unfold tr
  congr <;> grind

theorem shearInvolution (A B E : K) (v : P8 K) : sh A B E (sh A B E v)=v := by
  cases v
  unfold sh
  congr <;> grind

#print axioms binaryParameterCollapse
#print axioms translateIsometry
#print axioms shearIsometry
#print axioms translateInvolution
#print axioms shearInvolution
#print axioms quadraticCoefficient
#print axioms parameterUniqueness
#print axioms kernelDifference
#print axioms kernelTranslation
#print axioms familyKernel
#print axioms arbitraryRigidity
#print axioms translationParameters
end KantorKernel37
