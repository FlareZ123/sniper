import Std

/-! Independent algebraic certificate for the nonconstant circumradius step.
It works over every characteristic-zero field via explicit nonzero hypotheses,
not merely rational samples. Euclidean geometry and continuity are external. -/
namespace QuadDegree39
open Lean.Grind

def quad {F : Type} [CommRing F] (a b c x : F) : F :=
  a*x*x+b*x+c

def residual {F : Type} [CommRing F]
    (a b c d e f g h i j k l v x : F) : F :=
  quad a b c x * quad d e f x * quad g h i x - v * quad j k l x * quad j k l x

/-- The sixth forward difference detects exactly the degree-six coefficient.
The square of a quadratic contributes nothing, for every constant v. -/
theorem sixth_difference {F : Type} [CommRing F]
    (a b c d e f g h i j k l v x t : F) :
    let r := residual a b c d e f g h i j k l v
    r (x+6*t)-6*r (x+5*t)+15*r (x+4*t)-20*r (x+3*t)+
      15*r (x+2*t)-6*r (x+t)+r x = 720*a*d*g*t^6 := by
  dsimp [residual, quad]
  grind

/-- A constant radius quotient would give seven zero residuals. This is
impossible with nonzero leading coefficients and nonzero sample spacing. -/
theorem not_seven_zeros {F : Type} [Field F]
    (a b c d e f g h i j k l v x t : F)
    (ha : a ≠ 0) (hd : d ≠ 0) (hg : g ≠ 0) (ht : t ≠ 0)
    (h720 : (720 : F) ≠ 0) :
    ¬ (let r := residual a b c d e f g h i j k l v
       r x=0 ∧ r (x+t)=0 ∧ r (x+2*t)=0 ∧ r (x+3*t)=0 ∧
       r (x+4*t)=0 ∧ r (x+5*t)=0 ∧ r (x+6*t)=0) := by
  intro hz
  rcases hz with ⟨h0,h1,h2,h3,h4,h5,h6⟩
  have hh := sixth_difference a b c d e f g h i j k l v x t
  have hp : (720 : F)*a*d*g*t^6 = 0 := by grind
  have hn : (720 : F)*a*d*g*t^6 ≠ 0 := by
    intro hzero
    have hmul := Field.of_mul_eq_zero hzero
    rcases hmul with hleft | hright
    · rcases Field.of_mul_eq_zero hleft with hleft | hright
      · rcases Field.of_mul_eq_zero hleft with hleft | hright
        · rcases Field.of_mul_eq_zero hleft with hleft | hright
          · exact h720 hleft
          · exact ha hright
        · exact hd hright
      · exact hg hright
    · grind
  exact hn hp

/-- An affine motion in a coordinate plane. -/
structure Motion (F : Type) where
  x : F
  y : F
  vx : F
  vy : F

def lead {F : Type} [CommRing F] (P Q : Motion F) : F :=
  (P.vx-Q.vx)^2+(P.vy-Q.vy)^2

def lin {F : Type} [CommRing F] (P Q : Motion F) : F :=
  2*((P.x-Q.x)*(P.vx-Q.vx)+(P.y-Q.y)*(P.vy-Q.vy))

def con {F : Type} [CommRing F] (P Q : Motion F) : F :=
  (P.x-Q.x)^2+(P.y-Q.y)^2

def sqdist {F : Type} [CommRing F] (P Q : Motion F) (s : F) : F :=
  (P.x+P.vx*s-(Q.x+Q.vx*s))^2 + (P.y+P.vy*s-(Q.y+Q.vy*s))^2

def det {F : Type} [CommRing F] (P Q R : Motion F) (s : F) : F :=
  (Q.x+Q.vx*s-(P.x+P.vx*s))*(R.y+R.vy*s-(P.y+P.vy*s))-
  (Q.y+Q.vy*s-(P.y+P.vy*s))*(R.x+R.vx*s-(P.x+P.vx*s))

def detLead {F : Type} [CommRing F] (P Q R : Motion F) : F :=
  (Q.vx-P.vx)*(R.vy-P.vy)-(Q.vy-P.vy)*(R.vx-P.vx)

def detLin {F : Type} [CommRing F] (P Q R : Motion F) : F :=
  (Q.x-P.x)*(R.vy-P.vy)+(Q.vx-P.vx)*(R.y-P.y)-
  (Q.y-P.y)*(R.vx-P.vx)-(Q.vy-P.vy)*(R.x-P.x)

