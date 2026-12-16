import Std

namespace SerreMixed7

def un (n k t : Rat) : Rat :=
  (k-1)*(n-1)+(2*(n-1)-k*(n-k))*t-(n-k-1)*t*t

def sn (n k t : Rat) : Rat :=
  k*n*(k-1)*t+(k-1)*(n-1)*(t-1)*(t-1)

-- Common denominator n*(k-1)*k*l*(n-k)*(n-l)*t*s.
theorem mixed_objective (n k l t s : Rat) :
  -n*(k-1)*l*(n-l)*s*un n k t
  -n*(k-1)*k*(n-k)*t*un n l s
  +n*(k-1)*k*l*(n-2)*(k-1+t)*(l-1+s)*t*s
  +(n-k)*sn n k t*sn n l s =
  n*(k-1)*k*l*t*s*
    (n*(n-1)*(l-2)+n*(n-2)*s-(n-2)*(n-1+s)*(1-t))
  +n*(k-1)*l*s*(n-1)*(n-1)*(l-k)*(t-1)*(t-1)
  +(k-1)*(n-k)*(l-1)*(n-1)*(n-1)*(t-1)*(t-1)*(s-1)*(s-1) := by
  unfold un sn
  grind

theorem threshold_factor (n k l : Rat) :
  (n-2)*(n-1)*(n-1)*((n-2)*k*l-4*(l-1)*(n-k)) =
  (n-2)*(n-2)*(n-1)*(n-1)*k*l
   -4*(n-2)*(n-1)*(n-1)*(l-1)*(n-k) := by grind

theorem threshold_k2 (n l : Rat) :
  (n-2)*2*l-4*(l-1)*(n-2)= -2*(n-2)*(l-2) := by grind

theorem threshold_k3 (n l : Rat) :
  (n-2)*3*l-4*(l-1)*(n-3)=(4-l)*n+6*l-12 := by grind

theorem threshold_k4plus (n k l : Rat) (hk : 4 <= k)
    (hl : k <= l) (hn : l < n) :
    0 < (n-2)*k*l-4*(l-1)*(n-k) := by
  have h1 : 0 < n-2 := by grind
  have h2 : 0 <= k-4 := by grind
  have h3 : 0 <= l := by grind
  have h4 : 0 < k-2 := by grind
  have h5 : 0 < l-1 := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= n-2 by grind) h2) h3
  have hq := Rat.mul_pos h4 h5
  have he : (n-2)*k*l-4*(l-1)*(n-k) =
      (n-2)*(k-4)*l+4*(n-2)+4*(k-2)*(l-1) := by grind
  rw [he]
  grind

-- Fix s: unique minimizer in t, with t0^2=K/(A+K).
theorem fixed_t_identity (A K t t0 : Rat) (h0 : (A+K)*t0*t0=K) :
    (A+K)*t*t+K-2*(A+K)*t0*t=(A+K)*(t-t0)*(t-t0) := by grind

theorem fixed_t_strict (A K t t0 : Rat) (hA : 0 < A) (hK : 0 < K)
    (hne : t ≠ t0) (h0 : (A+K)*t0*t0=K) :
    0 < (A+K)*t*t+K-2*(A+K)*t0*t := by
  have he := fixed_t_identity A K t t0 h0
  have hs : 0 < (t-t0)*(t-t0) := by
    by_cases h : t0 < t
    · have hp : 0 < t-t0 := by grind
      exact Rat.mul_pos hp hp
    · have hp : 0 < t0-t := by grind
      have hs := Rat.mul_pos hp hp
      grind
  have hp := Rat.mul_pos (show 0 < A+K by grind) hs
  grind

theorem threshold_compare (L M C D K s : Rat)
    (hK : K*s=C*s+D*(1-s)*(1-s)) :
    L*L*(1-s)*(1-s)-4*(L+M)*K*s =
      (L*L-4*(L+M)*D)*(1-s)*(1-s)-4*(L+M)*C*s := by grind

-- Below-threshold value: A*(1-t)>(L+M)*s*(1+t).
theorem below_threshold (L M s t : Rat)
    (h : (L+M*s)*(1-t)>(L+M)*s*(1+t)) :
    2*(L+M*t) > (L*(1+t)+2*M*t)*(1+s) := by grind

-- At a stationary point C>0 supplies the first strict comparison.
-- The below-threshold inequality supplies the second. Together they
-- imply the denominator-cleared Hessian determinant is positive.
theorem hessian_positive (A b J s t : Rat)
    (hA : 0 < A) (hb : 0 < b) (hJ : 0 < J)
    (hs : 0 < s) (_hs1 : s < 1) (ht : 0 < t) (ht1 : t < 1)
    (hK : b*s*(1-s)*(1+t) < A*t*(1-t)*(1+s))
    (hG : J*(1+s) < 2*b) :
    J*J*(1+t)*s*(1-s*s) < 4*A*b*t*(1-t) := by
  have hspos : 0 < 1+s := by grind
  have hfirst := Rat.mul_lt_mul_of_pos_right hK hspos
  have h1 : b*(1+t)*s*(1-s*s) < A*t*(1-t)*(1+s)*(1+s) := by grind
  have hjp := Rat.mul_pos hJ hspos
  have hsq1 := Rat.mul_lt_mul_of_pos_right hG hjp
  have hsq2 := Rat.mul_lt_mul_of_pos_left hG (show 0 < 2*b by grind)
  have h2 : J*J*(1+s)*(1+s) < 4*b*b := by grind
  have hJ2 := Rat.mul_pos hJ hJ
  have h3 := Rat.mul_lt_mul_of_pos_left h1 hJ2
  have hAt := Rat.mul_pos (Rat.mul_pos hA ht) (show 0 < 1-t by grind)
  have h4 := Rat.mul_lt_mul_of_pos_left h2 hAt
  have h5 : b*(J*J*(1+t)*s*(1-s*s)) < b*(4*A*b*t*(1-t)) := by grind
  apply Classical.byContradiction
  intro hn
  have hge : 4*A*b*t*(1-t) <= J*J*(1+t)*s*(1-s*s) := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_left hge (show 0 <= b by grind)
  grind

-- Eliminate the positive radical t^2=Q/P from V*t+W*t^2=U.
theorem stationary_elimination (P Q U V W t : Rat)
    (h1 : t*t*P=Q) (h2 : V*t+W*t*t=U) :
    V*V*Q*P=(U*P-W*Q)*(U*P-W*Q) := by grind

-- The radical elimination has a removable s^2 factor; remaining degree six.
theorem sextic_factor (P Q U L M s A : Rat) (h : P-Q=s*A) :
    (2*U+L*s*s)*(2*U+L*s*s)*P*Q-
      (U*(P+Q)-M*s*s*Q)*(U*(P+Q)-M*s*s*Q) =
    s*s*(-U*U*A*A+4*U*L*P*Q+2*U*M*Q*(P+Q)
      +s*s*(L*L*P*Q-M*M*Q*Q)) := by grind

#print axioms mixed_objective
#print axioms threshold_factor
#print axioms threshold_k2
#print axioms threshold_k3
#print axioms threshold_k4plus
#print axioms fixed_t_identity
#print axioms fixed_t_strict
#print axioms threshold_compare
#print axioms below_threshold
#print axioms hessian_positive
#print axioms stationary_elimination
#print axioms sextic_factor
end SerreMixed7
