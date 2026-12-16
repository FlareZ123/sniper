import Std

namespace EighthRoot101

-- All symbolic identities are over arbitrary commutative rings.
def nd {R : Type} [Lean.Grind.CommRing R] (e f x c : R) : R :=
  ((f-e)*x+f*e*c^2-1)^2-4*x*e*(1+f*c)^2

def ld {R : Type} [Lean.Grind.CommRing R] (e f a b x : R) : R :=
  ((1-e*f)*x+f*b^2-e*a^2)^2+4*x*e*(a-f*b)^2

theorem nd_anchor {R : Type} [Lean.Grind.CommRing R] (e f c : R) :
  nd e f (-c) c = (1+e*c)^2*(1+f*c)^2 := by grind [nd]
#print axioms nd_anchor

theorem ld_anchor {R : Type} [Lean.Grind.CommRing R] (e f a b : R) :
  ld e f a b (-(a*b)) = ((e*a-b)*(a-f*b))^2 := by grind [ld]
#print axioms ld_anchor

-- N(e,f,x)/N(e,f,-z) agrees with the indicated representative.
def neq {R : Type} [Lean.Grind.CommRing R] (z x e f u v : R) : Prop :=
  nd e f x z * nd u v (-z) z = nd u v x z * nd e f (-z) z

theorem norm_13 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  neq z x (z^2) (-(z^2)) 1 (-1) := by simp only [neq,nd]; grind
#print axioms norm_13

theorem norm_22 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  neq z x (-1) (-1) (z^2) (z^2) := by simp only [neq,nd]; grind
#print axioms norm_22

theorem norm_23 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  neq z x (-1) (-(z^2)) 1 (z^2) := by simp only [neq,nd]; grind
#print axioms norm_23

theorem norm_33 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  neq z x (-(z^2)) (-(z^2)) 1 1 := by simp only [neq,nd]; grind
#print axioms norm_33

-- L(e,f,x)/L(e,f,-a*b) agrees with the indicated representative.
def leq {R : Type} [Lean.Grind.CommRing R] (z x e f u v : R) : Prop :=
  let a := 1+z
  let b := 1-z^3
  ld e f a b x * ld u v a b (-(a*b)) = ld u v a b x * ld e f a b (-(a*b))

theorem line_11 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  leq z x (z^2) (z^2) 1 (-1) := by simp only [leq,ld]; grind
#print axioms line_11

theorem line_21 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  leq z x (-1) (z^2) 1 (-(z^2)) := by simp only [leq,ld]; grind
#print axioms line_21

theorem line_22 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  leq z x (-1) (-1) (z^2) (-(z^2)) := by simp only [leq,ld]; grind
#print axioms line_22

theorem line_31 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  leq z x (-(z^2)) (z^2) 1 1 := by simp only [leq,ld]; grind
#print axioms line_31

-- Twice the normalized line discriminant is a real polynomial in s=z+z^-1.
def lineForm {R : Type} [Lean.Grind.CommRing R] (z x e f v : R) : Prop :=
  let a := 1+z
  let b := 1-z^3
  2*ld e f a b x = v*ld e f a b (-(a*b))

theorem line_form00 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x 1 1 (-6-4*(z-z^3)-4*x) := by simp only [lineForm,ld]; grind
#print axioms line_form00

theorem line_form01 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x 1 (z^2) (-4*x-x^2) := by simp only [lineForm,ld]; grind
#print axioms line_form01

theorem line_form02 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x 1 (-1) (-2+(-8+4*(z-z^3))*x+(-6+4*(z-z^3))*x^2) := by simp only [lineForm,ld]; grind
#print axioms line_form02

theorem line_form03 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x 1 (-(z^2)) (-4+(-8+4*(z-z^3))*x+(-3+2*(z-z^3))*x^2) := by simp only [lineForm,ld]; grind
#print axioms line_form03

theorem line_form12 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x (z^2) (-1) ((-12+8*(z-z^3))*x+(-17+12*(z-z^3))*x^2) := by simp only [lineForm,ld]; grind
#print axioms line_form12

theorem line_form13 {R : Type} [Lean.Grind.CommRing R] (z x : R) (hz : z^4 = -1) :
  lineForm z x (z^2) (-(z^2)) (-6+4*(z-z^3)+(-12+8*(z-z^3))*x) := by simp only [lineForm,ld]; grind
#print axioms line_form13

-- Sufficient large-field cutoff with six representative polynomials.
-- At most ten roots are excluded, so B=10*32+6*64=704.
theorem cutoff (q : Nat) (hq : 70000 <= q) :
    704 < q ∧ 257^2*q < (q-704)^2 := by
  constructor
  · omega
  · have h1 : 69296 <= q-704 := by omega
    have h2 := Nat.mul_le_mul_left (q-704) h1
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    omega
#print axioms cutoff

end EighthRoot101
