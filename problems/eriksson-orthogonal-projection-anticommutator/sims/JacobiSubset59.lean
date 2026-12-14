import Std

/- All-order scalar identities for the general-beta integration-by-parts
   and finite Jacobi-node subset recurrence. The analytic integrations,
   Jacobi orthogonality and real-root crossing proof are not formalized. -/
namespace JacobiSubset59

def phi (u : Int) : Int := u*(1-u)
def psi (u a b : Int) : Int := a+1-(a+b+2)*u
def lam (j a b : Int) : Int := j*(j+a+b+1)
def f (x u : Int) : Int := x^2-2*u*x-phi u

-- Polynomial-cleared divided differences used in continuous IBP.
theorem one_resolvent (z u : Int) :
    phi u = phi z + (z-u)*(u+z-1) := by unfold phi; grind

theorem drift_resolvent (z u a b : Int) :
    psi u a b = psi z a b + (z-u)*(a+b+2) := by unfold psi; grind

theorem pair_resolvent (z u v : Int) :
    phi u*(z-v)-phi v*(z-u) =
      (u-v)*(phi z+(z-u)*(z-v)) := by unfold phi; grind

theorem cross_resolvent (z y u : Int) :
    phi y*(z-u)-phi z*(y-u) = (z-y)*(phi u+(z-u)*(y-u)) := by
  unfold phi
  grind

-- Pair cancellation for fixed retained set T: one unordered pair
-- of outside nodes contributes +2 times the common retained product.
theorem pair_cancel (u v y P : Int) :
    (-2)*P*((y-u)-(y-v)) = 2*P*(u-v) := by grind

-- Spectral coefficient recurrence and its positive-denominator factors.
theorem spectral_gap (m i a b : Int) :
    lam m a b-lam i a b = (m-i)*(m+i+a+b+1) := by unfold lam; grind

theorem gap_difference (m i a b q : Int) :
    (m-i)*(q+m+i+a+b+1)-(m-i-1)*(q+m+i+a+b+2) =
      q+2*i+a+b+2 := by grind

theorem ratio_factor (m i a b q : Int) :
    (m-i-1)*(q+m+i+a+b+2)+q*(2*i+a+b+3) =
      (m+i+a+b+2)*(q+m-i-1) := by grind

theorem reciprocal_integer_telescoping (m i a b q : Int) :
    (m+q-i)*(m+q+i+a+b+1) = lam (m+q) a b-lam i a b := by
  unfold lam
  grind

-- Ordered-pair count factor: if the complement has q+1 indices,
-- each unordered pair contributes exactly two copies.
theorem two_choose_two (q : Nat) : 2 * ((q+1)*q/2) = (q+1)*q := by
  apply Nat.mul_div_cancel'
  by_cases h : q % 2 = 0
  · have hd : 2 ∣ q := Nat.dvd_of_mod_eq_zero h
    exact Nat.dvd_trans hd (Nat.dvd_mul_left q (q+1))
  · have hd : 2 ∣ q+1 := Nat.dvd_of_mod_eq_zero (by omega)
    exact Nat.dvd_trans hd (Nat.dvd_mul_right (q+1) q)

-- All-order actual rational recurrence in the special integer reciprocal
-- case: adjoining one lambda factor shifts the degree index.
theorem omitted_degree_factor (n m i a b : Int) :
    (lam m a b-lam i a b) * (n-m)*(n-m+1) =
      (m-i)*(m+i+a+b+1)*(n-m)*(n-m+1) := by
  rw [spectral_gap]

theorem specialization (t u : Int) :
    (t^2-u)*((1-t)^2-u) = f (t*(t-1)) u := by unfold f phi; grind

#print axioms one_resolvent
#print axioms drift_resolvent
#print axioms pair_resolvent
#print axioms cross_resolvent
#print axioms pair_cancel
#print axioms spectral_gap
#print axioms gap_difference
#print axioms ratio_factor
#print axioms reciprocal_integer_telescoping
#print axioms two_choose_two
#print axioms omitted_degree_factor
#print axioms specialization
end JacobiSubset59
