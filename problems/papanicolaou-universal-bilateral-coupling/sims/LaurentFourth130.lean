import Std

namespace LaurentFourth130

-- Elementary symmetric polynomials and power sums on a literal list of
-- labelled occurrences (so repeated frequencies are allowed).
def esym : Nat → List Int → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, a::as => esym (n+1) as + a * esym n as

def psum (n : Nat) : List Int → Int
  | [] => 0
  | a::as => a^n + psum n as

theorem newton_one (xs : List Int) : esym 1 xs = psum 1 xs := by
  induction xs with
  | nil => decide
  | cons a as ih => simp only [esym, psum, ih]; grind

theorem newton_two (xs : List Int) : 2*esym 2 xs = (psum 1 xs)^2 - psum 2 xs := by
  induction xs with
  | nil => decide
  | cons a as ih =>
    simp only [esym, psum]
    have h := newton_one as
    grind

theorem newton_three (xs : List Int) :
    3*esym 3 xs = esym 2 xs*psum 1 xs-esym 1 xs*psum 2 xs+psum 3 xs := by
  induction xs with
  | nil => decide
  | cons a as ih =>
    simp only [esym, psum]
    have h := newton_one as
    have h2 := newton_two as
    grind

theorem newton_four (xs : List Int) :
    4*esym 4 xs = esym 3 xs*psum 1 xs-esym 2 xs*psum 2 xs+esym 1 xs*psum 3 xs-psum 4 xs := by
  induction xs with
  | nil => decide
  | cons a as ih =>
    simp only [esym, psum]
    have h := newton_one as
    have h2 := newton_two as
    have h3 := newton_three as
    grind

theorem zero_sum_fourth (xs : List Int) (h : psum 1 xs = 0) :
    24*esym 4 xs = 3*(psum 2 xs)^2-6*psum 4 xs := by
  have h1 := newton_one xs
  have h2 := newton_two xs
  have h4 := newton_four xs
  grind

-- Fourth derivative mean. These are exact scalar polynomial identities
-- for the actual differential monomials after clearing denominator powers.
-- δ(R^(-d))=2d V_1 R^(-d-2).
theorem w2_numerator (v1 v2 r : Int) :
    -(v2*r*r+4*v1*v1+v1*v1) = -v2*r*r-5*v1*v1 := by grind

theorem w3_numerator (v1 v2 v3 r : Int) :
    -(-v3*r^4-6*v1*v2*r^2-10*v1*v2*r^2-50*v1^3
      -2*v1*v2*r^2-10*v1^3) = v3*r^4+18*v1*v2*r^2+60*v1^3 := by grind

theorem w4_numerator (v1 v2 v3 v4 r : Int) :
    -(v4*r^6+8*v1*v3*r^4+18*(v2^2+v1*v3)*r^4+216*v1^2*v2*r^2
      +180*v1^2*v2*r^2+960*v1^4
      +2*v1*v3*r^4+36*v1^2*v2*r^2+120*v1^4
      +(v2*r^2+5*v1^2)^2) =
    -v4*r^6-28*v1*v3*r^4-19*v2^2*r^4-442*v1^2*v2*r^2-1105*v1^4 := by grind

-- The three constraints are the vanishing constant terms of the indicated
-- total derivatives, with A=<V4/R5>, B=<V1 V3/R7>, C=<V2²/R7>,
-- D=<V1² V2/R9>, E=<V1⁴/R11>.
theorem fourth_mean (a b c d e : Rat) (h1 : a+10*b=0)
    (h2 : b+c+14*d=0) (h3 : 3*d+18*e=0) :
    -a-28*b-19*c-442*d-1105*e = -c+35*e := by grind

-- After extracting the common Pochhammer/binomial factor, the coefficient
-- of each balanced length-ell return with power sums p2,p4.
theorem fourth_return_weight (p2 p4 : Rat) :
    -(p2^2-p4)+(5/36)*(3*p2^2-6*p4) = (1/6)*p4-(7/12)*p2^2 := by grind

