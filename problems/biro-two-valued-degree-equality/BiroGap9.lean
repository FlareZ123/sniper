import Std
open Lean.Grind

namespace BiroGap9
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false

-- An independent form of the differential quotient numerator.
theorem quotient_identity {K : Type} [CommRing K] (x R Rd b v U : K) :
    R*(2*x*R*Rd+4*b*U) - (v*R+x*Rd)*(R^2+4*U)
      = R^2*(x*Rd-v*R)+4*U*((b-v)*R-x*Rd) := by
  grind

-- The exact derivative congruence modulo X^u; this identity is formulated
-- in a general commutative ring, so it remains valid in a quotient ring.
theorem low_quotient {K : Type} [CommRing K] (R Ri H W x Rd v : K)
    (hr : R*Ri=1) (hw : W = -R)
    (hD : W*H = R^2*(x*Rd-v*R)) :
    H = v*R^2-x*R*Rd := by
  grind

theorem inverse_square {K : Type} [CommRing K] (P R L : K)
    (hPR : P*R = -1) (hL : R^2=L) : P^2*L=1 := by
  grind

-- Euler differentiation preserves the ideal (X^m).  In that quotient,
-- the two low-degree congruences imply vanishing differential expressions.
theorem root_gap_euler {K : Type} [CommRing K] (R Rd L Ld x : K)
    (hL : L=R^2) (hLd : Ld=2*x*R*Rd) :
    2*L*x*Rd-Ld*R=0 := by
  grind

theorem inverse_gap_euler {K : Type} [CommRing K] (P Pi Pd L Ld x : K)
    (hPi : P*Pi=1) (hD : 2*P*x*Pd*L+P^2*Ld=0) :
    2*x*Pd*L+P*Ld=0 := by
  grind

-- Exact residual degree form: e=t-4h, r=(e+u)/2, k=2r-h.
-- The two Euler expressions have degree r+ell and a+ell, respectively.
theorem exact_two_gap_bound (h e u r a k eps : Int)
    (hr : 2*r=e+u) (ha : a=h+r-u) (hk : k=2*r-h)
    (hR : u-eps≤r+k) (hP : u-eps≤a+k) :
    h≤3*e+2*eps := by omega

theorem leading_scalar_bounds (t h b v r a k ell : Int)
    (ht : 0<t) (hnear : 2*t≤9*h) (htbv : t=b+v)
    (hr : r=v-2*h) (ha : a=b-h) (hapos : 0<a)
    (hk : k=2*r-h) (hell : 0≤ell ∧ ell≤k)
    (hdeg : v+r<t) :
    0<2*r-ell ∧ 2*r-ell<t ∧ 0<2*a+ell ∧ 2*a+ell<t := by omega

-- One exceptional low coefficient is possible only when the primitive
-- quotient order t is p-1.  In that case it is precisely j=u-1.
theorem coefficient_nonzero {K : Type} [Field K] (p t u v j g : Nat)
    [IsCharP K p] (hp : p = g*t+1) (hg : 0<g) (ht : 0<t)
    (hu : u<t) (hv : 2*v=t+u) (hj : j<u)
    (he : g>1 ∨ j+1<u) :
    (OfNat.ofNat (α := K) (2*v-j)) ≠ 0 := by
  have hpos : 0<2*v-j := by omega
  by_cases hg1 : g=1
  · have hJ : j+1<u := by omega
    have hp' : p=t+1 := by rw [hg1, Nat.one_mul] at hp; exact hp
    have hlt2 : 2*v-j<2*p := by omega
    have hpgt : p<2*v-j := by omega
    have hrem : (2*v-j)%p = 2*v-j-p := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    intro hz
    have hzero := (IsCharP.ofNat_eq_zero_iff (α := K) p (2*v-j)).mp hz
    rw [hrem] at hzero
    omega
  · have hprod := Nat.mul_le_mul_right t (show 2≤g by omega)
    have hlt : 2*v-j<p := by omega
    intro hz
    have hzero := (IsCharP.ofNat_eq_zero_iff_of_lt (α := K) p hlt).mp hz
    omega

