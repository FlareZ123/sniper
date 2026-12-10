import Std
namespace MultiHubLowerEndpoint64

-- Largest-coordinate comparison in the continuous minimax objective.
theorem dominance (x y : Int) :
    x*(1+y*y)-y*(1+x*x)=(x-y)*(1-x*y) := by grind

theorem dominance_hom (x y s : Int) :
    x*(s*s+y*y)-y*(s*s+x*x)=(x-y)*(s*s-x*y) := by grind

theorem strict_dominance (x y s : Int) (hxy : y<x) (h : x*y<s*s) :
    y*(s*s+x*x)<x*(s*s+y*y) := by
  have h1 : 0<(x-y)*(s*s-x*y) := Int.mul_pos (by omega) (by omega)
  have h2 := dominance_hom x y s
  omega

-- Stationarity for x=lambda-(q-1)y, homogeneous in the unit scale s.
theorem stationary (q lam x y s : Int) (hx : x=lam-(q-1)*y) :
    2*x*y-s*s-y*y = -s*s+2*lam*y-(2*q-1)*y*y := by grind

theorem stationary_product (x y s : Int) (hy : 0<y) (hys : y<s)
    (hs : 2*x*y=s*s+y*y) : x*y<s*s := by
  have h : 0<(s-y)*(s+y) := Int.mul_pos (by omega) (by omega)
  grind

-- Cleared-denominator sign of the log-ratio derivative B/A.
theorem ratio_sign (q lam x y s : Int) (hy : 0<y)
    (hxy : y<x) (hq : 0<q) (hl : lam=x+(q-1)*y)
    (hs : 2*x*y=s*s+y*y) (hscale : 0<s) :
    y*(2*lam*lam*x-y*(q*q*s*s+lam*lam)) =
      s*s*(lam-q*y)*(lam+q*y) ∧
    0<s*s*(lam-q*y)*(lam+q*y) := by
  have hqY : 0<q*y := Int.mul_pos hq hy
  have h1 : lam-q*y=x-y := by grind
  have h2 : 0<lam-q*y := by omega
  have h3 : 0<lam+q*y := by omega
  have h4 : 0<s*s := Int.mul_pos hscale hscale
  have h5 : 0<s*s*(lam-q*y) := Int.mul_pos h4 h2
  have h6 : 0<s*s*(lam-q*y)*(lam+q*y) := Int.mul_pos h5 h3
  constructor
  · have H : y*(2*x-y)=s*s := by grind
    calc
      y*(2*lam*lam*x-y*(q*q*s*s+lam*lam)) =
          lam*lam*(y*(2*x-y))-q*q*s*s*y*y := by grind
      _ = lam*lam*s*s-q*q*s*s*y*y  := by rw [H]; grind
      _ = s*s*(lam-q*y)*(lam+q*y) := by grind
  · exact h6

-- Single-other-hub Q2 coefficient and its overlap/membership decomposition.
def coeff (d s c e : Int) : Int := (s-1)*(s*(d-1)-c-(d-2)*e)

theorem coeff_count (d s c e : Int) :
    (d-1)*s*(s-1)-(s-1)*((d-1)*e+c-e)=coeff d s c e := by
  unfold coeff
  grind

theorem coeff_decompose (d s c e : Int) :
    coeff d s c e=(d-2)*(s-1)*(s-1)+(s-1)*(s-c)+(d-2)*(s-1)*(1-e) := by
  unfold coeff
  grind

theorem deficit_square (d a : Int) :
    (d-a-1)*(d-a-1)=(d-1)*(d-1)-2*(d-1)*a+a*a := by grind

-- A positive deficit t>=2 strictly loses to splitting it into ones, even
-- after accounting for the minimum positive deficit in the max-anchor cost.
theorem split_deficit_gap (t amin : Int) (ht : 2<=t)
    (ha : amin<=t) : 1<=t*(t-1)-(amin-1) := by
  have h1 : 1<=(t-1)*(t-1) := by
    have h2 : 0<=(t-2)*t := Int.mul_nonneg (by omega) (by omega)
    grind
  grind

theorem overlap_gap (d q a1 a2 amin : Int) (_hq : 2<=q)
    (hd : 2*q+1<=d) (h1 : a1<=q-1) (h2 : a2<=q-1)
    (ha : 1<=amin) : d-1-amin < (d-a1-1)+(d-a2-1) := by omega

-- Basic positive transfer margin (the analytic estimate supplies the scale).
theorem transfer_margin (J b c C : Int) (hJ : 0<J) (hb : 0<b)
    (_hc : 0<c) (h : C<c*J) : C*b*J<c*b*J*J := by
  have h1 : 0<b*J := Int.mul_pos hb hJ
  have h2 : 0<(c*J-C)*(b*J) := Int.mul_pos (by omega) h1
  grind

#print axioms dominance
#print axioms dominance_hom
#print axioms strict_dominance
#print axioms stationary
#print axioms stationary_product
#print axioms ratio_sign
#print axioms coeff_count
#print axioms coeff_decompose
#print axioms deficit_square
#print axioms split_deficit_gap
#print axioms overlap_gap
#print axioms transfer_margin
end MultiHubLowerEndpoint64