-- Q4=(sum of the four frequencies)*Q3 when Q0=Q1=Q2=0.
def moment (j : Nat) (a b c d h i l m : Int) : Int := h*a^j+i*b^j+l*c^j+m*d^j

theorem characteristic_relation (a b c d h i l m : Int) :
    moment 4 a b c d h i l m =
      (a+b+c+d)*moment 3 a b c d h i l m
      -(a*b+a*c+a*d+b*c+b*d+c*d)*moment 2 a b c d h i l m
      +(a*b*c+a*b*d+a*c*d+b*c*d)*moment 1 a b c d h i l m
      -a*b*c*d*moment 0 a b c d h i l m := by
  unfold moment
  grind

theorem q4_relation (a b c d h i l m : Int)
    (h0 : moment 0 a b c d h i l m = 0)
    (h1 : moment 1 a b c d h i l m = 0)
    (h2 : moment 2 a b c d h i l m = 0) :
    moment 4 a b c d h i l m = (a+b+c+d)*moment 3 a b c d h i l m := by
  rw [characteristic_relation, h0, h1, h2]
  grind

-- Lagrange numerator at the first frequency, which proves Vandermonde
-- invertibility without invoking a matrix library.
theorem lagrange_one (a b c d h i l m : Int) :
    moment 3 a b c d h i l m -(b+c+d)*moment 2 a b c d h i l m
    +(b*c+b*d+c*d)*moment 1 a b c d h i l m
    -b*c*d*moment 0 a b c d h i l m = h*(a-b)*(a-c)*(a-d) := by
  unfold moment
  grind

theorem q3_nonzero_first (a b c d h i l m : Int)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hh : h ≠ 0)
    (h0 : moment 0 a b c d h i l m = 0)
    (h1 : moment 1 a b c d h i l m = 0)
    (h2 : moment 2 a b c d h i l m = 0) :
    moment 3 a b c d h i l m ≠ 0 := by
  have eq := lagrange_one a b c d h i l m
  rw [h0,h1,h2] at eq
  have x : a-b ≠ 0 := by omega
  have y : a-c ≠ 0 := by omega
  have z : a-d ≠ 0 := by omega
  have prod : h*(a-b)*(a-c)*(a-d) ≠ 0 := by
    simp [Int.mul_eq_zero, hh, x, y, z]
  intro h3
  rw [h3] at eq
  grind

-- Four nonnegative counts, none equal to one, with total four.  The
-- conclusion lists exactly the two patterns up to permutation.
theorem four_counts (a b c d : Nat) (ha : a ≠ 1) (hb : b ≠ 1)
    (hc : c ≠ 1) (hd : d ≠ 1) (hs : a+b+c+d=4) :
    a=4 ∨ b=4 ∨ c=4 ∨ d=4 ∨ (a=2 ∧ b=2) ∨ (a=2 ∧ c=2) ∨
    (a=2 ∧ d=2) ∨ (b=2 ∧ c=2) ∨ (b=2 ∧ d=2) ∨ (c=2 ∧ d=2) := by omega

end LaurentFourth130

#print axioms LaurentFourth130.newton_one
#print axioms LaurentFourth130.newton_two
#print axioms LaurentFourth130.newton_three
#print axioms LaurentFourth130.newton_four
#print axioms LaurentFourth130.zero_sum_fourth
#print axioms LaurentFourth130.w2_numerator
#print axioms LaurentFourth130.w3_numerator
#print axioms LaurentFourth130.w4_numerator
#print axioms LaurentFourth130.fourth_mean
#print axioms LaurentFourth130.fourth_return_weight
#print axioms LaurentFourth130.characteristic_relation
#print axioms LaurentFourth130.q4_relation
#print axioms LaurentFourth130.lagrange_one
#print axioms LaurentFourth130.q3_nonzero_first
#print axioms LaurentFourth130.four_counts

namespace LaurentDarboux130

