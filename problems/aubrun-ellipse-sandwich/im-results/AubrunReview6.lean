import Lean
import Std
namespace AubrunReview6
open Lean.Grind Std
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
set_option linter.unusedSectionVars false

def poly (p0 p1 p2 p3 p4 x : R) : R := p0 + p1*x + p2*x^2 + p3*x^3 + p4*x^4
def dd0 (g : R → R) (a : R) : R := g a

private theorem cancelDifference (x y z : R) (h : x ≠ 0) (he : y = z*x) : y/x = z := by
  rw [Field.div_eq_mul_inv, he]
  have hi := Field.mul_inv_cancel h
  grind
private theorem divPos (a b : R) (ha : 0 < a) (hb : 0 < b) : 0 < a/b := by rw [Field.div_eq_mul_inv]; exact OrderedRing.mul_pos ha (Field.IsOrdered.inv_pos_iff.mpr hb)

def dd1 (g : R → R) (a b : R) : R := (dd0 g b - dd0 g a)/(b-a)

def dd2 (g : R → R) (a b c : R) : R := (dd1 g b c - dd1 g a b)/(c-a)

def dd3 (g : R → R) (a b c d : R) : R := (dd2 g b c d - dd2 g a b c)/(d-a)

def dd4 (g : R → R) (a b c d e : R) : R := (dd3 g b c d e - dd3 g a b c d)/(e-a)

def dd5 (g : R → R) (a b c d e f : R) : R := (dd4 g b c d e f - dd4 g a b c d e)/(f-a)

theorem dd0_poly (p0 p1 p2 p3 p4 a : R)  : dd0 (poly p0 p1 p2 p3 p4) a = p0*1 + p1*(a) + p2*(a*a) + p3*(a*a*a) + p4*(a*a*a*a) := by
  unfold dd0 poly
  grind

theorem dd1_poly (p0 p1 p2 p3 p4 a b : R) (h0 : a < b) : dd1 (poly p0 p1 p2 p3 p4) a b = p1*1 + p2*(a + b) + p3*(a*a + a*b + b*b) + p4*(a*a*a + a*a*b + a*b*b + b*b*b) := by
  unfold dd1
  rw [dd0_poly p0 p1 p2 p3 p4 b , dd0_poly p0 p1 p2 p3 p4 a ]
  apply cancelDifference
  · grind
  · grind

theorem dd2_poly (p0 p1 p2 p3 p4 a b c : R) (h0 : a < b) (h1 : b < c) : dd2 (poly p0 p1 p2 p3 p4) a b c = p2*1 + p3*(a + b + c) + p4*(a*a + a*b + a*c + b*b + b*c + c*c) := by
  unfold dd2
  rw [dd1_poly p0 p1 p2 p3 p4 b c h1, dd1_poly p0 p1 p2 p3 p4 a b h0]
  apply cancelDifference
  · grind
  · grind

theorem dd3_poly (p0 p1 p2 p3 p4 a b c d : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) : dd3 (poly p0 p1 p2 p3 p4) a b c d = p3*1 + p4*(a + b + c + d) := by
  unfold dd3
  rw [dd2_poly p0 p1 p2 p3 p4 b c d h1 h2, dd2_poly p0 p1 p2 p3 p4 a b c h0 h1]
  apply cancelDifference
  · grind
  · grind

