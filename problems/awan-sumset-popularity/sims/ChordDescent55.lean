import Lean
open Lean
namespace ChordDescent55

-- Gaussian chord numerator products and sums for equal shifted-square norms.
theorem gaussian_product (x z U V M : Rat)
    (h1 : (x^2-5)^2+U^2=32*M) (h2 : (z^2-5)^2+V^2=32*M) :
    ((x^2-z^2)^2+(U-V)^2)*((x^2-z^2)^2+(U+V)^2)=128*M*(x^2-z^2)^2 := by grind

theorem gaussian_slope (x z U V M : Rat)
    (h1 : (x^2-5)^2+U^2=32*M) (h2 : (z^2-5)^2+V^2=32*M) :
    (z*V-x*U)^2-(z*U-x*V)^2=(10-x^2-z^2)*(x^2-z^2)^2 := by grind

theorem gaussian_sum (x z U V M : Rat)
    (h1 : (x^2-5)^2+U^2=32*M) (h2 : (z^2-5)^2+V^2=32*M) :
    ((x^2-z^2)^2+(U-V)^2)*(x+z)^2+((x^2-z^2)^2+(U+V)^2)*(x-z)^2 =
      20*(x^2-z^2)^2+4*(z*U-x*V)^2 := by grind

theorem gaussian_recover (x z U V : Rat) :
    x*(z*V-x*U)+z*(z*U-x*V)=-(x^2-z^2)*U ∧
    z*(z*V-x*U)+x*(z*U-x*V)=-(x^2-z^2)*V := by constructor <;> grind

theorem gaussian_curve (X Z r M : Rat) (hp : X*Z=128*M) (hs : X+Z=20+4*r^2) :
    (2*r*X)^2=X*(X^2-20*X+128*M) := by grind

-- Real-quadratic chord numerator products, sums and norm conversion.
theorem real_quartic (A P : Rat) :
    (2*(A+P))^2=2*(A+2*P)^2+2*(A^2-2*P^2) := by grind

theorem real_norm_chord (A B P Q : Rat) :
    (2*(A+P)-2*(B+Q))^2-2*((A+2*P+5)-(B+2*Q+5))^2 =
      2*((A-B)^2-2*(P-Q)^2) := by grind

theorem real_product (a b u v L : Rat)
    (h1 : u^2=2*(a^2-5)^2+2*L) (h2 : v^2=2*(b^2-5)^2+2*L) :
    ((u-v)^2-2*(a^2-b^2)^2)*((u+v)^2-2*(a^2-b^2)^2) =
      -16*L*(a^2-b^2)^2 := by grind

theorem real_slope (a b u v L : Rat)
    (h1 : u^2=2*(a^2-5)^2+2*L) (h2 : v^2=2*(b^2-5)^2+2*L) :
    (b*v-a*u)^2-(a*v-b*u)^2=(2*(a^2+b^2)-20)*(b^2-a^2)^2 := by grind

theorem real_sum (a b u v L : Rat)
    (h1 : u^2=2*(a^2-5)^2+2*L) (h2 : v^2=2*(b^2-5)^2+2*L) :
    ((u-v)^2-2*(a^2-b^2)^2)*(a+b)^2+((u+v)^2-2*(a^2-b^2)^2)*(a-b)^2 =
      4*(a*v-b*u)^2-40*(a^2-b^2)^2 := by grind

theorem real_recover (a b u v : Rat) :
    a*(b*v-a*u)-b*(a*v-b*u)=(b^2-a^2)*u ∧
    b*(b*v-a*u)-a*(a*v-b*u)=(b^2-a^2)*v := by constructor <;> grind

theorem real_curve (X Z r L : Rat) (hp : X*Z = -L) (hs : X+Z=r^2-10) :
    (r*X)^2=X*(X^2+10*X-L) := by grind

-- Sector normalization preserves the Gaussian chord squareclass up to the factor 2.
theorem gaussian_norm_conversion (A B C D : Rat) :
    ((A-C)^2+(B-D)^2) =
      32*(((A+B)/8-(C+D)/8)^2+((A-B)/8-(C-D)/8)^2) := by grind

theorem gaussian_unit_norms (p q : Int) :
    (p-q)^2+(q-p)^2=2*(p-q)^2 ∧
    (p+q)^2+(q+p)^2=2*(p+q)^2 ∧ (2*p)^2=4*p^2 ∧ (2*q)^2=4*q^2 := by
  repeat' constructor <;> grind

theorem real_unit_norms (p q : Int) :
    0^2-2*(2*q)^2 = -8*q^2 ∧ (2*p)^2-2*0^2=4*p^2 := by constructor <;> grind

#print axioms gaussian_product
#print axioms gaussian_slope
#print axioms gaussian_sum
#print axioms gaussian_recover
#print axioms gaussian_curve
#print axioms real_quartic
#print axioms real_norm_chord
#print axioms real_product
#print axioms real_slope
#print axioms real_sum
#print axioms real_recover
#print axioms real_curve
#print axioms gaussian_norm_conversion
#print axioms gaussian_unit_norms
#print axioms real_unit_norms
end ChordDescent55
