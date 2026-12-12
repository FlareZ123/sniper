import Std

namespace JacobiReduction114

-- Algebra for the axis Gaussian subordination, r=2|t|q.
theorem axis_exponent (x t q : Rat) :
    -(q*(1-2*x*t+t^2)) + q*(1-t)^2 = -2*t*q*(1-x) := by grind

-- p(u)^2=(1-u)^2/(2u), or p(-u)^2=(1+u)^2/(2u).
-- Both decrease in u on (0,1): after clearing positive denominators.
theorem axis_p_monotone (u v : Rat) (hu : 0<u) (hv : u<v) (hv1 : v<1)
    (s : Rat) (hs : s=1 ∨ s= -1) :
    u*(1+s*v)^2 < v*(1+s*u)^2 := by
  have h1 : 0 < 1-u*v := by
    have h := Rat.mul_lt_mul_of_pos_left hv1 hu
    grind
  have h2 := Rat.mul_pos (show 0<v-u by grind) h1
  rcases hs with hs|hs <;> rw [hs] <;> grind

-- Negative t convergence even for x approaching -1.
theorem negative_axis_tail (u : Rat) (_hu : 0<u) (hu1 : u<1) :
    4*u <= (1+u)^2 := by
  have h := Rat.pow_nonneg (show 0<=1-u by grind) (n:=2)
  grind

-- Leading coefficient factors once s=alpha+beta>-2.
theorem leading_factor_positive (n j : Nat) (hn : 1<=n) (hj : j<n)
    (s : Rat) (hs : -2<s) : 0<2*(n : Rat)+s-(j : Rat) := by
  have h := Rat.natCast_le_natCast.mpr (show j+1<=n by omega)
  push_cast at h
  have hn' := Rat.natCast_le_natCast.mpr hn
  grind

-- Degenerate endpoint multiplicity budget in the finite stable symbol.
theorem multiplicity_budget (N m : Nat) (h : 2*(m+1)<=N) :
    0 < N-m-(m+1) := by omega

theorem derivative_rise_positive (s : Rat) (N k : Nat) (hs : -2<s)
    (hN : 2<=N) : 0 < (N : Rat)+s+1+(k : Rat) := by
  have hn := Rat.natCast_le_natCast.mpr hN
  have hk := Rat.natCast_le_natCast.mpr (show 0<=k by omega)
  grind

-- Homogenization x=(V+U)/(V-U). Clear denominators without division.
theorem homogenization_coords (U V x : Rat) (h : (V-U)*x=V+U) :
    (V-U)*(x-1)=2*U ∧ (V-U)*(x+1)=2*V := by grind

-- Schur complement of a normalized quadratic derivative of H_N.
theorem quadratic_schur_numerator (A B r : Rat) :
    (A+1-r*A)*(B+1-r*B)-(r-1)^2*(A+1)*(B+1)
      = r*((1-r)*(A+B+2)+r) := by grind

theorem quadratic_threshold (A B r : Rat) (hA : 0<A) (hB : 0<B) (_hr : 0<r)
    (h : r*(A+B+1)<=A+B+2) :
    0 <= A+1-r*A ∧ 0<=B+1-r*B := by
  have h1 : 0<A+B+1 := by grind
  have h2 : r<=1 ∨ 1<r := by grind
  rcases h2 with hr1|hr1
  · have ha := Rat.mul_nonneg (show 0<=1-r by grind) (show 0<=A by grind)
    have hb := Rat.mul_nonneg (show 0<=1-r by grind) (show 0<=B by grind)
    grind
  · have ha := Rat.mul_nonneg (show 0<=r-1 by grind) (show 0<=B+1 by grind)
    have hb := Rat.mul_nonneg (show 0<=r-1 by grind) (show 0<=A+1 by grind)
    grind

#print axioms axis_exponent
#print axioms axis_p_monotone
#print axioms negative_axis_tail
#print axioms leading_factor_positive
#print axioms multiplicity_budget
#print axioms derivative_rise_positive
#print axioms homogenization_coords
#print axioms quadratic_schur_numerator
#print axioms quadratic_threshold
end JacobiReduction114
