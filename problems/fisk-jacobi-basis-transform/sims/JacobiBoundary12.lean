import Std
namespace JacobiBoundary12

def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a + (n : Rat))

def factR : Nat → Rat
  | 0 => 1
  | n+1 => factR n * ((n+1 : Nat) : Rat)

-- Polynomial identity underlying the duplication formula for half-integers.
theorem half_step (n : Rat) :
    (n+1/2) * 4 * (n+1) = (2*n+1)*(2*n+2) := by grind

-- Half-parameter rising factorial, in a denominator-free form.
theorem half_rise (n : Nat) :
    (4 : Rat)^n * factR n * rise (1/2) n = factR (2*n) := by
  induction n with
  | zero => simp [factR, rise]
  | succ n ih =>
    rw [rise, Rat.pow_succ, factR]
    have he : 2*(n+1) = (2*n+1)+1 := by omega
    rw [he, factR, factR]
    push_cast
    grind [half_step]

-- Positive kernel in the compound-Poisson proof of the negative-sum obstruction.
theorem exp_kernel_factor (p q : Rat) :
    q+q*p-p-q*q=(q-p)*(1-q) := by grind

theorem exp_kernel_pos (p q : Rat) (hpq : p<q) (hq : q<1) :
    0 < q+q*p-p-q*q := by
  rw [exp_kernel_factor]
  exact Rat.mul_pos (by grind) (by grind)

-- Each ratio in the leading coefficient quotient is strictly below one when d<1/2.
theorem ratio_gap (k d : Rat) :
    (k+1/2)*(k+2*d)-(k+d)*(k+d+1/2) = d*(1/2-d) := by grind

theorem ratio_gap_pos (k d : Rat) (hd : 0<d) (hd2 : d<1/2) :
    (k+d)*(k+d+1/2) < (k+1/2)*(k+2*d) := by
  have h := Rat.mul_pos hd (show 0<1/2-d by grind)
  have he := ratio_gap k d
  grind

-- Jacobi ODE coefficient gap gives the next-to-leading coefficient ratio.
theorem ode_subleading_gap (n s : Rat) :
    n*(n+s+1)-(n-1)*(n+s)=2*n+s := by grind

theorem zero_sum_subleading (n a b L M : Rat) (hn : 0<n)
    (h : (2*n)*M=(a-b)*n*L) : 2*M=(a-b)*L := by
  have hh : n * (2*M-(a-b)*L)=0 := by grind
  have hn0 : n ≠ 0 := by grind
  have he : 2*M-(a-b)*L=0 := by
    rcases (Rat.mul_eq_zero.mp hh) with h0 | h0
    · contradiction
    · exact h0
  grind

-- Endpoint derivative identity for nth coefficient: n(n+a+b-1)/(2a).
-- At a double zero the Euler combination leaves only y^2 Q''.
theorem endpoint_euler (a b y f' f'' : Rat) :
    y*f'+y*y*f''+(a+b-1)*y*f' = y*y*f''+(a+b)*y*f' := by grind

theorem endpoint_double (a b y f' f'' : Rat) (hy : 0<y) (h1 : f'=0)
    (h2 : 0<f'') : 0 < y*f'+y*y*f''+(a+b-1)*y*f' := by
  subst f'
  have h := Rat.mul_pos (Rat.mul_pos hy hy) h2
  grind

-- Bessel series H(y)=sum (-y/4)^n/(n!)^2 at y=9:
-- alternating terms from n=1 strictly decrease, so the fourth partial sum
-- is an upper bound. The strict rational inequality is kernel checked.
theorem bessel_sign_at_nine :
    (1:Rat)-9/4+(9/4)^2/4-(9/4)^3/36+(9/4)^4/576 < 0 := by grind

theorem bessel_tail_ratio (n : Rat) (hn : 2≤n) :
    (9:Rat)/4 < n*n := by
  have hh := Rat.mul_nonneg (show 0≤n-2 by grind) (show 0≤n+2 by grind)
  grind

-- Endpoint asymptotic scale: p=a-3/2, delta=3a-3/2.
-- In the range 1/2<a<5/6 the algebraic term dominates the
-- first error of the oscillatory contribution; the velocity diverges.
theorem endpoint_asymptotic_scale (a : Rat) (h1 : 1/2<a) (h2 : a<5/6) :
    0<3*a-3/2 ∧ 3*a-3/2<1 ∧ a-3/2-1 < -2*a := by grind

-- Exact cubic counterexample at alpha=-1/2, beta=1/2, r=11/10.
def P0 (_x : Rat) : Rat := 1
def P1 (x : Rat) : Rat := x-1/2
def P2 (x : Rat) : Rat := 3*x*x/2-3*x/4-3/8
def P3 (x : Rat) : Rat := 5*x*x*x/2-5*x*x/4-5*x/4+5/16

theorem cubic_image (x : Rat) :
    6000 * (P3 x / 6 - 3*(11/10)*P2 x/2 +
      3*(11/10)^2*P1 x - (11/10)^3*P0 x) =
      2500*x^3-16100*x^2+27955*x-14851 := by
  unfold P0 P1 P2 P3
  grind

def cubicDisc (a b c d : Int) : Int :=
    b*b*c*c-4*a*c*c*c-4*b*b*b*d-27*a*a*d*d+18*a*b*c*d

theorem cubic_disc_value :
    cubicDisc 2500 (-16100) 27955 (-14851) = -239906558750000 := by decide

theorem cubic_disc_negative :
    cubicDisc 2500 (-16100) 27955 (-14851) < 0 := by
  rw [cubic_disc_value]
  decide

-- Degree-two conditions of A5 at the same parameter pair.
theorem quadratic_test_at_cubic_example :
    (0:Rat)<4 ∧ 0 < 4-13*(1/2)^2 := by grind

#print axioms half_step
#print axioms half_rise
#print axioms exp_kernel_factor
#print axioms exp_kernel_pos
#print axioms ratio_gap
#print axioms ratio_gap_pos
#print axioms ode_subleading_gap
#print axioms zero_sum_subleading
#print axioms endpoint_euler
#print axioms endpoint_double
#print axioms bessel_sign_at_nine
#print axioms bessel_tail_ratio
#print axioms endpoint_asymptotic_scale
#print axioms cubic_image
#print axioms cubic_disc_value
#print axioms cubic_disc_negative
#print axioms quadratic_test_at_cubic_example
end JacobiBoundary12