def detCon {F : Type} [CommRing F] (P Q R : Motion F) : F :=
  (Q.x-P.x)*(R.y-P.y)-(Q.y-P.y)*(R.x-P.x)

theorem sqdist_poly {F : Type} [CommRing F] (P Q : Motion F) (s : F) :
    sqdist P Q s = quad (lead P Q) (lin P Q) (con P Q) s := by
  unfold sqdist quad lead lin con
  grind

theorem det_poly {F : Type} [CommRing F] (P Q R : Motion F) (s : F) :
    det P Q R s = quad (detLead P Q R) (detLin P Q R) (detCon P Q R) s := by
  unfold det quad detLead detLin detCon
  grind

theorem lead_pos {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F] (P Q : Motion F)
    (hne : P.vx ≠ Q.vx ∨ P.vy ≠ Q.vy) : 0 < lead P Q := by
  unfold lead
  rcases hne with hx | hy
  · have hx' : P.vx-Q.vx ≠ 0 := by grind
    have hxp := OrderedRing.sq_pos hx'
    have hyn := OrderedRing.sq_nonneg (a := P.vy-Q.vy)
    grind
  · have hy' : P.vy-Q.vy ≠ 0 := by grind
    have hyp := OrderedRing.sq_pos hy'
    have hxn := OrderedRing.sq_nonneg (a := P.vx-Q.vx)
    grind

/-- The cross-multiplied equal-radius equations for affine motions.  The
circumradius squared times four is v (the determinant is twice area). -/
def circleResidual {F : Type} [CommRing F] (P Q R : Motion F) (v s : F) : F :=
  sqdist P Q s * sqdist Q R s * sqdist R P s - v * det P Q R s * det P Q R s

theorem circleResidual_poly {F : Type} [CommRing F] (P Q R : Motion F) (v s : F) :
    circleResidual P Q R v s = residual
      (lead P Q) (lin P Q) (con P Q) (lead Q R) (lin Q R) (con Q R)
      (lead R P) (lin R P) (con R P) (detLead P Q R) (detLin P Q R) (detCon P Q R) v s := by
  unfold circleResidual residual
  simp only [sqdist_poly, det_poly]

/-- Seven equally spaced positions of three affine planar motions with
pairwise distinct velocities cannot share the same circumradius equation.
This field theorem covers the real-coordinate algebra, without formalizing
that the geometric circumradius satisfies this equation. -/
theorem affine_circumradius_nonconstant {F : Type} [Field F] [LE F] [LT F]
    [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]
    (P Q R : Motion F) (v s t : F)
    (hpq : P.vx ≠ Q.vx ∨ P.vy ≠ Q.vy)
    (hqr : Q.vx ≠ R.vx ∨ Q.vy ≠ R.vy)
    (hrp : R.vx ≠ P.vx ∨ R.vy ≠ P.vy)
    (ht : t ≠ 0) :
    ¬ (let r := circleResidual P Q R v
       r s=0 ∧ r (s+t)=0 ∧ r (s+2*t)=0 ∧ r (s+3*t)=0 ∧
       r (s+4*t)=0 ∧ r (s+5*t)=0 ∧ r (s+6*t)=0) := by
  have ha : lead P Q ≠ 0 := by have := lead_pos P Q hpq; grind
  have hd : lead Q R ≠ 0 := by have := lead_pos Q R hqr; grind
  have hg : lead R P ≠ 0 := by have := lead_pos R P hrp; grind
  have h720 : (720 : F) ≠ 0 := by have := OrderedRing.zero_lt_one (R := F); grind
  have h := not_seven_zeros (lead P Q) (lin P Q) (con P Q)
    (lead Q R) (lin Q R) (con Q R) (lead R P) (lin R P) (con R P)
    (detLead P Q R) (detLin P Q R) (detCon P Q R) v s t ha hd hg ht h720
  simpa only [circleResidual_poly] using h

#print axioms sixth_difference
#print axioms not_seven_zeros
#print axioms sqdist_poly
#print axioms det_poly
#print axioms lead_pos
#print axioms circleResidual_poly
#print axioms affine_circumradius_nonconstant
end QuadDegree39
