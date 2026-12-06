import Lean

namespace CubicPlane12
open Lean.Grind
variable {K : Type} [Field K]

def Q (x y : K) : K := x*x+3*y*y
def f1 (x _y : K) : K := x^3
def f2 (x y : K) : K := 3*x*x+3*y
def g1 (x y : K) : K := Q x y*(-x+3*y)
def g2 (x y : K) : K := Q x y*(-3*x-3*y)
def sec (f g : K -> K -> K) (x y a b : K) : K :=
  a*(f (x+a) (y+b)-f x y)+b*(g (x+a) (y+b)-g x y)

theorem anisotropic (hn : forall v : K, v*v ≠ -3) (a b : K)
    (h : a*a+3*b*b=0) : a=0 /\ b=0 := by
  by_cases hb : b=0
  · subst b
    have ha : a*a=0 := by grind
    rcases Field.of_mul_eq_zero ha with ha | ha <;> exact And.intro ha rfl
  · have hi := Field.mul_inv_cancel hb
    have hx : (a*b⁻¹)*(a*b⁻¹) = -3 := by grind
    exact False.elim (hn (a*b⁻¹) hx)

theorem fixed_secant (x y a b : K) :
    4*sec f1 f2 x y a b = 3*(2*a*x+2*b+a*a)^2+a^4 := by
  unfold sec f1 f2
  grind

theorem matrix_secant (x y a b : K) :
    -4*sec g1 g2 x y a b = 3*(2*(x*(a+b)+y*(-a+3*b))+Q a b)^2+(Q a b)^2 := by
  unfold sec g1 g2 Q
  grind

theorem fixed_ovoid (hn : forall v : K, v*v ≠ -3) (h2 : (2:K) ≠ 0)
    (x y a b : K) (hne : a ≠ 0 \/ b ≠ 0) : sec f1 f2 x y a b ≠ 0 := by
  intro h
  have hh := fixed_secant x y a b
  have hs : (a*a)*(a*a)+3*(2*a*x+2*b+a*a)*(2*a*x+2*b+a*a)=0 := by grind
  obtain ⟨ha,hr⟩ := anisotropic hn _ _ hs
  have ha0 : a=0 := by
    rcases Field.of_mul_eq_zero ha with h | h <;> exact h
  subst a
  have hb : (2:K)*b=0 := by grind
  rcases Field.of_mul_eq_zero hb with hh | hh
  · exact h2 hh
  · exact hne.elim (fun h => h rfl) (fun h => h hh)

theorem matrix_ovoid (hn : forall v : K, v*v ≠ -3)
    (x y a b : K) (hne : a ≠ 0 \/ b ≠ 0) : sec g1 g2 x y a b ≠ 0 := by
  intro h
  have hh := matrix_secant x y a b
  let r := 2*(x*(a+b)+y*(-a+3*b))+Q a b
  have hs : Q a b * Q a b+3*r*r=0 := by dsimp [r]; grind
  obtain ⟨hq,_⟩ := anisotropic hn _ _ hs
  obtain ⟨ha,hb⟩ := anisotropic hn a b hq
  exact hne.elim (fun h => h ha) (fun h => h hb)

theorem alias_independence (a b c d s t : K) (hdet : a*d-b*c ≠ 0)
    (h1 : a*s+b*t=0) (h2 : c*s+d*t=0) : s=0 /\ t=0 := by
  have hs : (a*d-b*c)*s=0 := by grind
  have ht : (a*d-b*c)*t=0 := by grind
  constructor
  · rcases Field.of_mul_eq_zero hs with h | h
    · exact False.elim (hdet h)
    · exact h
  · rcases Field.of_mul_eq_zero ht with h | h
    · exact False.elim (hdet h)
    · exact h

#print axioms anisotropic
#print axioms fixed_secant
#print axioms matrix_secant
#print axioms fixed_ovoid
#print axioms matrix_ovoid
#print axioms alias_independence
end CubicPlane12
