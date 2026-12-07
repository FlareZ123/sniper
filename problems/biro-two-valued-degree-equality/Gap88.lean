import Std
open Lean.Grind

namespace Gap88

-- The two factor identities AB = X^t-1 and R = Q+X^u P yield a
-- square with a low-degree part and a high-degree separated term.
theorem square_completion {K : Type} [Field K] (P Q R xu xb xv : K)
    (hr : R=Q+xu*P) (hab : xb*R+P*Q = -1) (hx : xv=xb*xu) :
    (2*xu*P-R)^2=R^2+4*xu+4*xv*R := by
  grind

-- Exact differential eliminant, where D is a polynomial derivation,
-- x*D(X^v)=v*X^v, and the remaining inputs are values of polynomials
-- and their derivatives. This is the identity W | D in the manuscript.
theorem derivative_elimination {K : Type} [Field K]
    (x W Wd S Sd T Td xv xvd v : K)
    (h : W^2=S+xv*T)
    (hd : 2*W*Wd=Sd+xvd*T+xv*Td)
    (hx : x*xvd=v*xv) :
    W*(2*x*T*Wd-(v*T+x*Td)*W)=x*T*Sd-(v*T+x*Td)*S := by
  grind

-- The highest coefficient of the differential eliminant cannot vanish
-- when 0 < v+r-s < p and the input leading coefficients are nonzero.
theorem nonzero_leading {K : Type} [Field K] (p : Nat) [IsCharP K p]
    (k : Nat) (hk : 0<k) (hp : k<p) (a b : K) (ha : a≠0) (hb : b≠0) :
    -(OfNat.ofNat (α := K) k)*a*b≠0 := by
  have hc : OfNat.ofNat (α := K) k≠0 := by
    intro hzero
    have he := (IsCharP.ofNat_eq_zero_iff_of_lt (α := K) p hp).mp hzero
    omega
  grind

-- All final degree and fiber arithmetic, quantified over integers.
-- The polynomial part supplies r=deg R, s=deg S,
-- v+r=2 deg W and deg W≤r+s, hence the last inequality.
theorem uniform_gap_arithmetic (t h b v u r s : Int)
    (ht : 0<t) (hh : 0<h) (hnear : 6*t≤25*h)
    (htbv : t=b+v) (hu : u=v-b) (_hu0 : 0≤u)
    (hfiber : h*t<b*v) (hr : r≤v-2*h)
    (hs : s≤2*r ∨ s≤u) (hdegree : v+r≤2*(r+s)) : False := by
  have huEq : u*u=t*t-4*(b*v) := by grind
  have huBound : u*u<t*t-4*(h*t) := by omega
  have htpos : 0≤t := by omega
  have hprod := Int.mul_nonneg (show 0≤25*h-6*t by omega) htpos
  have hprodEq : (25*h-6*t)*t=25*(h*t)-6*(t*t) := by grind
  have hht : 6*(t*t)≤25*(h*t) := by omega
  have hsmall : 5*u<t := by
    by_cases H : 5*u<t
    · exact H
    · have H1 := Int.mul_nonneg (show 0≤5*u-t by omega) (show 0≤5*u+t by omega)
      have H2 : (5*u-t)*(5*u+t)=25*(u*u)-t*t := by grind
      omega
  have hult : u<h := by omega
  have hlow : 5*h-t≤u := by
    rcases hs with H | H
    · omega
    · omega
  have hlow0 : 0≤5*h-t := by omega
  have hprod2 := Int.mul_nonneg (show 0≤u-(5*h-t) by omega) (show 0≤u+(5*h-t) by omega)
  have hprodEq2 : (u-(5*h-t))*(u+(5*h-t))=u*u-(25*(h*h)-10*(h*t)+t*t) := by grind
  have hprod3 := Int.mul_nonneg (show 0≤h by omega) (show 0≤25*h-6*t by omega)
  have hprodEq3 : h*(25*h-6*t)=25*(h*h)-6*(h*t) := by grind
  omega

-- Degree control in the near-threshold regime, before using derivatives.
theorem near_degree_control (t h b v u r : Int)
    (ht : 0<t) (hh : 0<h) (hnear : 6*t≤25*h)
    (htbv : t=b+v) (hu : u=v-b) (_hu0 : 0≤u)
    (hfiber : h*t<b*v) (hr : r≤v-2*h) : u<h ∧ v+r<t := by
  have huEq : u*u=t*t-4*(b*v) := by grind
  have huBound : u*u<t*t-4*(h*t) := by omega
  have hprod := Int.mul_nonneg (show 0≤25*h-6*t by omega) (show 0≤t by omega)
  have hprodEq : (25*h-6*t)*t=25*(h*t)-6*(t*t) := by grind
  have hht : 6*(t*t)≤25*(h*t) := by omega
  have hsmall : 5*u<t := by
    by_cases H : 5*u<t
    · exact H
    · have H1 := Int.mul_nonneg (show 0≤5*u-t by omega) (show 0≤5*u+t by omega)
      have H2 : (5*u-t)*(5*u+t)=25*(u*u)-t*t := by grind
      omega
  omega

#print axioms square_completion
#print axioms derivative_elimination
#print axioms nonzero_leading
#print axioms uniform_gap_arithmetic
#print axioms near_degree_control
end Gap88
