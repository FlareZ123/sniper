import Std

/-! Exact rational core of the sign-even ternary reserve theorem. The real
moment-cone and extreme-point arguments are in the written manuscript. -/
namespace TernarySign97
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def yy (x : Rat) : Rat := (2*x-1)/(3*x-2)
def cc (x : Rat) : Rat := x+yy x
def bb (x : Rat) : Rat := 1-4*x+9*x^2
def dd (x : Rat) (u : Rat) : Rat := 1-cc x+6*u-9*u^2
def rr (x : Rat) : Rat := cc x/bb (yy x)
def zz (x : Rat) : Rat := dd x (yy x)/bb (yy x)
def u0 (x : Rat) : Rat := 15*(1-cc x)-9*(x^3/(1-x)+(yy x)^3/(1-yy x))
def u1 (x : Rat) : Rat := 15*(1-x)-9*(1-x)^2
def u2 (x : Rat) : Rat := u1 (yy x)
def d (x : Rat) : Rat := 21*x^2-20*x+5
def j (x : Rat) : Rat := 5-15*x+15*x^2-9*x^3
def k (x : Rat) : Rat := 3*x^2-3*x+1
def l (x : Rat) : Rat := 5*x^2-4*x+1
def q (x : Rat) : Rat := 15*x^2-18*x+5
def n (x : Rat) : Rat := 69*x^4-60*x^3+8*x-1

def a01 (x : Rat) : Rat := 4*x*(1-3*x)*q x/d x
def a10 (x : Rat) : Rat := 4*(3*x-1)^2*l x/d x
def a12 (x : Rat) : Rat := 4*(1-2*x)*k x/j x
def a21 (x : Rat) : Rat := 12*x^2*(1-2*x)/j x

def p0 (x : Rat) : Rat := 4*(3*x-1)^2/l x
def p1 (x : Rat) : Rat := 4*n x/(3*x^2*q x)
def p2 (x : Rat) : Rat := 4*(x-1)^2/k x

theorem sq_nonneg (x : Rat) : 0≤x^2 := by
  by_cases h : 0≤x
  · exact Rat.pow_nonneg h
  · have hh : 0≤ -x := by grind
    have h2 : 0≤(-x)^2 := Rat.pow_nonneg hh
    grind

theorem d_pos (x : Rat) : 0<d x := by
  have h := sq_nonneg (x-10/21)
  unfold d
  grind

theorem k_pos (x : Rat) : 0<k x := by
  have h := sq_nonneg (x-1/2)
  unfold k
  grind

theorem l_pos (x : Rat) : 0<l x := by
  have h := sq_nonneg (x-2/5)
  unfold l
  grind

theorem j_pos (x : Rat) (hx : x≤1/2) : 0<j x := by
  have h : 0≤1/2-x := by grind
  have h2 : 0≤(1/2-x)^2 := Rat.pow_nonneg h
  have h3 : 0≤(1/2-x)^3 := Rat.pow_nonneg h
  unfold j
  grind

theorem bb_pos (x : Rat) : 0<bb x := by
  have h := sq_nonneg (x-2/9)
  unfold bb
  grind

theorem q_sign_low (x : Rat) (hx : x≤1/3) : 0<q x := by
  have h := Rat.mul_nonneg (show 0≤1/3-x by grind) (show 0≤13-15*x by grind)
  unfold q
  grind

