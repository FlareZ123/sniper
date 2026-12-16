import Lean
import Std

/- Arithmetic only; graph-theoretic proof is in the companion manuscript. -/
namespace InducedPareto43

/-- Numerator gap for the two-mark product, p,q>=1 except (1,1). -/
theorem pair_product (p q : Int) (hp : 1 <= p) (hq : 2 <= q) :
    (p*p+2*p+4)*(q*q+2*q+4) > 4*((p+q+1)*(p+q+1)+4) := by
  have h1 : 2 <= p*q := by
    have h : 0 <= (p-1)*q := Int.mul_nonneg (by omega) (by omega)
    grind
  have h2 : 4 <= p*q+2*p+2*q-4 := by omega
  have h3 : 0 <= (p*q-2)*(p*q+2*p+2*q-4-4) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Doubled A_j^2-A_(j-1)A_(j+1) identity, using 2A_j=j^2+j+2. -/
theorem logconcavity_gap (j : Int) (hj : 2 <= j) :
    (j*j+j+2)^2 - ((j-1)*j+2)*((j+1)*(j+2)+2) > 0 := by
  have h : 0 <= (j-2)*(j+3) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- For c>=2, the log-concavity comparison reduces to A_(d+2)/4<f(d). -/
theorem cut_product_base (d : Int) (hd : 2 <= d) :
    2*(d*d+2*d+4) > (d+2)*(d+3)+2 := by
  have h : 0 <= (d-2)*(d+1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Fourfold surplus for the local weighted block pair count. -/
theorem attachment_payment (p z : Int) (hp : 1 <= p) (hz : 1 <= z) :
    6*p*z+2*z*z >= 2*(p+1)*z+z*z+1 := by
  have h1 : 0 <= (p-1)*z := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= (z-1)*(z+1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Constant correction from changing a cut root into a noncut root. -/
theorem change_root (h a : Int) :
    (h-1)*h+h*(a+1)*(a+2) - (h*(h+1)+(h+1)*a*(a+1))
       = 2*h*a-a*(a+1) := by grind

/-- The arithmetic budget used in the difficult cut-root comparison.
    G2 and lam2 are doubled to avoid rational variables; e is pair surplus. -/
theorem long_bridge_budget (r a h e D G2 lam2 A : Int)
    (hr : 4 <= r) (ha : 3 <= a) (har : a+1 <= r)
    (he : 0 <= e) (hG : 1+e <= G2) (hl : 0 <= lam2)
    (hlG : lam2 <= 3*G2) (hE : lam2*e <= G2)
    (hh : h <= 4+e) (hD : 2*D <= (1+2*a)*G2)
    (hA : A = r*(r+1)/2+1) (hAP : 0 <= A) :
    2*(a-1)*D+2*h*a+lam2*h*A <= 21*A*G2 := by
  have hgn : 0 <= G2 := by omega
  have hha : 2*h <= 8*G2 := by omega
  have hd1 : 2*(a-1)*D <= (a-1)*(1+2*a)*G2 := by
    have := Int.mul_le_mul_of_nonneg_left hD (show 0 <= a-1 by omega)
    grind
  have hd2 : (a-1)*(1+2*a) <= 4*A := by
    have h1 : 0 <= (r-a)*(r+a) := Int.mul_nonneg (by omega) (by omega)
    have h2 : 2*(r*(r+1)/2) >= r*(r+1)-1 := by omega
    grind
  have hd3 := Int.mul_le_mul_of_nonneg_right hd2 hgn
  have hh1 : 2*h*a <= 8*G2*a := by
    have := Int.mul_le_mul_of_nonneg_right hha (show 0 <= a by omega)
    grind
  have ha1 : 8*a <= 4*A := by
    have h1 : 0 <= (r-3)*r := Int.mul_nonneg (by omega) (by omega)
    have h2 : 2*(r*(r+1)/2) >= r*(r+1)-1 := by omega
    grind
  have ha2 := Int.mul_le_mul_of_nonneg_right ha1 hgn
  have hL : lam2*h <= 13*G2 := by
    have := Int.mul_le_mul_of_nonneg_left hh hl
    grind
  have hL2 := Int.mul_le_mul_of_nonneg_right hL hAP
  grind

end InducedPareto43
#print axioms InducedPareto43.pair_product
#print axioms InducedPareto43.logconcavity_gap
#print axioms InducedPareto43.cut_product_base
#print axioms InducedPareto43.attachment_payment
#print axioms InducedPareto43.change_root
#print axioms InducedPareto43.long_bridge_budget
