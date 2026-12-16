import Std

namespace EuclidRatio72
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Integer polynomial sign certificate in the all-index ratio-drop proof.
def A (n u : Int) := (n+2-u)*(n+1-u)
def B (n u : Int) := (n+2-u)*(2*u-n)
def C (n u : Int) := (2*u-n)*(2*u-n-1)
def numerator (n u v : Int) : Int :=
  n*u*v*(2*B n u*B n v-A n u*C n v-A n v*C n u) +
  2*n^2*(v-u)*(A n u*B n v-A n v*B n u) -
  2*u*v*(A n u*B n v+A n v*B n u)
def c2 (n k : Int) : Int :=
  2*(3*k^2-4*k*n+4*k-2*n^3+7*n^2+20*n+9)
def c1 (n k : Int) : Int :=
  -2*(3*k^4-8*k^3*n+8*k^3-2*k^2*n^3+8*k^2*n^2-8*k^2*n+6*k^2-
    8*k*n^4-70*k*n^3-114*k*n^2-64*k*n-16*k+
    8*n^5+52*n^4+80*n^3+50*n^2+48*n-1)
def c0 (n k : Int) : Int :=
  2*(k+3)*(k-2*n-1)^2*(k-n-1)*(k^2+k*n+4*k-2*n^2-3*n+3)
def poly (n k h : Int) := c0 n k + c1 n k*h + c2 n k*h^2 - 2*h^3

theorem sign_identity (n u v : Int) :
    16*numerator n u v = poly n (2*n+1-u-v) ((v-u)^2) := by
  unfold numerator poly c0 c1 c2 A B C
  grind

theorem c2_nonpos (n k : Int) (hn : 6 ≤ n) (hk : 2 ≤ k) (hkn : k ≤ n-1) :
    c2 n k ≤ 0 := by
  have h1 : 0 ≤ k := by omega
  have h2 : 3*k-4*n+4 ≤ 0 := by omega
  have h3 := Int.mul_nonneg h1 (show 0 ≤ -(3*k-4*n+4) by omega)
  have h4 : 0 ≤ n*n := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0 ≤ n*n*(2*n-12) := Int.mul_nonneg h4 (by omega)
  have h6 : 0 ≤ n*(n-6) := Int.mul_nonneg (by omega) (by omega)
  unfold c2
  grind

theorem c0_pos (n k : Int) (hn : 6 ≤ n) (hk : 2 ≤ k) (hkn : k ≤ n-1) :
    0 < c0 n k := by
  have h1 : 0 < k+3 := by omega
  have h2 : 0 < 2*n+1-k := by omega
  have h3 : 0 < n+1-k := by omega
  have h4 : 0 < (n-1-k)*(n-1+k+n+4)+2*n := by
    have H := Int.mul_nonneg (show 0 ≤ n-1-k by omega) (show 0 ≤ n-1+k+n+4 by omega)
    omega
  have h5 : 0 < (k-2*n-1)^2 := by
    have H := Int.mul_pos h2 h2
    grind
  have h6 : 0 < -(k^2+k*n+4*k-2*n^2-3*n+3) := by grind
  have H := Int.mul_pos (Int.mul_pos (Int.mul_pos (Int.mul_pos (show (0:Int)<2 by decide) h1) h5) h3) h6
  unfold c0
  grind

-- A cubic with positive constant, nonpositive quadratic coefficient and
-- negative cubic coefficient can only cross from positive to negative on h>=0.
def cubic (a b c h : Int) := a+b*h+c*h^2-2*h^3

theorem cubic_difference (a b c x y : Int) :
    y*cubic a b c x - x*cubic a b c y = (y-x)*(a-c*x*y+2*x*y*(x+y)) := by
  unfold cubic
  grind

theorem cubic_single_crossing (a b c x y : Int) (ha : 0 < a) (hc : c ≤ 0)
    (hx : 0 ≤ x) (hxy : x ≤ y) (hy : 0 ≤ cubic a b c y) :
    0 ≤ cubic a b c x := by
  have hyn : 0 ≤ y := by omega
  by_cases hy0 : y = 0
  · have hx0 : x = 0 := by omega
    simpa [hx0, hy0] using hy
  have h1 := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ -c by omega) hx) hyn
  have h2 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 2 by decide) hx) hyn) (show 0 ≤ x+y by omega)
  have h3 : 0 ≤ a-c*x*y+2*x*y*(x+y) := by grind
  have h4 := Int.mul_nonneg (show 0 ≤ y-x by omega) h3
  rw [← cubic_difference a b c x y] at h4
  have h5 := Int.mul_nonneg hx hy
  have h6 : 0 ≤ y*cubic a b c x := by omega
  by_cases H : 0 ≤ cubic a b c x
  · exact H
  have h7 : cubic a b c x < 0 := by omega
  have h8 := Int.mul_pos (show 0 < y by omega) (show 0 < -(cubic a b c x) by omega)
  grind

theorem numerator_single_crossing (n k u v u' v' : Int)
    (hn : 6 ≤ n) (hk : 2 ≤ k) (hkn : k ≤ n-1)
    (hs : 2*n+1-u-v=k) (hs' : 2*n+1-u'-v'=k)
    (hd : (v'-u')^2 ≤ (v-u)^2)
    (h : 0 ≤ numerator n u v) : 0 ≤ numerator n u' v' := by
  have h1 := sign_identity n u v
  have h2 := sign_identity n u' v'
  rw [hs] at h1
  rw [hs'] at h2
  have hh : 0 ≤ poly n k ((v-u)^2) := by omega
  have hx : 0 ≤ (v'-u')^2 := by
    by_cases h : 0 ≤ v'-u'
    · exact Int.pow_nonneg h
    · have hq := Int.mul_nonneg (show 0 ≤ u'-v' by omega) (show 0 ≤ u'-v' by omega)
      grind
  have H2 := cubic_single_crossing (c0 n k) (c1 n k) (c2 n k) ((v'-u')^2) ((v-u)^2)
    (c0_pos n k hn hk hkn) (c2_nonpos n k hn hk hkn) hx hd hh
  change 0 ≤ poly n k ((v'-u')^2) at H2
  omega

#print axioms sign_identity
#print axioms c2_nonpos
#print axioms c0_pos
#print axioms cubic_single_crossing
#print axioms numerator_single_crossing
end EuclidRatio72