theorem q_sign_high (x : Rat) (hx : 14/31≤x) (hx' : x≤1/2) : q x<0 := by
  have h := Rat.mul_nonneg (show 0≤x-14/31 by grind) (show 0≤18-15*(x+14/31) by grind)
  unfold q
  grind

-- The degree-four Bernstein expansion on both rational intervals, with
-- strictly positive coefficients after the indicated sign change.
def bern4 (a b c d e t : Rat) : Rat :=
  a*(1-t)^4+4*b*t*(1-t)^3+6*c*t^2*(1-t)^2+4*d*t^3*(1-t)+e*t^4

theorem bern4_low (t : Rat) :
  n (3/20+(11/60)*t) = bern4 (5189/160000) (1537/6000) (457/1200) (17/45) (8/27) t := by
  unfold n bern4
  grind

theorem bern4_high (t : Rat) :
  -n (14/31+(3/62)*t) = bern4 (40065/923521) (2478/29791) (117/961) (39/248) (3/16) t := by
  unfold n bern4
  grind

theorem bern4_pos (a b c d e t : Rat) (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hd : 0<d) (he : 0<e) (ht : 0≤t) (ht' : t≤1) : 0<bern4 a b c d e t := by
  have hs : 0≤1-t := by grind
  have h1 : 0≤(1-t)^4 := Rat.pow_nonneg hs
  have h2 : 0≤t*(1-t)^3 := Rat.mul_nonneg ht (Rat.pow_nonneg hs)
  have h3 : 0≤t^2*(1-t)^2 := Rat.mul_nonneg (Rat.pow_nonneg ht) (Rat.pow_nonneg hs)
  have h4 : 0≤t^3*(1-t) := Rat.mul_nonneg (Rat.pow_nonneg ht) hs
  have h5 : 0≤t^4 := Rat.pow_nonneg ht
  have v1 := Rat.mul_nonneg (Rat.le_of_lt ha) h1
  have v2 := Rat.mul_nonneg (show 0≤4*b by grind) h2
  have v3 := Rat.mul_nonneg (show 0≤6*c by grind) h3
  have v4 := Rat.mul_nonneg (show 0≤4*d by grind) h4
  have v5 := Rat.mul_nonneg (Rat.le_of_lt he) h5
  unfold bern4
  by_cases ht0 : t=0
  · grind
  · have htpos : 0<t := by grind
    have h5p : 0<t^4 := Rat.pow_pos htpos
    have v5p := Rat.mul_pos he h5p
    grind

theorem n_sign_low (x : Rat) (ha : 3/20≤x) (hb : x≤1/3) : 0<n x := by
  let t : Rat := (x-3/20)*60/11
  have ht : 0≤t := by dsimp [t]; grind
  have ht' : t≤1 := by dsimp [t]; grind
  have hxt : x=3/20+(11/60)*t := by dsimp [t]; grind
  rw [hxt,bern4_low]
  exact bern4_pos _ _ _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) ht ht'

theorem n_sign_high (x : Rat) (ha : 14/31≤x) (hb : x≤1/2) : n x<0 := by
  let t : Rat := (x-14/31)*62/3
  have ht : 0≤t := by dsimp [t]; grind
  have ht' : t≤1 := by dsimp [t]; grind
  have hxt : x=14/31+(3/62)*t := by dsimp [t]; grind
  have hp := bern4_pos (40065/923521) (2478/29791) (117/961) (39/248) (3/16) t
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) ht ht'
  rw [←bern4_high] at hp
  rw [hxt]
  grind

-- Denominator-cleared universal polynomial identities.  All displayed
-- denominators are nonzero on the open intervals in the manuscript.
def h (x : Rat) : Rat := 3*x-2
def cnum (x : Rat) : Rat := 3*x^2-1
def d0num (x : Rat) : Rat := -(27*x^3-33*x^2+9*x+1)
def u0num (x : Rat) : Rat := 3*(27*x^4-54*x^3+54*x^2-30*x+7)
def u2num (x : Rat) : Rat := 3*(x-1)*(12*x-7)

theorem cnum_identity (x : Rat) : h x*x+(2*x-1)=cnum x := by
  unfold h cnum; grind

theorem by_identity (x : Rat) :
    (h x)^2-4*(2*x-1)*h x+9*(2*x-1)^2=d x := by
  unfold h d; grind

theorem dy_identity (x : Rat) :
    (h x)^2-cnum x*h x+6*(2*x-1)*h x-9*(2*x-1)^2=j x := by
  unfold h cnum j; grind

theorem dx_identity (x : Rat) :
    (1+6*x-9*x^2)*h x-cnum x=d0num x := by
  unfold h cnum d0num; grind

