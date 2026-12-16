import Lean

/- Scalar kernels for the Agent24 sharpened global kernel estimate.
The graph, electrical and real-variable arguments are in the manuscript. -/
namespace NBDeficit24

private theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 <= -a by grind) (show 0 <= -a by grind)
    grind

/-- The nonparallel cubic endpoint margin improves to 1/30. -/
theorem direct_cubic_margin (p W T : Rat)
    (hp0 : 0 <= p) (hW : 1/6 <= W) (hT : 1/2 <= T)
    (hp : W <= p*(1-T/3)) : 1/30 <= p-W := by
  have hpt := Rat.mul_le_mul_of_nonneg_left hT hp0
  grind

/-- Two cubic endpoints allow both charges. -/
theorem direct_two_cubic_margin (p : Rat) (hp : 1/3 <= p*(1-1/3)) :
    2/30 <= p-1/3 := by grind

/-- Cubic polynomial controlling the exact squared resistance fractions. -/
theorem resistance_poly (t : Rat) (ht : 1 <= t) :
    3*(t-1)*(t+3) <= t*(t+1)^2 := by
  have h1 := sq_nonneg (3*t-5)
  have h2 := Rat.mul_nonneg h1 (show 0 <= 3*t+7 by grind)
  have hid : 27*(t*(t+1)^2-3*(t-1)*(t+3)) =
      (3*t-5)*(3*t-5)*(3*t+7)+68 := by grind
  grind

/-- The squared imbalance decreases when the smaller resistance increases. -/
theorem imbalance_cross (t s : Rat) (hs : 1 <= s) (ht : s <= t) :
    (t-s)*(t+1) <= (t-1)*(t+s) := by
  have h := Rat.mul_nonneg (show 0 <= t by grind) (show 0 <= s-1 by grind)
  grind

/-- The polynomial inequality in the parallel-group check for k>=5. -/
theorem parallel_poly (k : Rat) (hk : 5 <= k) :
    0 <= (k-5)*(4*k^2-21*k+12) := by
  have ht : 0 <= k-5 := by grind
  have hsq := sq_nonneg (k-5)
  have h1 := Rat.mul_nonneg hsq ht
  have heq : (k-5)*(4*k^2-21*k+12) =
      4*(k-5)^3+19*(k-5)^2+7*(k-5) := by grind
  grind

def w (k : Nat) : Rat := (2*(k : Rat)-3)/(3*(k : Rat)*((k : Rat)-1))

theorem parallel_small :
    1/10 <= (3/2)*(1/7)-(w 4+w 5)+1/6 ∧
    1/10 <= (3/2)*(1/4)-(w 4+w 4)+1/6 ∧
    1/10+2/30 <= (3/2)*(1/5)-(w 3+w 5)+1/6 ∧
    1/10+2/30 <= (3/2)*(1/4)-(w 3+w 4)+1/6 ∧
    1/10+4/30 <= (3/2)*(1/3)-(w 3+w 3)+1/6 := by grind [w]

/-- One direct plus t subdivided paths, all with the same p and q. -/
theorem parallel_charge (p W q t c : Rat)
    (hp : 0 <= p) (hq : 0 <= q) (ht : 1 <= t)
    (hc : c <= 2)
    (hbase : 1/10+2*c/30 <= (3/2)*p-W+1/6) :
    q*(t/10+c*(t+1)/30) <= q*(p-W+t*(1/6+p/2)) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left
    (show 1/10+c/30 <= 1/6+p/2 by grind) (show 0 <= t-1 by grind)
  have h2 : t/10+c*(t+1)/30 <= p-W+t*(1/6+p/2) := by grind
  exact Rat.mul_le_mul_of_nonneg_left h2 hq

/-- Direct high-high nonparallel paths: the cut bound on p gives this
    incidence weight bound. a is the larger reciprocal (k-1)^(-1). -/
theorem direct_high_share (p X a T W : Rat)
    (hp : 0 <= p) (hX : 0 <= X) (ha : a <= 1/3) (hT : a <= T)
    (hW : X*(2-a)/3 <= W) (hcut : W <= p*(1-T/3)) :
    X <= (8/5)*p := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hT hp
  have h2 := Rat.mul_le_mul_of_nonneg_left ha hX
  by_cases hn : X <= (8/5)*p
  · exact hn
  · have h3 : 0 <= X-(8/5)*p := by grind
    have h4 : 0 <= 1/3-a := by grind
    have h5 := Rat.mul_nonneg h3 h4
    have h6 := Rat.mul_nonneg hp h4
    grind

