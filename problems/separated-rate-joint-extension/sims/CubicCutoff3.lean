import Std

/-! Exact algebraic certificates for the cubic rational PF/lift phase diagram.

These are polynomial identities over Int (hence universal ring identities),
not a formalization of the analytic HCIZ, logarithmic derivative, or
exponential inequalities. -/
namespace CubicCutoff3

theorem distinct_modes (a b c A B C : Int) :
    (a*A + b*B + c*C)^2 - (A+B+C)*(a^2*A+b^2*B+c^2*C) =
      -A*B*(a-b)^2 - A*C*(a-c)^2 - B*C*(b-c)^2 := by grind

-- h=A+p*t+C*e, h'=p-C*e, h''=C*e, e=exp(-t)
theorem repeated_slow (A p C t e : Int) :
    (p-C*e)^2-(A+p*t+C*e)*(C*e) =
      p^2-C*e*(A+2*p+p*t) := by grind

-- h=A+(B+p*t)*e, h'=(p-B-p*t)*e,
-- h''=(B-2*p+p*t)*e
theorem repeated_fast (A B p t e : Int) :
    ((p-B-p*t)*e)^2-(A+(B+p*t)*e)*((B-2*p+p*t)*e) =
      p^2*e^2-A*e*(B-2*p+p*t) := by grind

theorem triple_mode (A B C t : Int) :
    (B+2*C*t)^2-(A+B*t+C*t^2)*(2*C) =
      B^2-2*A*C+2*B*C*t+2*C^2*t^2 := by grind

theorem triple_vertex (A B C t : Int) :
    2*((B+2*C*t)^2-(A+B*t+C*t^2)*(2*C)) =
      (B+2*C*t)^2+B^2-4*A*C := by grind

-- t is the shifted/scaled Laplace variable, q and p are the
-- sum and product of the shifted/scaled numerator roots.
theorem slow_partial_fraction (q p t : Int) :
    (q-p)*t*(t+1)+p*(t+1)+(1-q+p)*t^2 =
      t^2+q*t+p := by grind

theorem fast_partial_fraction (q p t : Int) :
    p*(t+1)^2+(1-p)*t*(t+1)-(1-q+p)*t =
      t^2+q*t+p := by grind

theorem slow_threshold (q p : Int) :
    p^2-(1-q+p)*(q+p) = q^2-q-p := by grind

theorem fast_threshold (q p : Int) :
    (1-q+p)^2-p*(1-p)-2*p*(1-q+p) =
      (q-1)^2-p := by grind

theorem slow_real_roots (u v : Int) :
    (u+v)^2-(u+v)-u*v = u^2+u*v+v^2-u-v := by grind

theorem slow_conjugate_roots (u w : Int) :
    (2*u)^2-(2*u)-(u^2+w^2) = 3*u^2-2*u-w^2 := by grind

theorem fast_conjugate_roots (u w : Int) :
    (2*u-1)^2-(u^2+w^2) = 3*u^2-4*u+1-w^2 := by grind

-- Clearing denominators by D>0: repeated numerator zero u=v=z/D
-- has phase threshold 3 z^2-2 z D >= 0 iff 3z >= 2D for z>0.
theorem repeated_zero_boundary_identity (z D : Int) :
    3*z^2-2*z*D = z*(3*z-2*D) := by grind

theorem repeated_zero_boundary_sign (z D : Int) (hz : 0 < z) :
    0 <= 3*z^2-2*z*D ↔ 0 <= 3*z-2*D := by
  rw [repeated_zero_boundary_identity]
  constructor
  · intro h
    by_cases hn : 0 <= 3*z-2*D
    · exact hn
    · have hneg : 3*z-2*D < 0 := by omega
      have := Int.mul_neg_of_pos_of_neg hz hneg
      omega
  · exact Int.mul_nonneg (by omega)

-- Difference certificates for the global W_2 sign arguments.
theorem slow_monotone_bound (A p t e : Int) :
    A+2*p - e*(A+2*p+p*t) =
      (A+p)*(1-e)+p*(1-e*(1+t)) := by grind

theorem fast_monotone_bound (A q t e : Int) :
    q^2*(e-1)+A*q*t = q^2*(e-1+t)+q*(A-q)*t := by grind

-- Exact strict witnesses on either side of the repeated-zero boundary,
-- after clearing denominators (u=v=3/4 and u=v=1/2).
example : (0 : Int) < 3*3^2-2*3*4 := by decide
example : (3*1^2-2*1*2 : Int) < 0 := by decide
example : (3*2^2-2*2*3 : Int) = 0 := by decide

end CubicCutoff3

#print axioms CubicCutoff3.distinct_modes
#print axioms CubicCutoff3.repeated_slow
#print axioms CubicCutoff3.repeated_fast
#print axioms CubicCutoff3.triple_mode
#print axioms CubicCutoff3.triple_vertex
#print axioms CubicCutoff3.slow_partial_fraction
#print axioms CubicCutoff3.fast_partial_fraction
#print axioms CubicCutoff3.slow_threshold
#print axioms CubicCutoff3.fast_threshold
#print axioms CubicCutoff3.slow_real_roots
#print axioms CubicCutoff3.slow_conjugate_roots
#print axioms CubicCutoff3.fast_conjugate_roots
#print axioms CubicCutoff3.repeated_zero_boundary_identity
#print axioms CubicCutoff3.repeated_zero_boundary_sign
#print axioms CubicCutoff3.slow_monotone_bound
#print axioms CubicCutoff3.fast_monotone_bound
