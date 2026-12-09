import Lean
namespace PairedContinuedFraction15
set_option maxHeartbeats 3000000

-- At x=0, each opposite pair contributes a multiple of its pair sum.
theorem pair_sum_gcd_dvd_target (h p q r s t u N : Int)
    (hp : h ∣ p+q) (hr : h ∣ r+s) (ht : h ∣ t+u)
    (hN : N=p^3+q^3+r^3+s^3+t^3+u^3) : h ∣ N := by
  obtain ⟨i, hi⟩ := hp
  obtain ⟨j, hj⟩ := hr
  obtain ⟨k, hk⟩ := ht
  refine ⟨i*(p^2-p*q+q^2)+j*(r^2-r*s+s^2)+k*(t^2-t*u+u^2), ?_⟩
  calc
    N = (p+q)*(p^2-p*q+q^2)+(r+s)*(r^2-r*s+s^2)+(t+u)*(t^2-t*u+u^2) := by
      rw [hN]; grind (splits := 0)
    _ = _ := by rw [hi,hj,hk]; grind (splits := 0)

-- A chart can be chosen by permuting the three coordinates; q,r,s are squared slopes.
def P (q r s d e : Int) : Int := q^3*(d^3+e^3)-(r*d+s*e)^3
def Q (q r s d e : Int) : Int := 3*q^2*d*e*(r*d+s*e)

theorem cleared_chart (q r s h g u d e k N : Int)
    (hL : q*u+r*d+s*e=0)
    (hN : 4*g^2*N=h^3*g^2*(u^3+d^3+e^3)-3*h*u*d*e*k^2) :
    4*g^2*q^3*N=h^3*g^2*P q r s d e+h*Q q r s d e*k^2 := by
  have hu : q*u= -(r*d+s*e) := by omega
  have hcube : q^3*u^3= -(r*d+s*e)^3 := by
    calc
      q^3*u^3=(q*u)^3 := by grind
      _ = _ := by rw [hu]; grind
  have hprod : q^3*u= -(q^2*(r*d+s*e)) := by
    calc
      q^3*u=q^2*(q*u) := by grind
      _ = _ := by rw [hu]; grind
  calc
    4*g^2*q^3*N=q^3*(4*g^2*N) := by grind
    _ = q^3*(h^3*g^2*(u^3+d^3+e^3)-3*h*u*d*e*k^2) := by rw [hN]
    _ = h^3*g^2*(q^3*u^3+q^3*(d^3+e^3))-3*h*(q^3*u)*d*e*k^2 := by grind
    _ = _ := by rw [hcube,hprod]; unfold P Q; grind

-- Exact values on the three zero directions of the parameter coefficient.
theorem at_axis_d (q r s : Int) : P q r s 1 0=q^3-r^3 ∧ Q q r s 1 0=0 := by
  unfold P Q; grind
theorem at_axis_e (q r s : Int) : P q r s 0 1=q^3-s^3 ∧ Q q r s 0 1=0 := by
  unfold P Q; grind
theorem at_axis_l (q r s : Int) : P q r s (-s) r=q^3*(r^3-s^3) ∧ Q q r s (-s) r=0 := by
  unfold P Q; grind

-- Cleared exact cubic division. The remainder is quadratic in the small coordinate.
theorem cubic_division (q r s d e : Int) :
    r^2*P q r s d e =
      d*(r*d+s*e)*(r*(q^3-r^3)*d-(2*r^3+q^3)*s*e)+
        e^2*((q^3-r^3)*s^2*d+r^2*(q^3-s^3)*e) := by
  unfold P; grind

-- Convergent determinant is preserved up to sign by each continued-fraction step.
theorem cf_step (a p pprev q qprev : Int) :
    (a*p+pprev)*q-p*(a*q+qprev)= -(p*qprev-pprev*q) := by grind

-- Any common divisor of an integer specialization divides the fixed determinant.
theorem det_divisor (d p q pp qp delta : Int)
    (hp : d ∣ p) (hq : d ∣ q) (hdet : p*qp-pp*q=delta) : d ∣ delta := by
  obtain ⟨i,hi⟩ := hp
  obtain ⟨j,hj⟩ := hq
  refine ⟨i*qp-pp*j, ?_⟩
  rw [←hdet,hi,hj]; grind

-- Homogeneity and exact cross-product comparison, no approximate equality.
def H (q r s h g t d e : Int) := h^3*g^2*P q r s d e+h*Q q r s d e*t

theorem homogeneous (q r s h g t d e z : Int) :
    H q r s h g t (z*d) (z*e) = z^3*H q r s h g t d e := by
  unfold H P Q; grind

theorem projective_coincidence (q r s h g t d e p v : Int)
    (he : v*d=e*p) : v^3*H q r s h g t d e=e^3*H q r s h g t p v := by
  calc
    v^3*H q r s h g t d e=H q r s h g t (v*d) (v*e) := (homogeneous q r s h g t d e v).symm
    _ = H q r s h g t (e*p) (e*v) := by rw [he, Int.mul_comm v e]
    _ = _ := homogeneous q r s h g t p v e

#print axioms pair_sum_gcd_dvd_target
#print axioms cleared_chart
#print axioms at_axis_d
#print axioms at_axis_e
#print axioms at_axis_l
#print axioms cubic_division
#print axioms cf_step
#print axioms det_divisor
#print axioms homogeneous
#print axioms projective_coincidence
end PairedContinuedFraction15
