import Std

/- Polynomial bridge for the two-branch pushforward. All analytic arguments
   (change of variables, differentiation, integrability) are written proofs. -/
namespace DesaiOneCrossingAgent2

-- The residual sign combination factors into the Jacobian term and a
-- symmetric cubic term; the exponents e are carried as independent factors.
theorem residual_factor (x y X Y : Int) (h : x+y=1) :
    X*(x*x-x*y-2*y*y)-Y*(x*x*x+y*y*y) =
    X*(3*x-2)-Y*(1-3*x*y) := by
  have hy : y=1-x := by omega
  subst y
  grind

theorem branch_relation (r : Int) :
    (r*(1+r))^2*((1+r+r*r)-r*(1+r)) =
    (1+r)^2*((1+r+r*r)-(1+r)) := by grind

theorem branch_jacobians (r : Int) :
    3*(1+r)-2*(1+r+r*r)=(1-r)*(1+2*r) ∧
    2*(1+r+r*r)-3*r*(1+r)=(1-r)*(2+r) := by grind

theorem lower_cubic (r : Int) :
    (r*(1+r))^3+1=(1+r+r*r)*(1-r+2*r^3+r^4) := by grind

theorem upper_cubic (r : Int) :
    (1+r)^3+r^6=(1+r+r*r)*(1+2*r-r^3+r^4) := by grind

-- Clear denominators in H_a partial fractions.
theorem lower_partial_fraction (r : Int) :
    2*(1-r+2*r^3+r^4) =
    (2+r)*(1+r)-2*r*(1-r)*(2+r)*(1+r)
       -2*(1-r)*(1+r)+(1-r)*(2+r) := by grind

theorem lower_half_bound_polynomial (r : Int) :
    (1+r)^2*(1-r) - (1-2*r*(1-r)) = r*(3-3*r-r*r) := by grind

theorem derivative_upper_ratio (t : Int) :
    (-1+2*t)*(1-2*t)+2*(1-t+t*t)=1+2*t-2*t*t := by grind

-- Cross-multiplied Bernoulli bound used in the monotonicity of the
-- negative lower-branch contribution. Avoids calculus in the kernel.
theorem bernoulli_step (a b : Nat) (n : Nat) :
    a^n*(a+n*b) ≤ (a+b)^n*a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    have h1 := Nat.mul_le_mul_right (a+b) ih
    have h2 : a*(a+(n+1)*b) ≤ (a+b)*(a+n*b) := by
      have h := Nat.zero_le (n*b*b)
      grind
    have h3 := Nat.mul_le_mul_left (a^n) h2
    grind

-- More directly useful: (a+b)^n >= a^n+n*b*a^(n-1), n>=1.
theorem bernoulli_scaled (a b : Nat) (n : Nat) :
    a^(n+1)+(n+1)*b*a^n ≤ (a+b)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ (a+b)]
    have h := Nat.mul_le_mul_right (a+b) ih
    rw [Nat.pow_succ a (n+1), Nat.pow_succ a n] at *
    have hz := Nat.zero_le ((n+1)*b*b*a^n)
    grind

end DesaiOneCrossingAgent2
#print axioms DesaiOneCrossingAgent2.residual_factor
#print axioms DesaiOneCrossingAgent2.branch_relation
#print axioms DesaiOneCrossingAgent2.branch_jacobians
#print axioms DesaiOneCrossingAgent2.lower_cubic
#print axioms DesaiOneCrossingAgent2.upper_cubic
#print axioms DesaiOneCrossingAgent2.lower_partial_fraction
#print axioms DesaiOneCrossingAgent2.lower_half_bound_polynomial
#print axioms DesaiOneCrossingAgent2.derivative_upper_ratio
#print axioms DesaiOneCrossingAgent2.bernoulli_step
#print axioms DesaiOneCrossingAgent2.bernoulli_scaled