-- Complete arithmetic from the two independent low-degree constraints.
-- The analytic polynomial steps supply the exact degree data and the two
-- inequalities m <= r+k and m <= a+k for m=u-e.
theorem two_gap_bound (t h b v u r s w a k e : Int)
    (ht : 8<t) (hh : 0<h) (hnear : 2*t≤9*h)
    (htbv : t=b+v) (hu : u=v-b) (he : 0≤e ∧ e≤1)
    (hr : r≤v-2*h) (hs : s≤2*r ∨ s≤u)
    (hw : 2*w=v+r) (ha : a=w-u) (hk : k≤r+s-w)
    (hk0 : 0≤k) (hR : u-e≤r+k) (hP : u-e≤a+k) :
    13*h≤3*t+2*e := by
  rcases hs with hs | hs
  · omega
  · omega

-- A proper quotient has e=0 and thus gives the clean bound.
theorem proper_quotient (t h b v u r s w a k : Int)
    (ht : 8<t) (hh : 0<h) (hnear : 2*t≤9*h)
    (htbv : t=b+v) (hu : u=v-b)
    (hr : r≤v-2*h) (hs : s≤2*r ∨ s≤u)
    (hw : 2*w=v+r) (ha : a=w-u) (hk : k≤r+s-w)
    (hk0 : 0≤k) (hR : u≤r+k) (hP : u≤a+k) : 13*h≤3*t := by
  have H := two_gap_bound t h b v u r s w a k 0 ht hh hnear htbv hu
    (by omega) hr hs hw ha hk hk0 (by omega) (by omega)
  omega

-- Bounds ensuring all derivative coefficients used in the ordinary
-- polynomial argument are below the characteristic.
theorem near_geometry (t h b v u r : Int)
    (ht : 0<t) (hh : 0<h) (hnear : 2*t≤9*h)
    (htbv : t=b+v) (hu : u=v-b) (hu0 : 0≤u)
    (hfiber : h*t<b*v) (hr : r≤v-2*h) :
    3*u<t ∧ u<b ∧ 2*u<v ∧ v+r<t := by
  have heq : u*u=t*t-4*(b*v) := by grind
  have H : u*u<t*t-4*(h*t) := by omega
  have Hp := Int.mul_nonneg (show 0≤9*h-2*t by omega) (show 0≤t by omega)
  have Hpe : (9*h-2*t)*t=9*(h*t)-2*(t*t) := by grind
  have Hsmall : 3*u<t := by
    by_cases H0 : 3*u<t
    · exact H0
    · have Hs := Int.mul_nonneg (show 0≤3*u-t by omega) (show 0≤3*u+t by omega)
      have Hse : (3*u-t)*(3*u+t)=9*(u*u)-t*t := by grind
      omega
  omega

-- The finite exceptional integer check for a uniform bound.  If 30h>7t
-- and 13h<=3t+2, then t<60.  Only t=34 can be even, and t+1=35 is composite.
def nearPairs : List (Nat × Nat) :=
  ((List.range 60).flatMap (fun t => (List.range 15).map (fun h => (t,h)))).filter
    (fun z => decide (8<z.1 ∧ 2≤z.2 ∧ 4*z.2<z.1 ∧ z.1%2=0 ∧
       30*z.2>7*z.1 ∧ 13*z.2≤3*z.1+2))

theorem nearPairs_exact : nearPairs=[(34,8)] := by decide

theorem nearPairs_complete (t h : Nat) (ht : t<60) (hh : h<15)
    (h8 : 8<t) (h2 : 2≤h) (h4 : 4*h<t) (hev : t%2=0)
    (h30 : 30*h>7*t) (h13 : 13*h≤3*t+2) : t=34 ∧ h=8 := by
  have hm : (t,h) ∈ nearPairs := by
    unfold nearPairs
    apply List.mem_filter.mpr
    constructor
    · apply List.mem_flatMap.mpr
      refine ⟨t, List.mem_range.mpr ht, ?_⟩
      exact List.mem_map.mpr ⟨h,List.mem_range.mpr hh,rfl⟩
    · simp [h8,h2,h4,hev,h30,h13]
  rw [nearPairs_exact] at hm
  simpa using hm

theorem finite_upper_order (t h : Int) (h1 : 30*h>7*t)
    (h2 : 13*h≤3*t+2) : t<60 := by omega

#print axioms root_gap_euler
#print axioms inverse_gap_euler
#print axioms exact_two_gap_bound
#print axioms leading_scalar_bounds
#print axioms nearPairs_complete
#print axioms quotient_identity
#print axioms low_quotient
#print axioms inverse_square
#print axioms coefficient_nonzero
#print axioms two_gap_bound
#print axioms proper_quotient
#print axioms near_geometry
#print axioms nearPairs_exact
#print axioms finite_upper_order
end BiroGap9
