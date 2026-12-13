import Std

/-! Rational algebra for the weighted quadratic Sturm extension.
The jet a(j) is the j-th derivative at zero; multiplication by z acts as
j*a(j-1). The file checks the all-order differentiated recurrence and
scalar identities used in the monotonicity proof. Real root existence,
continuity, and the logarithmic derivative argument are proved in prose. -/
namespace FerroniWeighted121

def Jet := Nat → Rat

def shift (k : Nat) (a : Jet) : Jet := fun j => a (j+k)

/-- Coefficients in exponential-jet normalization of
(z^2+z-q) a' + (lambda*z+gamma) a. -/
def T (q lam gam : Rat) (a : Jet) : Jet := fun j =>
  -q * a (j+1) + ((j : Rat)+gam) * a j +
    (j : Rat)*((j : Rat)-1+lam)*a (j-1)

/-- All orders, including derivative orders exceeding the polynomial degree.
For k>=1, D^k T = T with shifted weights, plus k(lambda+k-1)D^(k-1). -/
theorem shifted_operator (q lam gam : Rat) (a : Jet) (k : Nat) (hk : k>0) :
    shift k (T q lam gam a) = fun j =>
      T q (lam+2*(k : Rat)) (gam+(k : Rat)) (shift k a) j +
        (k : Rat)*(lam+(k : Rat)-1)*shift (k-1) a j := by
  funext j
  simp only [shift,T]
  cases j with
  | zero =>
    simp only [Nat.zero_add,Rat.natCast_ofNat,Nat.zero_sub]
    rw [show (1+k) = k+1 by omega]
    grind
  | succ j =>
    have h1 : j+1+k-1 = j+k := by omega
    have h2 : j+1-1+k = j+k := by omega
    have h3 : j+1+(k-1) = j+k := by omega
    have h4 : j+1+1+k = j+1+k+1 := by omega
    rw [h1,h2,h3,h4,Rat.natCast_add]
    grind

theorem unshifted_operator (q lam gam : Rat) (a : Jet) :
    shift 0 (T q lam gam a) = T q lam gam (shift 0 a) := by rfl

def Q (q z : Rat) := z*z+z-q

def Qd (z : Rat) := 2*z+1

/-- Scalar numerator in (Q(z)/(z-r))'. -/
theorem quotient_numerator (q z r : Rat) :
    Qd z*(z-r)-Q q z = (z-r)*(z-r)-Q q r := by
  unfold Qd Q
  grind

/-- For an exterior negative root r, and x>=0, the contribution to
(Q f'/f)' has strictly positive numerator.  This uses no pole-spacing
or magnitude bound on the exterior root. -/
theorem negative_root_numerator (q z r : Rat) (hq : q>0) (hz : z≥0) (hr : r<0) :
    (z-r)*(z-r)-Q q r > 0 := by
  have hzr : z-r≥0 := by grind
  have h1 : z*(z-r)≥0 := Rat.mul_nonneg hz hzr
  have h2 : z*(-r)≥0 := Rat.mul_nonneg hz (by grind)
  unfold Q
  grind

/-- For an interior root r (Q(r)<=0), its pole contribution is positive
at every distinct x, including x>=0. -/
theorem interior_root_numerator (q z r : Rat) (h : Q q r≤0) (hne : z≠r) :
    (z-r)*(z-r)-Q q r > 0 := by
  have hne' : z-r≠0 := by grind
  have hh : (z-r)*(z-r)>0 := by
    by_cases hlt : z-r<0
    · have hpos : -(z-r)>0 := by grind
      have hp := Rat.mul_pos hpos hpos
      grind
    · have hgt : z-r>0 := by grind
      exact Rat.mul_pos hgt hgt
  grind

/-- Arbitrary positive weights: P_2(z,-q) has the displayed coefficients.
The discriminant increases strictly from q=0. -/
def A (l0 l1 : Rat) := l0*(1+l1)
def B (l0 l1 g0 g1 : Rat) := l0*(1+g1)+l1*g0
def C (l0 g0 g1 q : Rat) := g0*g1-l0*q
def disc (l0 l1 g0 g1 q : Rat) :=
  B l0 l1 g0 g1 * B l0 l1 g0 g1 - 4*A l0 l1 * C l0 g0 g1 q

theorem disc_increase (l0 l1 g0 g1 q : Rat) :
    disc l0 l1 g0 g1 q = disc l0 l1 g0 g1 0 + 4*l0*l0*(1+l1)*q := by
  unfold disc A B C
  grind

theorem two_bad_example : disc 1 1 10 10 1 = -351 := by unfold disc A B C; grind

#print axioms shifted_operator
#print axioms unshifted_operator
#print axioms quotient_numerator
#print axioms negative_root_numerator
#print axioms interior_root_numerator
#print axioms disc_increase
#print axioms two_bad_example
end FerroniWeighted121
