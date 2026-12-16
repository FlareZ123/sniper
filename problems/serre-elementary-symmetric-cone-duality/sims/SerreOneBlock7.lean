import Std

namespace SerreOneBlock7

-- All identities are denominator-cleared. k is degree, r=n-k.
def un (k r t : Rat) : Rat :=
  (k-1)*(k+r-1)+(2*(k+r-1)-k*r)*t-(r-1)*t*t

def sn (k r t : Rat) : Rat :=
  k*(k+r)*(k-1)*t+(k-1)*(k+r-1)*(t-1)*(t-1)

theorem boundary (k r t : Rat) :
    (r-1)*(k-1+t)*(k-1+t)+un k r t-k*r*(k-1+t)=0 := by
  unfold un
  grind

theorem sum_identity (k r t : Rat) :
    un k r t-k*r*t+k*(k+r-2)*t*(k-1+t)=sn k r t := by
  unfold un sn
  grind

theorem opposite_extrema (k r t : Rat) :
    un k r t-k*t*(k-1+t)=(1-t)*(k+r-1)*(k+t-1) := by
  unfold un
  grind

-- Objective, multiplied by n*(k-1)*k^2*r^2*t*s.
theorem objective_identity (k r t s : Rat) :
    -(k+r)*(k-1)*k*r*(un k r t*s+un k r s*t)
      +(k+r)*(k-1)*k*k*(k+r-2)*(k-1+t)*(k-1+s)*t*s
      +r*sn k r t*sn k r s =
    (k+r)*(k-1)*k*k*t*s*
      ((k+r)*(k+r-1)*(k-2)-(k+r-2)*(k+r-1)
        +(k+r-2)*(k+r-1)*(t+s)+(k+r-2)*t*s)
      +(k-1)*(k-1)*r*(k+r-1)*(k+r-1)*(t-1)*(t-1)*(s-1)*(s-1) := by
  unfold un sn
  grind

theorem product_sum (t s : Rat) :
    (t-1)*(t-1)*(s-1)*(s-1)=(t*s-t-s+1)*(t*s-t-s+1) := by grind

theorem gap_factor (k r : Rat) :
    k*k*(k+r-2)-4*(k-1)*r=(k-2)*k*k+r*(k-2)*(k-2) := by grind

theorem strict_gap (k r : Rat) (hk : 3 <= k) (hr : 0 < r) :
    0 < k*k*(k+r-2)-4*(k-1)*r := by
  have h2 : 0 < k-2 := by grind
  have h0 : 0 < k := by grind
  have h3 := Rat.mul_pos (Rat.mul_pos h2 h0) h0
  have h4 := Rat.mul_pos (Rat.mul_pos hr h2) h2
  rw [gap_factor]
  grind

-- Fixed product: unconstrained square completion in A=t+s.
theorem square_completion (L M D P A : Rat) :
    4*D*(P*(L*A+M*P)+D*(P+1-A)*(P+1-A)) =
    (2*D*(A-P-1)+L*P)*(2*D*(A-P-1)+L*P)+4*D*L*P+
      (4*D*(L+M)-L*L)*P*P := by grind

-- Derivative numerator of the symmetric branch.
def quartic (L M D t : Rat) : Rat :=
  (M+D)*t^4+(L-2*D)*t^3+2*D*t-D

theorem switch_identity (L M D t : Rat) :
    4*D*quartic L M D t-(4*D*(L+M)-L*L)*t^4 =
      (2*D*t*t-2*D-L*t*t)*(2*D*(1-t)*(1-t)-L*t*t) := by
  unfold quartic
  grind

theorem switch_negative (L M D t : Rat) (hD : 0 < D) (ht : 0 < t)
    (hg : 4*D*(L+M) < L*L) (hs : 2*D*(1-t)*(1-t)=L*t*t) :
    quartic L M D t < 0 := by
  have hh := switch_identity L M D t
  have ht2 := Rat.mul_pos ht ht
  have ht4 := Rat.mul_pos ht2 ht2
  have hneg : 0 < L*L-4*D*(L+M) := by grind
  have ht4' : 0 < t^4 := by
    have he : t^4 = t*t*(t*t) := by grind
    rw [he]
    exact ht4
  have hprod := Rat.mul_pos hneg ht4'
  have hz : 2*D*(1-t)*(1-t)-L*t*t=0 := by grind
  rw [hz] at hh
  have hEq : 4*D*quartic L M D t = -( (L*L-4*D*(L+M))*t^4) := by grind
  apply Classical.byContradiction
  intro hn
  have hq : 0 <= quartic L M D t := by grind
  have hD4 : 0 <= 4*D := by grind
  have hp := Rat.mul_nonneg hD4 hq
  rw [hEq] at hp
  grind

theorem quartic_difference (L M D t s : Rat) :
    quartic L M D s-quartic L M D t =
      (s-t)*((M+D)*(s^3+s*s*t+s*t*t+t^3)
        +(L-2*D)*(s*s+s*t+t*t)+2*D) := by
  unfold quartic
  grind

theorem half_positive (L M D : Rat) (hD : 0 < D) (hM : 0 <= M)
    (hL : 2*D < L) : 0 < quartic L M D (1/2) := by
  unfold quartic
  grind

-- For k=3, three distinct common deficit pairs have only the middle
-- pair eligible for repetition. This is the derivative factorization.
theorem middle_factor (a b c t : Rat)
    (h : (a+b)*(a+c)*(b+c)=1)
    (ht : 2*t=(a+c)*(b+c)+(a+b)*(b+c)-(a+b)*(a+c)) :
    1-4*a*t=(a-b)*(a-c)*(2*a+b+c) := by grind

#print axioms boundary
#print axioms sum_identity
#print axioms opposite_extrema
#print axioms objective_identity
#print axioms product_sum
#print axioms gap_factor
#print axioms strict_gap
#print axioms square_completion
#print axioms switch_identity
#print axioms switch_negative
#print axioms quartic_difference
#print axioms half_positive
#print axioms middle_factor
end SerreOneBlock7
