import Std
namespace NBMinFour34
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

-- Exact dual coefficients and the two saturation types.
theorem dual_constants :
    (16651 : Rat)/73260 + 2*(19147 : Rat)/73260 = 3/4 ∧
    5*(16651 : Rat)/73260 - (19147 : Rat)/73260 = (1457 : Rat)/1665 ∧
    (19147 : Rat)/73260 > 1/16 := by grind

theorem cap_value :
    (4 : Rat)/5 + 4*((7/18)*(13/37) + 3*(11/54)*(8/37) - 1/4) = 1457/1665 := by grind

theorem hub_increment (k x : Rat) (hk : 4 <= k) (hx : x*k=1) :
    1-x <= 3/4+(k-4)/16 := by
  have hpos : 0 < k := by grind
  have hsq := Rat.mul_nonneg (by grind : 0 <= k-4) (by grind : 0 <= k-4)
  have he : (3/4+(k-4)/16-(1-x))*k=(k-4)*(k-4)/16 := by grind
  have h : 0 <= (3/4+(k-4)/16-(1-x))*k := by
    rw [he]
    grind
  exact Rat.le_of_mul_le_mul_right (by grind : (1-x)*k <= (3/4+(k-4)/16)*k) hpos

-- A topology-only upper bound remains strict after adding bridges, since
-- both inverse average degrees are at most 1/4.
theorem cutoff_increment (k0 k p r : Rat) (hk : k0 <= k)
    (hp : 0 <= p) (hr : 0 <= r) (hp1 : p <= 1/4) (hr1 : r <= 1/4) :
    (k-k0)*p*r <= (k-k0)/16 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hp1 hr
  have h2 := Rat.mul_le_mul_of_nonneg_left hr1 (by grind : (0 : Rat) <= 1/4)
  have h3 : p*r <= 1/16 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (by grind : 0 <= k-k0)
  grind

theorem reciprocal_increment (q a b pa pb : Rat)
    (ha : pa*a=q) (hb : pb*b=q) :
    a*b*(q*pa-q*pb)=q*q*(b-a) := by grind

-- If the alternative unit-resistance effective conductance is 1/r-1,
-- Rayleigh's comparison gives the indicated caps.
theorem base_cap (r C w : Rat) (hr : 0 < r) (hr1 : r < 1)
    (hC : C*r=1-r) (hw : w*(1+C/2) <= 1) :
    w*(1+r) <= 2*r := by
  have he : (1+C/2)*(2*r)=1+r := by grind
  have h := Rat.mul_le_mul_of_nonneg_right hw (by grind : 0 <= 2*r)
  grind

theorem modified_cap (r C w : Rat) (hr : 0 < r) (hr1 : r < 1)
    (hC : C*r=1-r) (hw : w*(1+3*C/4) <= 1) :
    w*(3+r) <= 4*r := by
  have he : (1+3*C/4)*(4*r)=3+r := by grind
  have h := Rat.mul_le_mul_of_nonneg_right hw (by grind : 0 <= 4*r)
  grind

-- Positive componentwise certified current bounds imply product bounds.
theorem product_upper (p pp u uu : Rat) (hp : 0 <= p) (hpp : 0 <= pp)
    (h : p <= u) (hh : pp <= uu) : p*pp <= u*uu := by
  have h1 := Rat.mul_le_mul_of_nonneg_right h hpp
  have h2 := Rat.mul_le_mul_of_nonneg_left hh (by grind : 0 <= u)
  grind

-- Component affine dual summation.
theorem tree_charge (rho lam n E k B : Rat)
    (h : E <= rho*n+lam*(k-2*B)) (ht : k=2*(B-1)) : E <= rho*n-2*lam := by grind

#print axioms dual_constants
#print axioms cap_value
#print axioms hub_increment
#print axioms cutoff_increment
#print axioms reciprocal_increment
#print axioms base_cap
#print axioms modified_cap
#print axioms product_upper
#print axioms tree_charge
end NBMinFour34