theorem u0_identity (x : Rat) :
    15*(h x-cnum x)*h x*(1-x)-9*(x^3*(h x)^2-(2*x-1)^3)=u0num x*(1-x) := by
  unfold h cnum u0num; grind

theorem u1_identity (x : Rat) : u1 x=3*(1-x)*(3*x+2) := by
  unfold u1; grind

theorem u2_identity (x : Rat) :
    15*(x-1)*h x-9*(x-1)^2=u2num x := by
  unfold h u2num; grind

theorem pair01_identity (x : Rat) :
    d0num x*d x-cnum x*j x=4*x*(1-3*x)*q x*h x := by
  unfold d0num d cnum j q h; grind

theorem pair10_identity (x : Rat) :
    d x*bb x-(cnum x)^2=4*(3*x-1)^2*l x := by
  unfold d bb cnum l; grind

theorem pair12_identity (x : Rat) :
    (1-x)*j x-(cnum x)^2=4*(1-2*x)*k x := by
  unfold j cnum k; grind

theorem pair21_identity (x : Rat) :
    (x-1)*j x-cnum x*d x=12*x^2*(1-2*x)*h x := by
  unfold j cnum d h; grind

theorem axis0_identity (x : Rat) :
    u0num x*d x*l x-(j x)^2*l x-4*x^2*(q x)^2*(h x)^2 =
      4*(3*x-1)^2*(h x)^2*d x := by
  unfold u0num d l j q h; grind

theorem axis1_identity (x : Rat) :
    (3*(1-x)*(3*x+2))*3*x^2*q x*d x*j x -
      3*x^2*q x*h x*(cnum x)^3 - 12*x*(1-3*x)^3*(l x)^2*j x -
      4*(1-2*x)*(k x)^2*q x*d x = 4*n x*d x*j x := by
  unfold q d j h cnum l k n; grind

theorem axis2_identity (x : Rat) :
    u2num x*j x*k x-(d x)^2*k x-36*x^4*(1-2*x)*(h x)^2 =
      4*(x-1)^2*(h x)^2*j x := by
  unfold u2num j k d h; grind

-- The scaled positive cubature's mixed moment entries.
theorem triple_moments (C r z : Rat) (hr : r≠0) (hz : z≠0) :
    let w := C/(z*r)
    w*z*r=C ∧ w*z*r^2=C*r ∧ w*z=C/r ∧
    w*z^2*r=C*z ∧ w*z^2=C*z/r ∧
    w*r^2=C*r/z ∧ w*r=C/z ∧
    w*z^3=C*z^2/r ∧ w*r^3=C*r^2/z ∧ w=C/(z*r) := by
  dsimp
  grind

theorem pair_moments (a b : Rat) (ha : a≠0) (hb : b≠0) :
    let w := 1/(a*b)
    w*a^2*b=a ∧ w*a*b^2=b ∧ w*a^3=a^2/b ∧ w*b^3=b^2/a := by
  dsimp
  grind

-- A triangle uses cost 4 instead of 6 in units of 1/16.
theorem graph_triangle_budget (E d : Nat) (he : 3≤E) (h : 2*E+d≤18) :
    4+2*(E-3)+d≤16 := by omega

#print axioms d_pos
#print axioms k_pos
#print axioms l_pos
#print axioms j_pos
#print axioms bb_pos
#print axioms q_sign_low
#print axioms q_sign_high
#print axioms bern4_low
#print axioms bern4_high
#print axioms bern4_pos
#print axioms n_sign_low
#print axioms n_sign_high
#print axioms cnum_identity
#print axioms by_identity
#print axioms dy_identity
#print axioms dx_identity
#print axioms u0_identity
#print axioms u1_identity
#print axioms u2_identity
#print axioms pair01_identity
#print axioms pair10_identity
#print axioms pair12_identity
#print axioms pair21_identity
#print axioms axis0_identity
#print axioms axis1_identity
#print axioms axis2_identity
#print axioms triple_moments
#print axioms pair_moments
#print axioms graph_triangle_budget
end TernarySign97