-- Algebraic Darboux step: q=r+W, p=λ/q and p' q=-p q'.
-- This is the cleared exact transformed Riccati equation.
theorem darbouxs (r W q qd p pd lam : Rat)
    (hq : q=r+W) (hqd : qd=lam-(r-W)*q) (hp : p*q=lam)
    (hpd : pd*q = -p*qd) (hn : q ≠ 0) : pd+p^2+2*W*p=lam := by
  have h : (pd+p^2+2*W*p-lam)*q=0 := by grind
  have hz : pd+p^2+2*W*p-lam=0 := by
    rcases (Rat.mul_eq_zero.mp h) with e | e
    · exact e
    · exact False.elim (hn e)
  grind

-- Under the first mean's vanishing condition, the two squared-frequency
-- weights differ by 4*l-2, and the next undifferentiated mean factors.
theorem two_weight_difference (l : Int) :
    ((2*l-2)^2+4*(l-1))-((2*l-3)^2+1+4*(l-2))=4*l-2 := by grind

theorem next_degree_difference (l : Rat) :
    6*(-(l-1)/2+(l-2)/6) = -(2*l-1) := by grind

-- At the special coupling, the two negative coefficients are precisely
-- the first variation δ(z^-n)-2 a z z^-n, n=2(l-1).
theorem tangent_ratio (l a c d t : Rat) (h : c*a=(l-1)*d)
    (ht : 2*a*t = -d) (ha : a ≠ 0) : c = -2*(l-1)*t := by
  have e : (c+2*(l-1)*t)*a=0 := by grind
  rcases Rat.mul_eq_zero.mp e with e | e
  · grind
  · exact False.elim (ha e)

-- A one-negative return at either of the first two degrees has exactly
-- the specified numbers of +1 and +2 frequencies.
theorem first_returns (l z t : Int) (hs : z+t=l-1) :
    (z+2*t=2*l-2 ↔ z=0 ∧ t=l-1) ∧
    (z+2*t=2*l-3 ↔ z=1 ∧ t=l-2) := by omega

theorem next_returns (l z t : Int) (hs : z+t=l) :
    (z+2*t=2*l-2 ↔ z=2 ∧ t=l-2) ∧
    (z+2*t=2*l-3 ↔ z=3 ∧ t=l-3) := by omega

-- Two or more negative occurrences force total degree at least 2l-1.
-- At equality there are exactly two of -(2l-3), and 2l-3 copies of +2.
theorem multi_negative_bound (l x y z t : Int) (hl : l≥3)
    (hx : x≥0) (_hy : y≥0) (hz : z≥0) (_ht : t≥0)
    (hn : x+y≥2) (hr : (2*l-2)*x+(2*l-3)*y=z+2*t) :
    x+y+z+t≥2*l-1 := by
  have h : (2*l-3)*(x+y-2)≥0 := Int.mul_nonneg (by omega) (by omega)
  have h0 : z+2*t≥4*l-6 := by grind
  omega

theorem multi_negative_equality (l x y z t : Int) (hl : l≥3)
    (hx : x≥0) (_hy : y≥0) (hz : z≥0) (_ht : t≥0)
    (hn : x+y≥2) (hr : (2*l-2)*x+(2*l-3)*y=z+2*t)
    (hs : x+y+z+t=2*l-1) : x=0 ∧ y=2 ∧ z=0 ∧ t=2*l-3 := by
  have h : (2*l-3)*(x+y-2)≥0 := Int.mul_nonneg (by omega) (by omega)
  have h0 : z+2*t≥4*l-6 := by grind
  have h1 : x+y=2 ∧ z=0 ∧ t=2*l-3 := by omega
  have h2 : (2*l-2)*x+(2*l-3)*y=(2*l-3)*(x+y)+x := by grind
  grind

end LaurentDarboux130

#print axioms LaurentDarboux130.darbouxs
#print axioms LaurentDarboux130.two_weight_difference
#print axioms LaurentDarboux130.next_degree_difference
#print axioms LaurentDarboux130.tangent_ratio
#print axioms LaurentDarboux130.first_returns
#print axioms LaurentDarboux130.next_returns
#print axioms LaurentDarboux130.multi_negative_bound
#print axioms LaurentDarboux130.multi_negative_equality
