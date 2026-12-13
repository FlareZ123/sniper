import Std

namespace RoldanBridgeDensity26

def F (z w : Int) : Int := w*(2*z-w)
def G (z w : Int) : Int := w*(2*z+w)

-- Larger axial thickness on the opposite side cannot have bounded defect.
theorem cap_step (n z w : Int) (h : n <= z-w) :
    2*n-1 <= F z (w+1)-F z w := by
  have he : F z (w+1)-F z w = 2*(z-w)-1 := by
    simp [F]; grind
  omega

-- A smaller opposite thickness implies the thick branch.
theorem thick_gate (z w D : Int) (h : F z w-G z (w-1) <= D) :
    2*z-(D+1) <= 2*w*(w-1) := by
  have he : F z w-G z (w-1) = 2*z-2*w*w+2*w-1 := by
    simp [F,G]; grind
  have hf : 2*w*(w-1) = 2*w*w-2*w := by grind
  omega

-- Thin branch implies a linear total-population lower bound.
theorem thin_gate (n z w D r : Int)
    (hn : 0 <= n) (hw : 0 <= w) (hr : 0 <= r)
    (hz : z <= 2*n) (ht : 2*w <= D+1)
    (hmean : 6*n*n <= r*(F z w+D)) :
    6*n*n <= r*(2*n*(D+1)+D) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hz (by omega : 0 <= 2*w)
  have h2 := Int.mul_le_mul_of_nonneg_left ht (by omega : 0 <= 2*n)
  have h3 : 0 <= w*w := Int.mul_nonneg hw hw
  have h4 : F z w = 2*w*z-w*w := by simp [F]; grind
  have h5 : 2*w*(2*n) = 2*n*(2*w) := by grind
  have h6 : F z w+D <= 2*n*(D+1)+D := by omega
  exact Int.le_trans hmean (Int.mul_le_mul_of_nonneg_left h6 hr)

-- The exact cap-band area lower bound used in the thick branch.
theorem thick_area (n z w : Int) (hw : 0 <= w)
    (hz : n <= z) (hc : w <= z-n) :
    2*n*w <= F z w := by
  have h : 2*n <= 2*z-w := by omega
  have h' := Int.mul_le_mul_of_nonneg_left h hw
  have he : w*(2*n) = 2*n*w := by grind
  simpa [F, he] using h'

-- The two approximate means eliminate the parent area exactly.
theorem eliminate_parent (r m p z K : Int) :
    6*(z*z-p*p-m*K)-(r*K-6*p*p) = 6*z*z-(r+6*m)*K := by
  grind

-- Exact near-square identity, with q=k-3 and integer j.
theorem near_square (z k w : Int) :
    (6*z-k*w)*(6*z-k*w)-k*(k-6)*w*w = 6*(6*z*z-k*F z w) := by
  simp [F]; grind

theorem positive_root_identity (z k w : Int) :
    (6*z-k*w)*(2*z-w) = 6*z*(z-w)+(6*z*z-k*F z w) := by
  simp [F]; grind

theorem small_residual (z k w : Int) :
    let q := k-3
    let j := (2*k-3)*w-6*z
    9*w*w-2*q*w*j+j*j = 6*(6*z*z-k*F z w) := by
  simp [F]; grind

theorem bounded_residual (w q j : Int) :
    w*(9*w-2*q*j)+j*j = 9*w*w-2*q*w*j+j*j := by grind

-- j is positive whenever both its rationalizing numerator and denominator
-- are positive. We use a product identity and no division in this gate.
theorem rationalize_j (z k w : Int) :
    ((2*k-3)*w-6*z)*((k-3)*w+(6*z-k*w)) =
    9*w*w-6*(6*z*z-k*F z w) := by
  simp [F]; grind

-- Exact recovery of K after the candidate triple (w,j,b) fixes q.
theorem area_recovery (z q w j : Int) (hj : j = (2*q+3)*w-6*z) :
    3*F z w = w*(2*q*w-j) := by
  simp [F]; rw [hj]; grind

-- Cofactor of the last column of the four-point determinant.
theorem vandermonde3 (a b c : Int) :
    b*c*c-a*c*c-c*b*b+a*b*b+a*a*c-a*a*b =
    (b-a)*(c-a)*(c-b) := by grind

-- Integer determinant rigidity once its error is below one.
theorem integer_gate (d : Int) (lo : -1 < d) (hi : d < 1) : d = 0 := by omega

-- Nonzero denominator in width ratio comparison for distinct prime sides.
theorem ratio_determinant (p0 p w0 w : Int) :
    (w*p0-w0*p)*p0 = w*(p0*p0)-w0*(p*p0) := by grind

#print axioms cap_step
#print axioms thick_gate
#print axioms thin_gate
#print axioms thick_area
#print axioms eliminate_parent
#print axioms near_square
#print axioms positive_root_identity
#print axioms small_residual
#print axioms bounded_residual
#print axioms rationalize_j
#print axioms area_recovery
#print axioms vandermonde3
#print axioms integer_gate
#print axioms ratio_determinant
end RoldanBridgeDensity26
