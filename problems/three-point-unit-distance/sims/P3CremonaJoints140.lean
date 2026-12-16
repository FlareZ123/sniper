import Std

set_option warningAsError true
set_option autoImplicit false
set_option maxHeartbeats 2000000

namespace P3CremonaJoints140
open Lean.Grind

/-- The determinant of the three off-diagonal centralizer vectors. -/
def det3 {R : Type} [CommRing R]
    (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def norm3 {R : Type} [CommRing R] (x y z : R) : R :=
    x^3+y^3+z^3-3*x*y*z

theorem transverse_determinant {R : Type} [CommRing R]
    (a b c d : R) :
    let p := a*b-c*d
    let e := b*c^2-a^2*d
    let f := a*d^2-b^2*c
    det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
      (f*p^2) (e^2*p) (e*f^2) =
      norm3 (a*b) (a*d) (b*c) * norm3 (c*d) (a*d) (b*c) := by
  simp only [det3, norm3]
  grind

/-- Cramer's rule, without division, from the two net equations. -/
theorem net_completion {R : Type} [CommRing R]
    (a b c d e f : R)
    (h1 : a*d+c*f+b*e=0) (h2 : b*c+d*e+a*f=0) :
    (a*b-c*d)*e=b*c^2-a^2*d ∧
    (a*b-c*d)*f=a*d^2-b^2*c := by
  constructor <;> grind

/-- The nonzero factorization proves the actual tangent-direction
    determinant nonzero, not just its cleared polynomial identity. -/
theorem transverse_nonzero {R : Type} [Field R]
    (a b c d e f : R)
    (h1 : a*d+c*f+b*e=0) (h2 : b*c+d*e+a*f=0)
    (hn1 : norm3 (a*b) (a*d) (b*c) ≠ 0)
    (hn2 : norm3 (c*d) (a*d) (b*c) ≠ 0) :
    a*b-c*d ≠ 0 ∧
    det3 b (a^2) (a*b^2) d (c^2) (c*d^2) f (e^2) (e*f^2) ≠ 0 := by
  obtain ⟨he,hf⟩ := net_completion a b c d e f h1 h2
  have ht := transverse_determinant a b c d
  dsimp only at ht
  rw [← he, ← hf] at ht
  have hscale :
      det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
        ((a*b-c*d)*f*(a*b-c*d)^2)
        (((a*b-c*d)*e)^2*(a*b-c*d))
        ((a*b-c*d)*e*((a*b-c*d)*f)^2) =
      (a*b-c*d)^3 * det3 b (a^2) (a*b^2) d (c^2) (c*d^2)
        f (e^2) (e*f^2) := by unfold det3; grind
  rw [hscale] at ht
  constructor
  · intro hp
    rw [hp] at ht
    grind
  · intro hd
    rw [hd] at ht
    grind

/-- The three mixed-side determinants supply the three norm factors. -/
theorem mixed_side_determinants {R : Type} [CommRing R]
    (a b c d w : R) (hw : w^2+w+1=0) :
    det3 1 a b 1 (a*w) (b*w^2) 1 c d =
      (w^2-w)*(a*b+w^2*a*d+w*b*c) ∧
    det3 1 a b 1 (a*w) (b*w^2) 1 (c*w) (d*w^2) =
      (w^2-w)*(a*b+w*a*d+w^2*b*c) ∧
    det3 1 a b 1 (a*w) (b*w^2) 1 (c*w^2) (d*w) =
      (w^2-w)*(a*b+a*d+b*c) := by
  unfold det3
  constructor
  · grind
  constructor <;> grind

/-- Two net collinearities with different characters force the two
    scalar equations used in Cramer's rule. -/
theorem net_characters {R : Type} [Field R] (a b c d e f w : R)
    (hw : w^2+w+1=0) (hwneq : w^2 ≠ w)
    (h0 : det3 1 a b 1 c d 1 e f=0)
    (h1 : det3 1 (a*w) (b*w^2) 1 c d 1 (e*w^2) (f*w)=0) :
    a*d+c*f+b*e=0 ∧ b*c+d*e+a*f=0 := by
  have h0' : a*d+c*f+b*e-(b*c+d*e+a*f)=0 := by
    unfold det3 at h0
    grind
  have h1' : w*(a*d+c*f+b*e)-w^2*(b*c+d*e+a*f)=0 := by
    unfold det3 at h1
    grind
  have hs : a*d+c*f+b*e=b*c+d*e+a*f := by grind
  have hz : (w-w^2)*(b*c+d*e+a*f)=0 := by
    rw [hs] at h1'
    grind
  have hn : w-w^2 ≠ 0 := by grind
  have h : b*c+d*e+a*f=0 := by grind
  exact ⟨hs.trans h,h⟩

/-- A scaled cyclic off-diagonal matrix acts on the orbit's three
    vectors by their corresponding third-root eigenvalues. -/
theorem centralizer_eigenvector {R : Type} [CommRing R] (a b w : R)
    (hw : w^3=1) :
    b*(a*w)=(a*b*w)*1 ∧
    a^2*(b*w^2)=(a*b*w)*(a*w) ∧
    a*b^2=(a*b*w)*(b*w^2) := by
  constructor
  · grind
  constructor <;> grind

/-- Norm in the third-root-of-unity Fourier coordinates. -/
theorem norm_factor {R : Type} [CommRing R] (x y z w : R)
    (hw : w^2+w+1=0) :
    norm3 x y z = (x+y+z)*(x+w*y+w^2*z)*(x+w^2*y+w*z) := by
  unfold norm3
  grind

/-- The quadratic map R_1 is an involution up to its scalar factor. -/
def q0 {R : Type} [CommRing R] (x y z : R) : R := x^2-y*z
def q1 {R : Type} [CommRing R] (x y z : R) : R := y^2-x*z
def q2 {R : Type} [CommRing R] (x y z : R) : R := z^2-x*y

theorem cremona_involution {R : Type} [CommRing R] (x y z : R) :
    let u := q0 x y z
    let v := q1 x y z
    let w := q2 x y z
    q0 u v w=x*norm3 x y z ∧
    q1 u v w=y*norm3 x y z ∧
    q2 u v w=z*norm3 x y z := by
  simp only [q0, q1, q2, norm3]
  constructor
  · grind
  constructor <;> grind

/-- The Fourier change conjugates R_1 to (VW,UV,UW), i.e. a
    standard Cremona map followed by swapping the last two coordinates. -/
theorem cremona_fourier {R : Type} [CommRing R] (x y z w : R)
    (hw : w^2+w+1=0) :
    let u := x+y+z
    let v := x+w*y+w^2*z
    let t := x+w^2*y+w*z
    q0 x y z+q1 x y z+q2 x y z=v*t ∧
    q0 x y z+w*q1 x y z+w^2*q2 x y z=u*v ∧
    q0 x y z+w^2*q1 x y z+w*q2 x y z=u*t := by
  simp only [q0,q1,q2]
  constructor
  · grind
  constructor <;> grind

/-- Collision of two completed paths implies equality of label differences.
    Integer residues mod 3 model evaluation of F_3-linear labels at any w. -/
theorem path_label_collision (a b c d e a' c' d' : Int)
    (h1 : (a+b+c)%3=0) (h2 : (d+c+e)%3=0)
    (h3 : (a'+b+c')%3=0) (h4 : (d'+c'+e)%3=0) :
    (a-d)%3=(a'-d')%3 := by omega

/-- Fixed-T light and rich contributions have equal exponent 67/34
    at M=N^(15/17), and the other ES terms are strictly smaller. -/
theorem exponent_light : (7*17+15 : Nat)=2*67 := by decide
-- 7/4 + (15/17)/4 = 67/34.
theorem exponent_rich : (3*102-7*15 : Nat)=3*67 := by decide
-- 3 - 7*(15/17)/6 = 67/34.
theorem exponent_es_secondary1 : (3*17-2*15 : Nat)*2 < 67 := by decide
theorem exponent_es_secondary2 : (3*34-3*15 : Nat) < 67 := by decide
theorem cubic_energy_exponent : (8*4+1 : Nat)=33 := by decide
theorem cubic_stronger : 33 < 34 := by decide

/-- With delta=1/34, weighted joints split at r=N^(34/69).
    Low exponent 3/2+(1-delta/2)*34/69 and high exponent
    2-delta*34/69 both equal 2-1/69. -/
theorem global_split_low : (3*69+67 : Nat)=2*(2*69-1) := by decide
theorem global_split_high : (2*69-1 : Nat)=137 := by decide

#print axioms transverse_determinant
#print axioms net_completion
#print axioms transverse_nonzero
#print axioms mixed_side_determinants
#print axioms net_characters
#print axioms centralizer_eigenvector
#print axioms norm_factor
#print axioms cremona_involution
#print axioms cremona_fourier
#print axioms path_label_collision
#print axioms exponent_light
#print axioms exponent_rich
#print axioms exponent_es_secondary1
#print axioms exponent_es_secondary2
#print axioms cubic_energy_exponent
#print axioms cubic_stronger
#print axioms global_split_low
#print axioms global_split_high

end P3CremonaJoints140
