import Std

namespace TwoHubEndpoint64

def U (s t j Q D H : Int) : Int :=
  (t-1)*Q+s*(s-1)*(t-1)*D-(s-1)*j*H

def W (s t j Q D H P : Int) : Int :=
  (t-1)*Q+(s-1)*(s-2)*(t-1)*D-(s-2)*(j-1)*H+
  (s-1)*(t-1)*P-(j-1)*(P-1)

theorem safe_unsafe (s t j Q P R : Int) :
  U s t j Q (P-R) (P-2*R) - W s t j Q (P-R) (P-2*R) P =
  (s-1)*(t-2)*(P-2*R)+(j-1)*(2*R-1) := by
  unfold U W
  grind

theorem safe_unsafe_strict (s t j Q P R : Int)
    (hs : 2 <= s) (ht : 3 <= t) (hj : 1 <= j)
    (hR : 1 <= R) (hP : 2*R < P) :
    W s t j Q (P-R) (P-2*R) P < U s t j Q (P-R) (P-2*R) := by
  have h1 : 0 < (s-1)*(t-2) := Int.mul_pos (by omega) (by omega)
  have h2 : 0 < (s-1)*(t-2)*(P-2*R) := Int.mul_pos h1 (by omega)
  have h3 : 0 <= (j-1)*(2*R-1) := Int.mul_nonneg (by omega) (by omega)
  have h := safe_unsafe s t j Q P R
  omega

theorem safe_swap (s t Q D H : Int) :
  U s t s Q D H - U t s s Q D H =
  (t-s)*(Q-(s-1)*(t-1)*D+s*H) := by
  unfold U
  grind

theorem overlap_strict (s t j Q D H : Int) (hs : 2 <= s)
    (hj : j < s) (hH : 0 < H) : U s t s Q D H < U s t j Q D H := by
  have h1 : 0 < (s-1)*(s-j) := Int.mul_pos (by omega) (by omega)
  have h2 : 0 < (s-1)*(s-j)*H := Int.mul_pos h1 hH
  unfold U
  grind

theorem edge_hub_lower (s t : Int) (hs : 1 <= s) (ht : 2 <= t) :
  s+t-2 <= s*(t-1) := by
  have h : 0 <= (s-1)*(t-2) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The scaled difference between balanced and interior stationary costs.
-- z is the smaller hub fraction; L=1/(z(2-3z)).
theorem critical_factor (z : Int) :
  4*z*(2-3*z)+1-16*z*(1-z)^2 = (1-4*z)*(1-2*z)^2 := by grind

-- Rational arithmetic form of the same identity, with z=p/q.
theorem critical_factor_hom (p q : Int) :
  4*p*(2*q-3*p)*q+q^3-16*p*(q-p)^2 = (q-4*p)*(q-2*p)^2 := by grind

theorem stationary_smaller_dominates (p q : Int) (hp : 0 < p) (h : 2*p < q) :
  p*(q-p) < p*(2*q-3*p) := by
  have hh : 0 < p*(q-2*p) := Int.mul_pos hp (by omega)
  grind

def L (a K Q D P : Int) : Int :=
  (K-a)*Q+a*(a+1)*((K-a-2)*D+P)

def J (a K M : Int) : Int := 2*(a+1)*K-M-(a+1)*(3*a+4)

theorem adjacent (a K M R : Int) :
  L (a+1) K (1+(M-1)*(1+(M-2)*R)) (1+(M-3)*R) (1+(M-2)*R) -
  L a K (1+(M-1)*(1+(M-2)*R)) (1+(M-3)*R) (1+(M-2)*R) =
  J a K M*(1+(M-3)*R)+2*a*R := by
  unfold L J
  grind

theorem negative_step (a D R j : Int) (ha : 1 <= a) (hR : 0 < R)
    (hD : 2*a*R < D) (hj : j <= -1) : j*D+2*a*R < 0 := by
  have haR : 0 < a*R := Int.mul_pos (by omega) hR
  have hd : 0 < D := by grind
  have hm : 0 <= (-j-1)*D := Int.mul_nonneg (by omega) (by omega)
  grind

theorem nonnegative_step (a D R j : Int) (ha : 1 <= a) (hR : 0 < R)
    (hD : 0 < D) (hj : 0 <= j) : 0 < j*D+2*a*R := by
  have h1 : 0 <= j*D := Int.mul_nonneg hj (by omega)
  have h2 : 0 < a*R := Int.mul_pos (by omega) hR
  grind

theorem root_form (a K M : Int) : J a K M = (a+1)*(2*K-3*(a+1)-1)-M := by
  unfold J
  grind

#print axioms safe_unsafe
#print axioms safe_unsafe_strict
#print axioms safe_swap
#print axioms overlap_strict
#print axioms edge_hub_lower
#print axioms critical_factor
#print axioms critical_factor_hom
#print axioms stationary_smaller_dominates
#print axioms adjacent
#print axioms negative_step
#print axioms nonnegative_step
#print axioms root_form
end TwoHubEndpoint64
