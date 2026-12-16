import Std

namespace TraceSlack9

-- Exact scalar clearing of the repair-mixture denominator. Here alpha=a/b,
-- k is the repairing measure's log-capacity, g is the residual deficit.
-- j,jEta,jSigma have a common cost scale; gain is denominator-scaled.
theorem repair_gain_identity (a b k g j jEta jSigma : Int) :
    (b*k+a*g)*j - ((b-a)*k*j+a*k*jEta+a*g*jSigma)
      = a*(k*(j-jEta)-g*(jSigma-j)) := by
  grind

-- With a positive coefficient and positive base gap, repair preserves a
-- uniform positive part of the uncorrected cost improvement.
theorem repair_gap (k g j jEta jSigma delta : Int)
    (hk : 0 < k) (_hg : 0 <= g) (_hd : 0 <= delta)
    (hbase : delta <= j-jEta)
    (hrepair : 2*g*(jSigma-j) <= k*delta) :
    k*delta <= 2*(k*(j-jEta)-g*(jSigma-j)) := by
  have h := Int.mul_nonneg (show 0 <= k by omega) (show 0 <= j-jEta-delta by omega)
  grind

-- For the explicit norm penalty, use cost scale 4 and log scale 16:
-- j >= 4, jEta <= 1, jSigma=16, k >= 8g >= 0.
theorem explicit_norm_gain (a b k g j jEta : Int)
    (ha : 0 <= a) (hab : a <= b) (hb : 0 < b)
    (hg : 0 <= g) (hk : 8*g <= k) (hk' : 0 < k)
    (hj : 4 <= j) (hEta : jEta <= 1) :
    4*a*(b*k+a*g) <= 3*b*(a*(k*(j-jEta)-g*(16-j))) := by
  have h1 := Int.mul_nonneg (show 0 <= k by omega) (show 0 <= j-jEta-3 by omega)
  have h2 := Int.mul_nonneg hg (show 0 <= j-4 by omega)
  have h3 : 3*k <= 2*(k*(j-jEta)-g*(16-j)) := by grind
  have h4 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= 2*(k*(j-jEta)-g*(16-j))-3*k by omega)
  have h5 := Int.mul_nonneg hg (show 0 <= b-a by omega)
  have h6 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= k-8*g by omega)
  have h7 : 0 <= 3*b*(k*(j-jEta)-g*(16-j))-4*(b*k+a*g) := by grind
  have h8 := Int.mul_nonneg ha h7
  grind

-- The quadratic reciprocal pushforward identity after clearing denominators.
theorem reciprocal_cost_product (a b p q : Int) :
    (q*b+p*a)*(q*a+p*b) = (q+p)^2*a*b + p*q*(a-b)^2 := by
  grind

-- The symmetric Laurent recurrence after clearing powers of ab. Its
-- recurrence becomes the ordinary integer polynomial in x+1/x.
theorem reciprocal_power_recurrence (a b u v : Int) :
    (a*a+b*b)*(a*u+b*v) - a*b*(b*u+a*v) = a*a*a*u+b*b*b*v := by
  grind

#print axioms repair_gain_identity
#print axioms repair_gap
#print axioms explicit_norm_gain
#print axioms reciprocal_cost_product
#print axioms reciprocal_power_recurrence
end TraceSlack9