/-- The exact cross-edge expectation cancels two high-high incidences. -/
theorem branch_and_path_count (D H L y Qs Ql E P Q h : Rat)
    (hy : 0 <= y) (hs : 0 <= Qs) (hl : 0 <= Ql)
    (hH : H <= (8/5)*E+Qs+(P+Q)/4)
    (hE : E <= y) (hP : 2*E+P=H+y) (hQ : Q <= Ql)
    (hL : L=H+Ql-2-y) (hpath : h <= H+L-1+Qs)
    (hD : y/36+Qs/10+Ql/30 <= D) :
    H+L+2 <= 94*D ∧ h <= 94*D := by grind

/-- Elementary square-root-deficit comparison, with the hard quadratic
    reduced to a sum of a square and a positive rational. -/
theorem uniform_product (u : Rat) :
    (21/25)*(1-u) <= (1-(141/256)*u)*(1-(423/512)*u) := by
  have h := sq_nonneg (2*1491075*u-1759488)
  have hid : 4*1491075*(1491075*u^2-1759488*u+524288) =
      (2*1491075*u-1759488)*(2*1491075*u-1759488)+31212896256 := by grind
  have hq : 0 <= 1491075*u^2-1759488*u+524288 := by grind
  grind

/-- Universal bound on y(1-y). -/
theorem quadratic_max (y : Rat) : y*(1-y) <= 1/4 := by
  have h := sq_nonneg (2*y-1)
  grind

/-- Exact quartic maximum, with no numerical optimization. -/
theorem quartic_max (y : Rat) (hy : 0 <= y) :
    y^3*(1-y) <= 27/256 := by
  have h1 := sq_nonneg (4*y-3)
  have h2 := sq_nonneg y
  have h3 := Rat.mul_nonneg h1 (show 0 <= 16*y*y+8*y+3 by grind)
  have hid : 27-256*y^3*(1-y) = (4*y-3)*(4*y-3)*(16*y*y+8*y+3) := by grind
  grind

/-- Quartic bound on the left part of the interval. -/
theorem quartic_left (y : Rat) (hy : 0 <= y) (hY : y <= 2/3) :
    y^3*(1-y) <= 8/81 := by
  have h1 := Rat.mul_nonneg hy hy
  have h2 := Rat.mul_le_mul_of_nonneg_right hY h1
  have h3 := Rat.mul_nonneg hy (show 0 <= 2/3-y by grind)
  have h4 := Rat.mul_nonneg h1 (show 0 <= 2/3-y by grind)
  have hc : 0 <= 4+6*y+9*y*y-27*y^3 := by grind
  have hd := Rat.mul_nonneg (show 0 <= 2-3*y by grind) hc
  grind

/-- Right part of the interval for the quadratic. -/
theorem quadratic_right (y : Rat) (hy : 2/3 <= y) :
    y*(1-y) <= 2/9 := by
  have h := Rat.mul_nonneg (show 0 <= 3*y-2 by grind) (show 0 <= 3*y-1 by grind)
  grind

/-- The two rational upper estimates for the final contradiction. -/
theorem uniform_constants :
    (94/256:Rat)*(1/4+(4418/256)*(8/81)+(282/256)*(1/16)) < (237/256)*(21/25) ∧
    (94/256:Rat)*(2/9+(4418/256)*(27/256)+(282/256)*(4/81)) < (237/256)*(21/25) := by grind

/-- Limiting 1/6 coefficient using the dense-core estimate m/n<=1+81x^2/2. -/
theorem asymptotic_constant :
    (94/36:Rat)*(1/4+(81/72)*(27/256)) < 1 := by grind

#print axioms direct_cubic_margin
#print axioms direct_two_cubic_margin
#print axioms resistance_poly
#print axioms imbalance_cross
#print axioms parallel_poly
#print axioms parallel_small
#print axioms parallel_charge
#print axioms direct_high_share
#print axioms branch_and_path_count
#print axioms uniform_product
#print axioms quadratic_max
#print axioms quartic_max
#print axioms quartic_left
#print axioms quadratic_right
#print axioms uniform_constants
#print axioms asymptotic_constant
end NBDeficit24
