import Std

namespace BellPair46

-- The falling-factorial coefficients of (x-a)(x-b).
theorem pair_coefficients (x a b : Rat) :
    (x-a)*(x-b) = x*(x-1)+(1-a-b)*x+a*b := by grind

-- Positive parameters u,v represent square roots of the two magnitudes.
theorem pair_discriminant_factor (u v : Rat) :
    (1-u^2-v^2)^2-4*u^2*v^2 = (1-(u+v)^2)*(1-(u-v)^2) := by grind

theorem pair_gate (u v : Rat) (hu : 0 <= u) (hv : 0 <= v)
    (hs : u+v <= 1) : 0 <= 1-u^2-v^2 ∧
      0 <= (1-u^2-v^2)^2-4*u^2*v^2 := by
  have hsum : 0 <= u+v := by grind
  have hdiff : -(1:Rat) <= u-v ∧ u-v <= 1 := by grind
  have h1 : 0 <= 1-(u+v)^2 := by
    have h := Rat.mul_nonneg (show 0 <= 1-(u+v) by grind) (show 0 <= 1+(u+v) by grind)
    grind
  have h2 : 0 <= 1-(u-v)^2 := by
    have h := Rat.mul_nonneg (show 0 <= 1-(u-v) by grind) (show 0 <= 1+(u-v) by grind)
    grind
  have huv := Rat.mul_nonneg hu hv
  constructor
  · grind
  · rw [pair_discriminant_factor]
    exact Rat.mul_nonneg h1 h2

-- Necessity as well as sufficiency for two nonnegative square roots.
theorem pair_gate_iff (u v : Rat) (hu : 0 <= u) (hv : 0 <= v) :
    (0 <= 1-u^2-v^2 ∧ 0 <= (1-u^2-v^2)^2-4*u^2*v^2) ↔ u+v <= 1 := by
  constructor
  · intro h
    by_cases hn : u+v <= 1
    · exact hn
    exfalso
    have hs : 1 < u+v := by grind
    have hs' : 1-(u+v)^2 < 0 := by
      have hh := Rat.mul_pos (show 0 < (u+v)-1 by grind) (show 0 < (u+v)+1 by grind)
      grind
    have hp : 0 <= u*v := Rat.mul_nonneg hu hv
    have hpos : 0 < u*v := by
      by_cases hnp : 0 < u*v
      · exact hnp
      have hp0 : u*v = 0 := by grind
      grind
    have hd : 0 < 1-(u-v)^2 := by grind
    have hh := Rat.mul_pos (show 0 < -(1-(u+v)^2) by grind) hd
    have hfac := pair_discriminant_factor u v
    grind
  · exact pair_gate u v hu hv

-- Polynomial identity used in the level-set reduction for one nonzero root.
theorem level_residue (x r : Rat) : x = (x-r)+r := by grind

-- Cleared derivative numerator for a single pole.
theorem one_pole_derivative_numerator (x r m : Rat) :
    (x-r)^2 - m*r = x^2-2*r*x+r^2-m*r := by grind

-- The repeated-magnitude case is the exact universal threshold.
theorem repeated_discriminant (a : Rat) :
    (1-a-a)^2-4*a*a = 1-4*a := by grind

theorem repeated_above_quarter (a : Rat) (ha : 1/4 < a) :
    (1-a-a)^2-4*a*a < 0 := by
  rw [repeated_discriminant]
  grind

-- Exchange in the sorted pairing algorithm. If the smallest s and largest l
-- are paired separately, those two pairs can be replaced by (s,l),(b,c).
theorem exchange (s l b c : Rat) (hsc : s <= c) (hbl : b <= l)
    (hc : c+l <= 1) : s+l <= 1 ∧ b+c <= 1 := by grind

-- One unmatched item may always be the largest.
theorem move_unmatched (u l b : Rat) (hul : u <= l)
    (h : l+b <= 1) : u+b <= 1 := by grind

-- The constant-deletion factor's complex-conjugate quadratic.
theorem complex_pair_coefficients (x b c : Rat) :
    (x+b)^2+c^2 = x*(x-1)+(1+2*b)*x+b^2+c^2 := by grind

theorem complex_pair_discriminant (b c : Rat) :
    (1+2*b)^2-4*(b^2+c^2) = 1+4*b-4*c^2 := by grind

-- For roots on the circle from (t-a)^n-(-a)^n, put b=1-a+a*u, c=a*v.
theorem circle_discriminant (a u v : Rat) (h : u^2+v^2 = 1) :
    1+4*(1-a+a*u)-4*(a*v)^2 = 4*(1-a-a^2)+(1+2*a*u)^2 := by
  have h' : a^2*u^2+a^2*v^2=a^2 := by
    have hh := congrArg (fun q : Rat => a^2*q) h
    grind
  grind

theorem circle_gate (a u v : Rat) (h : u^2+v^2 = 1)
    (ha : 0 <= a) (hu : -1 <= u) (hgold : 0 <= 1-a-a^2)
    (hthree : a <= 3/4) :
    0 <= 1+2*(1-a+a*u) ∧
    0 <= 1+4*(1-a+a*u)-4*(a*v)^2 := by
  have hau := Rat.mul_nonneg ha (show 0 <= 1+u by grind)
  constructor
  · grind
  · rw [circle_discriminant a u v h]
    have hp : 0 <= (1+2*a*u)^2 := by
      rcases (Rat.le_total : (0:Rat) <= 1+2*a*u ∨ 1+2*a*u <= 0) with hp | hp
      · exact Rat.pow_nonneg hp
      · have hh := Rat.mul_nonneg (show 0 <= -(1+2*a*u) by grind) (show 0 <= -(1+2*a*u) by grind)
        grind
    grind

end BellPair46
#print axioms BellPair46.pair_coefficients
#print axioms BellPair46.pair_discriminant_factor
#print axioms BellPair46.pair_gate
#print axioms BellPair46.repeated_discriminant
#print axioms BellPair46.repeated_above_quarter
#print axioms BellPair46.exchange
#print axioms BellPair46.move_unmatched
#print axioms BellPair46.complex_pair_coefficients
#print axioms BellPair46.complex_pair_discriminant
#print axioms BellPair46.circle_discriminant
#print axioms BellPair46.circle_gate
#print axioms BellPair46.pair_gate_iff
#print axioms BellPair46.level_residue
#print axioms BellPair46.one_pole_derivative_numerator
