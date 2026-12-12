import Std

namespace BrandenCollision96

-- Denominator-cleared reciprocal identities, valid over any commutative
-- ring.  For x = Re(w), y = -Im(w), the first numerator is Im(1/(w+ib)
-- +1/(w-ib)) times the product of the two squared moduli.
section Ring
variable {R : Type} [Lean.Grind.CommRing R]

theorem paired_imag_num (x y b : R) :
  (y-b)*(x^2+(y+b)^2)+(y+b)*(x^2+(y-b)^2) =
    2*y*(x^2+y^2-b^2) := by grind

-- Real/imaginary part of the denominator-cleared Jensen disk formula.
theorem jensen_pair_num (x y b : R) :
  (y-b)*(x^2+(y+b)^2)+(y+b)*(x^2+(y-b)^2) =
    y*(2*(x^2+y^2-b^2)) := by grind

theorem paired_denominator (x y b : R) :
  (x^2+(y-b)^2)*(x^2+(y+b)^2) =
    (x^2-y^2+b^2)^2+(2*x*y)^2 := by grind

-- If d is the paired reciprocal and J the exact quadratic factor's
-- denominator, the correction identity used in the backwards transport.
theorem transport_correction (w b a c d : R)
  (h : d*(w^2+b^2)=2*w) :
  (2*w*a+c)-(w^2+b^2+a)*d*a = c-d*a^2 := by grind

-- At a zero of Phi=(D-lambda)Psi, Phi' = -(log Psi)'' negative
-- curvature times Psi.  This is the denominator-cleared identity, with
-- Psi, Psi', Psi'' given by u,v,w and v=lambda*u.
theorem collision_derivative (u v w lam : R) (h : v=lam*u) :
  u*(w-lam*v)=u*w-v^2 := by grind

-- Coefficient identity for the first two elementary symmetric functions;
-- used below to obstruct real-rootedness of the positive-time heat limit.
theorem sym2_cons (s q e x : R) (h : 2*e=s^2-q) :
  2*(e+x*s) = (x+s)^2-(x^2+q) := by grind
end Ring

section Rational

theorem mul_self_nonneg (x : Rat) : 0<=x*x := by
  by_cases h : 0<=x
  · exact Rat.mul_nonneg h h
  · have hn : 0<=-x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem mul_self_pos (x : Rat) (hx : x != 0) : 0<x*x := by
  by_cases h : 0<x
  · exact Rat.mul_pos h h
  · have hn : 0< -x := by grind
    have hp := Rat.mul_pos hn hn
    grind

def sumR : List Rat -> Rat
  | [] => 0
  | x :: xs => x + sumR xs

def sqR : List Rat -> Rat
  | [] => 0
  | x :: xs => x*x + sqR xs

def pairR : List Rat -> Rat
  | [] => 0
  | x :: xs => x*sumR xs + pairR xs

theorem sum_square_relation (xs : List Rat) :
    2*pairR xs=(sumR xs)^2-sqR xs := by
  induction xs with
  | nil => simp only [pairR,sumR,sqR]; grind
  | cons x xs ih => simp only [pairR,sumR,sqR]; grind

theorem sqR_nonneg (xs : List Rat) : 0<=sqR xs := by
  induction xs with
  | nil => simp [sqR]
  | cons x xs ih =>
    simp only [sqR]
    have hx : 0<=x*x := mul_self_nonneg x
    grind

theorem heat_real_root_obstruction (xs : List Rat) (h : sumR xs=0) :
    pairR xs<=0 := by
  have he := sum_square_relation xs
  have hn := sqR_nonneg xs
  rw [h] at he
  have hz : (0:Rat)^2=0 := by decide
  rw [hz] at he
  grind

theorem heat_positive_coefficient_impossible (xs : List Rat)
    (hz : sumR xs=0) (hp : 0<pairR xs) : False := by
  have h := heat_real_root_obstruction xs hz
  grind

-- The bounded-imaginary backwards step has nonnegative numerator under
-- Re(w)^2 >= b^2 and Y >= 0. Denominator is strictly positive.
theorem paired_imag_nonneg (x y b : Rat) (hy : 0<=y) (hb : b^2<=x^2) :
    0 <= 2*y*(x^2+y^2-b^2) := by
  have hs : 0<=y*y := mul_self_nonneg y
  have hz : 0<=x^2+y^2-b^2 := by grind
  have hh : 0<=2*y := by grind
  exact Rat.mul_nonneg hh hz

theorem paired_denom_pos (x y b : Rat) (hx : x != 0) :
    0 < (x^2+(y-b)^2)*(x^2+(y+b)^2) := by
  have hxx : 0<x*x := mul_self_pos x hx
  have hm : 0<=(y-b)*(y-b) := mul_self_nonneg _
  have hp : 0<=(y+b)*(y+b) := mul_self_nonneg _
  have h1 : 0<x^2+(y-b)^2 := by grind
  have h2 : 0<x^2+(y+b)^2 := by grind
  exact Rat.mul_pos h1 h2

-- Curvature bound and nonnegative Herglotz residues force a positive
-- output derivative (the negative derivative case follows by negation).
theorem residue_sign (c u v : Rat) (hc : 0<c)
    (h : v = -c*u) (hv : 0<v) : u<0 := by
  by_cases hnu : 0<=u
  · have hcu := Rat.mul_nonneg (Rat.le_of_lt hc) hnu
    grind
  · grind

theorem collision_sign (p a s : Rat) (hp : 0<p) (ha : 0<=a) (hs : s<=0) :
    0 < (1+a)*p-s := by
  have h := Rat.mul_nonneg ha (Rat.le_of_lt hp)
  grind

-- Numerical constants in the far-factor step, with a strengthened range
-- |a| >= 32, and all quantities nonnegative.
theorem transport_error_budget (Y a : Rat) (hY : 0<=Y) (ha : 32<=a)
  (hYa : Y<=a) : 32*Y*a+8*(2*Y*a+4*Y*Y) <= 128*Y*a := by
  have ha0 : 0<=a := by grind
  have hs : 0<=Y*(a-Y) := Rat.mul_nonneg hY (by grind)
  have hp := Rat.mul_nonneg hY ha0
  grind

end Rational

#print axioms paired_imag_num
#print axioms jensen_pair_num
#print axioms paired_denominator
#print axioms transport_correction
#print axioms collision_derivative
#print axioms sym2_cons
#print axioms mul_self_nonneg
#print axioms mul_self_pos
#print axioms sum_square_relation
#print axioms sqR_nonneg
#print axioms heat_real_root_obstruction
#print axioms heat_positive_coefficient_impossible
#print axioms paired_imag_nonneg
#print axioms paired_denom_pos
#print axioms residue_sign
#print axioms collision_sign
#print axioms transport_error_budget
end BrandenCollision96
