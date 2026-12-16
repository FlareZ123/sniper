import Std
namespace MixedScaleRare61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The two sign branches cancel the mixed odd/even Taylor term.
theorem sign_average (a b c d h11 h12 h22 : Rat) :
  ((h11*(a+c)^2+2*h12*(a+c)*(b+d)+h22*(b+d)^2)+
   (h11*(a-c)^2+2*h12*(a-c)*(b-d)+h22*(b-d)^2))/2 =
   h11*a*a+2*h12*a*b+h22*b*b+h11*c*c+2*h12*c*d+h22*d*d := by grind

-- Cross correction to the completion value, for any symmetric inverse Hessian.
theorem mixed_completion (a b c d j h11 h12 h22 : Rat) :
  (h11*(a+j*c)^2+2*h12*(a+j*c)*(b+j*d)+h22*(b+j*d)^2)/4 =
  (h11*a*a+2*h12*a*b+h22*b*b)/4+
  j*j*(h11*c*c+2*h12*c*d+h22*d*d)/4+
  j*(h11*a*c+h12*(a*d+b*c)+h22*b*d)/2 := by grind

-- The leading residual rare moment determinant is additive in the two modes.
theorem additive_schur (C M s o ds dl sig k2 qS qO d r2 : Rat)
    (hC : C*d=ds+dl+qS*sig+C*o*k2)
    (ho : qO=C*(o-s/M)) (hr : r2=s*k2) (_hm : M != 0) :
    C*(d-r2/M)=ds+dl+qS*sig+qO*k2 := by grind

-- A positive margin implies enough central reserve for the odd spectral cost.
theorem reserve_margin (d r M : Rat) (hm : 0 < M) (hr : 0 <= r)
    (h : r < M*d) : 0 < d := by
  by_cases hh : 0 < d
  · exact hh
  · have hd : d <= 0 := by grind
    have hz : 0 <= -d := by grind
    have hp := Rat.mul_nonneg (Rat.le_of_lt hm) hz
    grind

-- Translate the isolated-axis variance coefficient to the original kappa.
theorem kappa_shift : -(31184/705 : Rat)/(4*30) = -3898/10575 := by grind

#print axioms sign_average
#print axioms mixed_completion
#print axioms additive_schur
#print axioms reserve_margin
#print axioms kappa_shift
end MixedScaleRare61