theorem dd4_poly (p0 p1 p2 p3 p4 a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : dd4 (poly p0 p1 p2 p3 p4) a b c d e = p4*1 := by
  unfold dd4
  rw [dd3_poly p0 p1 p2 p3 p4 b c d e h1 h2 h3, dd3_poly p0 p1 p2 p3 p4 a b c d h0 h1 h2]
  apply cancelDifference
  · grind
  · grind

theorem dd5_poly (p0 p1 p2 p3 p4 a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : dd5 (poly p0 p1 p2 p3 p4) a b c d e f = 0 := by
  unfold dd5
  rw [dd4_poly p0 p1 p2 p3 p4 b c d e f h1 h2 h3 h4, dd4_poly p0 p1 p2 p3 p4 a b c d e h0 h1 h2 h3]
  grind

def w00 (_a : R) : R := 1

def w10 (a b : R) : R := (w00 a)/(b-a)
def w11 (a b : R) : R := (w00 b)/(b-a)

def w20 (a b c : R) : R := (w10 a b)/(c-a)
def w21 (a b c : R) : R := (w10 b c + w11 a b)/(c-a)
def w22 (a b c : R) : R := (w11 b c)/(c-a)

def w30 (a b c d : R) : R := (w20 a b c)/(d-a)
def w31 (a b c d : R) : R := (w20 b c d + w21 a b c)/(d-a)
def w32 (a b c d : R) : R := (w21 b c d + w22 a b c)/(d-a)
def w33 (a b c d : R) : R := (w22 b c d)/(d-a)

def w40 (a b c d e : R) : R := (w30 a b c d)/(e-a)
def w41 (a b c d e : R) : R := (w30 b c d e + w31 a b c d)/(e-a)
def w42 (a b c d e : R) : R := (w31 b c d e + w32 a b c d)/(e-a)
def w43 (a b c d e : R) : R := (w32 b c d e + w33 a b c d)/(e-a)
def w44 (a b c d e : R) : R := (w33 b c d e)/(e-a)

def w50 (a b c d e f : R) : R := (w40 a b c d e)/(f-a)
def w51 (a b c d e f : R) : R := (w40 b c d e f + w41 a b c d e)/(f-a)
def w52 (a b c d e f : R) : R := (w41 b c d e f + w42 a b c d e)/(f-a)
def w53 (a b c d e f : R) : R := (w42 b c d e f + w43 a b c d e)/(f-a)
def w54 (a b c d e f : R) : R := (w43 b c d e f + w44 a b c d e)/(f-a)
def w55 (a b c d e f : R) : R := (w44 b c d e f)/(f-a)

theorem w00_pos (a : R)  : 0 < w00 a := by
  exact OrderedRing.zero_lt_one

theorem w10_pos (a b : R) (h0 : a < b) : 0 < w10 a b := by
  unfold w10
  apply divPos
  · exact w00_pos a 
  · grind

theorem w11_pos (a b : R) (h0 : a < b) : 0 < w11 a b := by
  unfold w11
  apply divPos
  · exact w00_pos b 
  · grind

theorem w20_pos (a b c : R) (h0 : a < b) (h1 : b < c) : 0 < w20 a b c := by
  unfold w20
  apply divPos
  · exact w10_pos a b h0
  · grind

theorem w21_pos (a b c : R) (h0 : a < b) (h1 : b < c) : 0 < w21 a b c := by
  unfold w21
  apply divPos
  ·
    have hL := w11_pos a b h0
    have hR := w10_pos b c h1
    grind
  · grind

theorem w22_pos (a b c : R) (h0 : a < b) (h1 : b < c) : 0 < w22 a b c := by
  unfold w22
  apply divPos
  · exact w11_pos b c h1
  · grind

theorem w30_pos (a b c d : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) : 0 < w30 a b c d := by
  unfold w30
  apply divPos
  · exact w20_pos a b c h0 h1
  · grind

theorem w31_pos (a b c d : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) : 0 < w31 a b c d := by
  unfold w31
  apply divPos
  ·
    have hL := w21_pos a b c h0 h1
    have hR := w20_pos b c d h1 h2
    grind
  · grind

theorem w32_pos (a b c d : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) : 0 < w32 a b c d := by
  unfold w32
  apply divPos
  ·
    have hL := w22_pos a b c h0 h1
    have hR := w21_pos b c d h1 h2
    grind
  · grind

theorem w33_pos (a b c d : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) : 0 < w33 a b c d := by
  unfold w33
  apply divPos
  · exact w22_pos b c d h1 h2
  · grind

theorem w40_pos (a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : 0 < w40 a b c d e := by
  unfold w40
  apply divPos
  · exact w30_pos a b c d h0 h1 h2
  · grind

theorem w41_pos (a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : 0 < w41 a b c d e := by
  unfold w41
  apply divPos
  ·
    have hL := w31_pos a b c d h0 h1 h2
    have hR := w30_pos b c d e h1 h2 h3
    grind
  · grind

theorem w42_pos (a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : 0 < w42 a b c d e := by
  unfold w42
  apply divPos
  ·
    have hL := w32_pos a b c d h0 h1 h2
    have hR := w31_pos b c d e h1 h2 h3
    grind
  · grind

theorem w43_pos (a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : 0 < w43 a b c d e := by
  unfold w43
  apply divPos
  ·
    have hL := w33_pos a b c d h0 h1 h2
    have hR := w32_pos b c d e h1 h2 h3
    grind
  · grind

theorem w44_pos (a b c d e : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) : 0 < w44 a b c d e := by
  unfold w44
  apply divPos
  · exact w33_pos b c d e h1 h2 h3
  · grind

theorem w50_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w50 a b c d e f := by
  unfold w50
  apply divPos
  · exact w40_pos a b c d e h0 h1 h2 h3
  · grind

theorem w51_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w51 a b c d e f := by
  unfold w51
  apply divPos
  ·
    have hL := w41_pos a b c d e h0 h1 h2 h3
    have hR := w40_pos b c d e f h1 h2 h3 h4
    grind
  · grind

theorem w52_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w52 a b c d e f := by
  unfold w52
  apply divPos
  ·
    have hL := w42_pos a b c d e h0 h1 h2 h3
    have hR := w41_pos b c d e f h1 h2 h3 h4
    grind
  · grind

theorem w53_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w53 a b c d e f := by
  unfold w53
  apply divPos
  ·
    have hL := w43_pos a b c d e h0 h1 h2 h3
    have hR := w42_pos b c d e f h1 h2 h3 h4
    grind
  · grind

theorem w54_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w54 a b c d e f := by
  unfold w54
  apply divPos
  ·
    have hL := w44_pos a b c d e h0 h1 h2 h3
    have hR := w43_pos b c d e f h1 h2 h3 h4
    grind
  · grind

theorem w55_pos (a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) : 0 < w55 a b c d e f := by
  unfold w55
  apply divPos
  · exact w44_pos b c d e f h1 h2 h3 h4
  · grind

theorem dd0_exp (g : R → R) (a : R) : dd0 g a = w00 a * g a := by
  simp [dd0,w00,Semiring.one_mul]

theorem dd1_exp (g : R → R) (a b : R) : dd1 g a b = (- (w10 a b)) * g a + w11 a b * g b := by
  unfold dd1
  rw [dd0_exp g b, dd0_exp g a]
  unfold w10 w11
  simp only [Field.div_eq_mul_inv]
  grind

theorem dd2_exp (g : R → R) (a b c : R) : dd2 g a b c = w20 a b c * g a + (- (w21 a b c)) * g b + w22 a b c * g c := by
  unfold dd2
  rw [dd1_exp g b c, dd1_exp g a b]
  unfold w20 w21 w22
  simp only [Field.div_eq_mul_inv]
  grind

theorem dd3_exp (g : R → R) (a b c d : R) : dd3 g a b c d = (- (w30 a b c d)) * g a + w31 a b c d * g b + (- (w32 a b c d)) * g c + w33 a b c d * g d := by
  unfold dd3
  rw [dd2_exp g b c d, dd2_exp g a b c]
  unfold w30 w31 w32 w33
  simp only [Field.div_eq_mul_inv]
  grind

theorem dd4_exp (g : R → R) (a b c d e : R) : dd4 g a b c d e = w40 a b c d e * g a + (- (w41 a b c d e)) * g b + w42 a b c d e * g c + (- (w43 a b c d e)) * g d + w44 a b c d e * g e := by
  unfold dd4
  rw [dd3_exp g b c d e, dd3_exp g a b c d]
  unfold w40 w41 w42 w43 w44
  simp only [Field.div_eq_mul_inv]
  grind

theorem dd5_exp (g : R → R) (a b c d e f : R) : dd5 g a b c d e f = (- (w50 a b c d e f)) * g a + w51 a b c d e f * g b + (- (w52 a b c d e f)) * g c + w53 a b c d e f * g d + (- (w54 a b c d e f)) * g e + w55 a b c d e f * g f := by
  unfold dd5
  rw [dd4_exp g b c d e f, dd4_exp g a b c d e]
  unfold w50 w51 w52 w53 w54 w55
  simp only [Field.div_eq_mul_inv]
  grind

theorem alternatePolynomial (p0 p1 p2 p3 p4 a b c d e f : R) (h0 : a < b) (h1 : b < c) (h2 : c < d) (h3 : d < e) (h4 : e < f) :
  w50 a b c d e f * poly p0 p1 p2 p3 p4 a + w52 a b c d e f * poly p0 p1 p2 p3 p4 c + w54 a b c d e f * poly p0 p1 p2 p3 p4 e =
  w51 a b c d e f * poly p0 p1 p2 p3 p4 b + w53 a b c d e f * poly p0 p1 p2 p3 p4 d + w55 a b c d e f * poly p0 p1 p2 p3 p4 f := by
  have h := dd5_poly p0 p1 p2 p3 p4 a b c d e f h0 h1 h2 h3 h4
  rw [dd5_exp] at h
  grind

-- Stereographic parametrization and all affine-quadratic evaluations.
def den (x : R) : R := 1+x^2
def cx (x : R) : R := (1-x^2)/den x
def sy (x : R) : R := 2*x/den x
def quad (p0 p1 p2 p3 p4 p5 x y : R) : R := p0+p1*x+p2*y+p3*x^2+p4*x*y+p5*y^2

theorem den_pos (x : R) : 0 < den x := by
  have h := OrderedRing.sq_nonneg (a := x)
  unfold den
  grind

theorem unitCircle (x : R) : cx x ^ 2 + sy x ^ 2 = 1 := by
  have hn : den x ≠ 0 := by have := den_pos x; grind
  have hi := Field.mul_inv_cancel hn
  unfold den at hi
  unfold cx sy den
  simp only [Field.div_eq_mul_inv]
  grind

theorem scaledQuad (p0 p1 p2 p3 p4 p5 x : R) :
  den x ^ 2 * quad p0 p1 p2 p3 p4 p5 (cx x) (sy x) =
  poly (p0+p1+p3) (2*p2+2*p4) (2*p0-2*p3+4*p5) (2*p2-2*p4) (p0-p1+p3) x := by
  have hn : den x ≠ 0 := by have := den_pos x; grind
  have hi := Field.mul_inv_cancel hn
  unfold den at hi
  unfold cx sy den quad poly
  simp only [Field.div_eq_mul_inv]
  grind

theorem scaledWeightPos (w x : R) (hw : 0 < w) : 0 < w*den x^2 := by
  have hd := den_pos x
  have h := OrderedRing.mul_pos hd hd
  have hh : den x * den x = den x ^ 2 := by grind
  rw [← hh]
  exact OrderedRing.mul_pos hw h

theorem sixContactQuadratic (a b c d e f : R) (h0 : a<b) (h1 : b<c) (h2 : c<d) (h3 : d<e) (h4 : e<f) :
    ∃ (A B C D E F : R), 0<A ∧ 0<B ∧ 0<C ∧ 0<D ∧ 0<E ∧ 0<F ∧
      ∀ p0 p1 p2 p3 p4 p5 : R,
        A*quad p0 p1 p2 p3 p4 p5 (cx a) (sy a) + C*quad p0 p1 p2 p3 p4 p5 (cx c) (sy c) + E*quad p0 p1 p2 p3 p4 p5 (cx e) (sy e) =
        B*quad p0 p1 p2 p3 p4 p5 (cx b) (sy b) + D*quad p0 p1 p2 p3 p4 p5 (cx d) (sy d) + F*quad p0 p1 p2 p3 p4 p5 (cx f) (sy f) := by
  refine ⟨w50 a b c d e f * den a^2, w51 a b c d e f * den b^2,
    w52 a b c d e f * den c^2, w53 a b c d e f * den d^2,
    w54 a b c d e f * den e^2, w55 a b c d e f * den f^2, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact scaledWeightPos _ _ (w50_pos a b c d e f h0 h1 h2 h3 h4)
  · exact scaledWeightPos _ _ (w51_pos a b c d e f h0 h1 h2 h3 h4)
  · exact scaledWeightPos _ _ (w52_pos a b c d e f h0 h1 h2 h3 h4)
  · exact scaledWeightPos _ _ (w53_pos a b c d e f h0 h1 h2 h3 h4)
  · exact scaledWeightPos _ _ (w54_pos a b c d e f h0 h1 h2 h3 h4)
  · exact scaledWeightPos _ _ (w55_pos a b c d e f h0 h1 h2 h3 h4)
  · intro p0 p1 p2 p3 p4 p5
    simp only [Semiring.mul_assoc, scaledQuad]
    exact alternatePolynomial _ _ _ _ _ a b c d e f h0 h1 h2 h3 h4

#print axioms alternatePolynomial
#print axioms unitCircle
#print axioms scaledQuad
#print axioms sixContactQuadratic
end AubrunReview6
