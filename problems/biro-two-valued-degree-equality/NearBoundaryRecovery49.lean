import Std

namespace NearBoundaryRecovery49

-- All degree equalities use doubled integer degrees to avoid rounding issues.
theorem residual_zero_6_implies_zero_5_degree
    (e w k eps qa qr n E : Int)
    (he : e > 11*w+14) (hw : 0 <= w)
    (hk : k >= e-2*w) (heps : eps <= 1)
    (hqa : 2*qa = 4*e+w-3*k)
    (hqr : 2*qr = 2*e+w-k)
    (hn : n = E) (hE : E <= w+eps) :
    n+qa < e-w := by omega

theorem residual_zero_5_implies_zero_6_degree
    (e w k eps qa qr n E : Int)
    (he : e > 11*w+14) (hw : 0 <= w)
    (hk : k >= e-2*w) (heps : eps <= 1)
    (hqa : 2*qa = 4*e+w-3*k)
    (hqr : 2*qr = 2*e+w-k)
    (hn : n = E) (hE : E <= w+eps) :
    n+qr < e-w := by omega

theorem tightened_lower (e w k qr dw : Int)
    (hqr : 2*qr = 2*e+w-k)
    (hdw : 2*dw = 5*k-4*e+w)
    (hres : qr+dw >= e-w) : k >= e-w := by omega

theorem common_power_precision
    (e w k qa qr a j h eps : Int)
    (he : e > 11*w+14) (hw : 0 <= w)
    (hlo : k >= e-2*w) (hhi : 2*k <= 2*e+w)
    (hqa : 2*qa = 4*e+w-3*k)
    (hqr : 2*qr = 2*e+w-k)
    (ha : a-e = qr-w) (hh : h=2*e-w)
    (hj : 0 <= j) (hj6 : 6*j <= qr) (heps : eps <= 1) :
    4*j < e ∧ 3*j+a-e < h-e ∧ a-e > eps := by omega

theorem recovery_precision
    (e w k qa qr d D5 D6 a h : Int)
    (he : e > 11*w+14) (hw : 0 <= w)
    (hlo : k >= e-w) (hhi : 2*k <= 2*e+w)
    (hqa : 2*qa = 4*e+w-3*k)
    (hqr : 2*qr = 2*e+w-k)
    (hD5 : D5=k-e+2*w) (hD6 : D6=2*(k-e+w))
    (hd : 0 <= d) (hd5 : d <= D5) (hd6 : d <= D6)
    (ha : 2*a=4*e-w-k) (hh : h=2*e-w) :
    0 <= qa ∧ 0 <= qr ∧ qa+d < e-w ∧ qr+d < e-w ∧
      qa < e ∧ qr < e ∧ 0 < a ∧ a < h := by omega

theorem parameter_count
    (e w k eps D5 D6 DZ exponent : Int)
    (hw : 0 <= w) (hlo : k >= e-w) (hhi : 2*k <= 2*e+w)
    (heps : 0 <= eps ∧ eps <= 1)
    (hD5 : D5=k-e+2*w) (hD6 : D6=2*(k-e+w))
    (hDZ : DZ=2*e+w-2*k)
    (hexp : exponent=D5+D6+w+DZ+2*eps+5) :
    0 <= D5 ∧ 0 <= D6 ∧ 0 <= DZ ∧ DZ <= 3*w ∧
      exponent=k-e+6*w+2*eps+5 ∧ 2*exponent <= 13*w+14 := by omega

-- The coefficient of X^(n+d) in the variation of
-- A*S^5*(delta S+h*S)-B*S^4*(delta S+h*S) is affine in n.
theorem affine_multiplier (a b h n : Int) :
    a*(n+6*h)-b*(n+5*h)=(a-b)*n+h*(6*a-5*b) := by grind

theorem equal_lead_multiplier (a h n : Int) :
    a*(n+6*h)-a*(n+5*h)=a*h := by grind

end NearBoundaryRecovery49

#print axioms NearBoundaryRecovery49.residual_zero_6_implies_zero_5_degree
#print axioms NearBoundaryRecovery49.residual_zero_5_implies_zero_6_degree
#print axioms NearBoundaryRecovery49.tightened_lower
#print axioms NearBoundaryRecovery49.common_power_precision
#print axioms NearBoundaryRecovery49.recovery_precision
#print axioms NearBoundaryRecovery49.parameter_count
#print axioms NearBoundaryRecovery49.affine_multiplier
#print axioms NearBoundaryRecovery49.equal_lead_multiplier
