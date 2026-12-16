import Std
namespace BiroNoResonance57

/-- Integer ranges for all scalar factors in the second exact-degree proof. -/
theorem ranges (e w t h j p i : Int)
    (hw : 0 ≤ w) (he : e > 11*w+14)
    (ht : t=9*e-4*w) (hh : h=2*e-w) (hj : j=e-w)
    (hp : p>t) (hi : 0≤i ∧ i<h) :
    0 < e ∧ e < p ∧ 0 < h ∧ h < p ∧ 0 < h+e ∧ h+e < p ∧ 10 < p ∧
    t+1 < 5*h+i ∧ 5*h+i < 2*t ∧
    t+1 < 6*h+i ∧ 6*h+i < 2*t ∧
    3*t+3 < 16*h+3*e ∧ 16*h+3*e < 4*t ∧
    2*t+2 < j+9*h ∧ j+9*h < 3*t := by omega

/-- If p is one of the first three values congruent to 1 mod t, or at
    least the fourth, then every integer in the indicated gap is a unit. -/
theorem gap_one (t p a : Int) (_ht : t>0)
    (hp : p=t+1 ∨ p≥2*t+1) (ha : t+1<a) (hb : a<2*t) : a%p≠0 := by
  rcases hp with hp | hp
  · have h1 : 0<a-p := by omega
    have h2 : a-p<p := by omega
    have hr : (a-p)%p=a%p := by simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-p) h2] at hr
    omega
  · rw [Int.emod_eq_of_lt (by omega : 0≤a) (by omega : a<p)]
    omega

theorem gap_two (t p a : Int) (_ht : t>0)
    (hp : p=t+1 ∨ p=2*t+1 ∨ p≥3*t+1) (ha : 2*t+2<a) (hb : a<3*t) : a%p≠0 := by
  rcases hp with hp | hp | hp
  · have h1 : 0<a-2*p := by omega
    have h2 : a-2*p<p := by omega
    have hr : (a-2*p)%p=a%p := by
      rw [show a-2*p=a+p*(-2) by omega]
      simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-2*p) h2] at hr
    omega
  · have h1 : 0<a-p := by omega
    have h2 : a-p<p := by omega
    have hr : (a-p)%p=a%p := by simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-p) h2] at hr
    omega
  · rw [Int.emod_eq_of_lt (by omega : 0≤a) (by omega : a<p)]
    omega

theorem gap_three (t p a : Int) (_ht : t>0)
    (hp : p=t+1 ∨ p=2*t+1 ∨ p=3*t+1 ∨ p≥4*t+1)
    (ha : 3*t+3<a) (hb : a<4*t) : a%p≠0 := by
  rcases hp with hp | hp | hp | hp
  · have h1 : 0<a-3*p := by omega
    have h2 : a-3*p<p := by omega
    have hr : (a-3*p)%p=a%p := by
      rw [show a-3*p=a+p*(-3) by omega]
      simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-3*p) h2] at hr
    omega
  · have h1 : 0<a-p := by omega
    have h2 : a-p<p := by omega
    have hr : (a-p)%p=a%p := by simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-p) h2] at hr
    omega
  · have h1 : 0<a-p := by omega
    have h2 : a-p<p := by omega
    have hr : (a-p)%p=a%p := by simp
    rw [Int.emod_eq_of_lt (by omega : 0≤a-p) h2] at hr
    omega
  · rw [Int.emod_eq_of_lt (by omega : 0≤a) (by omega : a<p)]
    omega

/-- Numerator constants in the full high-precision reciprocal identities. -/
theorem corrected_scalars (t e h b v u a rho : Int)
    (ht : t=4*h+e) (hb : 2*b=t-u) (hv : 2*v=t+u)
    (ha : a=b-h) (hr : rho=v-2*h) :
    3*a-(v-2*u)=h+e ∧ 3*rho+(v-2*u)=2*(h+e) := by omega

/-- Cleared formula for the first Wronskian coefficient; checked as a polynomial identity. -/
theorem z_formula_identity (e h a b : Int) :
    3*(5*h+e)*(6*h+e)*(6*e*a-5*e*b)
    = 6*e*(6*h+e)*(3*(5*h+e)*a)
      -5*e*(5*h+e)*(3*(6*h+e)*b) := by grind

theorem z_formula_rhs (e h gamma : Int) :
    6*e*(6*h+e)*(-5*gamma*h*(h+e))
      -5*e*(5*h+e)*(12*gamma*h*(h+e))
    = -30*gamma*e*h*(h+e)*(16*h+3*e) := by grind

/-- Characteristic-independent exponent reduction for the exact enumerator. -/
theorem exponent (e w k d5 d6 dz eps : Int)
    (h5 : d5=k-e+2*w) (h6 : d6=2*(k-e+w))
    (hz : dz=2*e+w-2*k) (hk : 2*k≤2*e+w)
    (_hw : 0≤w) (heps : 0≤eps ∧ eps≤1) :
    d5+d6+dz+w+eps+1=k-e+6*w+eps+1 ∧
    2*(d5+d6+dz+w+eps+1)≤13*w+4 ∧
    (k-e+6*w+2*eps+5)-(d5+d6+dz+w+eps+1)=eps+4 := by omega

#print axioms ranges
#print axioms gap_one
#print axioms gap_two
#print axioms gap_three
#print axioms corrected_scalars
#print axioms z_formula_identity
#print axioms z_formula_rhs
#print axioms exponent
end BiroNoResonance57
