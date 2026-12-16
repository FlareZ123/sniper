import Std
open Lean.Grind

namespace BiroLog9
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false

-- J=2XR W'-(vR+XR')W; W=2X^uP-R.
-- U denotes X^u; dP and dR denote Euler derivatives XP', XR'.
theorem exact_quotient {K : Type} [CommRing K] (P R U dP dR u v : K) :
    2*R*(2*U*dP+2*u*U*P-dR)-(v*R+dR)*(2*U*P-R)
     = v*R^2-R*dR+2*U*((2*u-v)*R*P+2*R*dP-dR*P) := by grind

-- T low modulo X^u: the inverse relation RP=-1 differentiates to
-- R dP + P dR=0.  Cancelling the unit R gives the log derivative.
theorem log_gap {K : Type} [CommRing K] (P R Ri dP dR u v T : K)
    (hRP : R*P = -1) (hRi : R*Ri=1) (hD : R*dP+P*dR=0)
    (hT : T=(2*u-v)*R*P+2*R*dP-dR*P) :
    T=v-2*u+3*dR*Ri := by grind

theorem log_gap_cancel {K : Type} [CommRing K] (R Ri dR K0 : K)
    (hRi : R*Ri=1) (hlog : K0=dR*Ri) : dR=K0*R := by grind

-- Euler derivative of R² is 2R times the derivative of R.  These
-- identities also apply in the truncated quotient (X^m).
theorem square_log {K : Type} [CommRing K] (R dR K0 B dB : K)
    (hB : B=R^2) (hdB : dB=2*R*dR) (hdR : dR=K0*R) :
    dB=2*K0*B := by grind

-- If the low polynomial B has degree ell, the log-polynomial degree e,
-- and u-eps is larger than e+ell, a congruence becomes exact.
theorem gap_arithmetic (h e u r k m eps ell : Int)
    (hr : 2*r=e+u) (hk : k=2*r-h) (hm : m=u-eps)
    (hell : ell≤k) (he : 0<e) (hk0 : 0≤k)
    (heps : 0≤eps) (hlarge : h>2*e+eps) :
    k<m ∧ e+ell<m ∧ r<u := by omega

-- Characteristic-safe leading Euler coefficient.
theorem euler_coefficient {K : Type} [Field K] (p j : Nat)
    [IsCharP K p] (hj : 0<j) (hp : j<p) (a : K) (ha : a≠0) :
    (OfNat.ofNat (α := K) j)*a≠0 := by
  have hn : (OfNat.ofNat (α := K) j) ≠ 0 := by
    intro hz
    have H := (IsCharP.ofNat_eq_zero_iff_of_lt (α := K) p hp).mp hz
    omega
  grind

-- Exact degree bound for T follows from J=E+2X^uT and deg E<=2r.
theorem T_degree (u e r k q : Int) (hr : 2*r=e+u)
    (hk : k≤2*r) (ht : u+q≤2*r) : q≤e := by omega

-- Full-group characteristic exception: 9h=2t+1 and t even imply
-- h=2e+1, t=9e+4, e positive even.
theorem exceptional_arithmetic (h e t : Int)
    (he : 0<e) (ht : t=4*h+e) (hev : t%2=0)
    (hbad : 2*t<9*h) (hbound : 9*h≤2*t+1) :
    h=2*e+1 ∧ t=9*e+4 ∧ e%2=0 ∧ e≥2 := by omega

-- Uniform consequence for the degree ratio.  At the only possible
-- exception t>=22 and h/t=2/9+1/(9t), hence d>=17/22.
theorem exceptional_uniform (h e t : Int)
    (he : e≥2) (ht : t=9*e+4) (hh : h=2*e+1) :
    22*h≤5*t := by omega

-- If p=23 and p=41 are excluded (e=2,4), the remaining exceptional
-- orders have t>=58, so the uniform lower bound is 45/58.
theorem after_two_small (h e t : Int)
    (he : e≥6) (ht : t=9*e+4) (hh : h=2*e+1) :
    58*h≤13*t := by omega

-- The inverse also satisfies the opposite low logarithmic derivative.
theorem inverse_log {K : Type} [CommRing K] (P R Ri dP dR K0 : K)
    (hRi : R*Ri=1) (hD : R*dP+P*dR=0) (hdR : dR=K0*R) :
    dP+K0*P=0 := by grind

theorem additional_degree (h e u r a : Int)
    (hr : 2*r=e+u) (ha : a=h+r-u) (hR : u≤r+e) (hP : u≤a+e) :
    u≤3*e ∧ 3*u≤2*h+3*e := by omega

-- p=23,41,59 are exactly checked; p=77,95 are composite.  The next
-- possible e is 12, giving t>=112 and d>=87/112.
theorem after_three_small (h e t : Int)
    (he : e≥8) (hev : e%2=0) (h8 : e≠8) (h10 : e≠10)
    (ht : t=9*e+4) (hh : h=2*e+1) : 112*h≤25*t := by omega

-- A lexicographically minimal cyclic indicator can be enumerated by the
-- prefix recursion: at a prefix with period q, the next bit must be >=
-- its q-back bit.  Rotation by q proves this necessary condition.
theorem prefix_step (w : Nat → Nat) (n i q : Nat)
    (hin : i<n) (hq : 0<q ∧ q≤i)
    (hperiod : ∀ j, j+q<i → w (j+q)=w j)
    (hmin : ∀ s<n, ∀ j<n,
      (∀ k<j, w k=w ((k+s)%n)) → w j≤w ((j+s)%n)) :
    w (i-q)≤w i := by
  have H := hmin q (by omega) (i-q) (by omega)
    (fun k hk => by
      rw [Nat.mod_eq_of_lt (by omega)]
      exact (hperiod k (by omega)).symm)
  have he : i-q+q=i := by omega
  rwa [he,Nat.mod_eq_of_lt hin] at H

#print axioms inverse_log
#print axioms additional_degree
#print axioms after_three_small
#print axioms prefix_step
#print axioms exact_quotient
#print axioms log_gap
#print axioms log_gap_cancel
#print axioms square_log
#print axioms gap_arithmetic
#print axioms euler_coefficient
#print axioms T_degree
#print axioms exceptional_arithmetic
#print axioms exceptional_uniform
#print axioms after_two_small
end BiroLog9
