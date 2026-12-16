import Std
namespace NBCliqueTree36
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have h' : 0 <= -x := by grind
    have h'' := Rat.mul_nonneg h' h'
    grind

-- The two dual equalities and exact relation of the optimal density to A.
-- z D = 1, den = 1+(D-2)(D+1).
theorem dual_coefficients (D z A rho lam den : Rat)
    (hz : z*D=1) (hden : den=D*D-D-1)
    (hrho : rho*den=1-z+(D-2)*A)
    (hlam : lam=(D+1)*rho-A) :
    rho+lam*(D-2)=1-z ∧
    (lam-z)*den=1-A ∧
    (1-D*rho)*den=D*(D-2)*(1-A) := by grind

-- At the hub type, adding bridges costs at most z^2 each.
theorem hub_increment (D k z x : Rat)
    (hD : 3 <= D) (hk : D <= k) (hz : z*D=1)
    (hx : x*k=1) : z-x <= (k-D)*z*z := by
  have hkp : 0 < k := by grind
  have he : ((k-D)*z*z-(z-x))*k=(k-D)*(k-D)*z*z := by grind
  have h3 : 0 <= ((k-D)*z*z-(z-x))*k := by
    rw [he]
    have hp := Rat.mul_nonneg (sq_nonneg (k-D)) (sq_nonneg z)
    grind
  exact Rat.le_of_mul_le_mul_right (by grind : (z-x)*k <= ((k-D)*z*z)*k) hkp

-- The rational part of the clique perturbation upper bound has slope <= z^2.
-- q / a, q / b are inverse average degrees, each at most z.
theorem rational_increment (k0 k z p r : Rat)
    (hk : k0 <= k) (hz : 0 <= z)
    (hp : 0 <= p) (hr : 0 <= r) (hpz : p <= z) (hrz : r <= z) :
    (k-k0)*p*r <= (k-k0)*z*z := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hpz hr
  have h2 := Rat.mul_le_mul_of_nonneg_left hrz hz
  have h3 : p*r <= z*z := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (by grind : 0 <= k-k0)
  grind

theorem reciprocal_product (a b p q : Rat)
    (ha : 0 <= a) (hb : 0 <= b)
    (hp : p*(1+a)=1) (hq : q*(1+b)=1) :
    p*q >= 1-a-b := by
  have hpos : 0 < (1+a)*(1+b) := Rat.mul_pos (by grind) (by grind)
  have h1 := Rat.mul_nonneg (sq_nonneg a) (by grind : 0 <= 1+b)
  have h2 := Rat.mul_nonneg (sq_nonneg b) (by grind : 0 <= 1+a)
  have h3 := Rat.mul_nonneg ha hb
  have he : (p*q-(1-a-b))*(1+a)*(1+b) = a*a*(1+b)+b*b*(1+a)+a*b := by grind
  have h4 : 0 <= (p*q-(1-a-b))*((1+a)*(1+b)) := by grind
  exact Rat.le_of_mul_le_mul_right (by grind : (1-a-b)*((1+a)*(1+b)) <= p*q*((1+a)*(1+b))) hpos

-- Exact cap-centered dot product (D ordinary ports, one distinguished port).
-- For the distinguished current p vs ordinary current r, and p' vs r',
-- subtract the uniform 1/D term. Multiplication by D avoids division.
theorem cap_centered (D p r pp rr : Rat)
    (h : p+(D-1)*r=1) (hh : pp+(D-1)*rr=1) :
    D*(p*pp+(D-1)*r*rr)-1=(D-1)*(p-r)*(pp-rr) := by grind

-- Convex reciprocal difference for the inverse average in the clique estimate.
theorem reciprocal_increment (q a b pa pb : Rat)
    (ha : pa*a=q) (hb : pb*b=q) :
    a*b*(q*pa-q*pb)=q*q*(b-a) := by grind

-- Small-clique dual polynomial minima, two ranges.
theorem small_q_first (D q : Rat) (hD : 100 <= D)
    (hq : 3 <= q) (hqh : 2*q <= D) :
    3*(D-1) <= q*(D-q+2) := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= q-3) (by grind : 0 <= D-q-1)
  have he : q*(D-q+2)-3*(D-1)=(q-3)*(D-q-1) := by grind
  grind

theorem small_q_second (D q : Rat) (hD : 100 <= D)
    (hq : D <= 2*q) (hqd : q <= D) :
    2*D <= q*(D-q+2) := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= D-q) (by grind : 0 <= q-2)
  have he : q*(D-q+2)-2*D=(D-q)*(q-2) := by grind
  grind

-- The fixed-D linear-program dual upper bound summed over component tree.
theorem tree_charge (rho lam n E k B : Rat)
    (h : E <= rho*n+lam*(k-2*B)) (ht : k=2*(B-1)) :
    E <= rho*n-2*lam := by grind

#print axioms dual_coefficients
#print axioms hub_increment
#print axioms rational_increment
#print axioms reciprocal_product
#print axioms cap_centered
#print axioms reciprocal_increment
#print axioms small_q_first
#print axioms small_q_second
#print axioms tree_charge
end NBCliqueTree36
