import Std

/-! Exact scalar gates for the effective asymmetric rank-one reduction.
The manuscript proves the group-theoretic bridges using Kneser and
Green--Ruzsa Lemma 2.5 / Lev Theorem 2. -/
namespace RankOneEffective107
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 1024
set_option linter.unusedVariables false

def H : Int := 2^28
def D : Int := 2^30

theorem constants : H = 268435456 ∧ D = 4*H ∧ 576*D < (2:Int)^249 := by decide

-- A bin of size h has at most 2048 sqrt(h)+3 signed representatives.
-- r=floor(sqrt(h)), with r^2<=h and r>=2^14.  Use sqrt(h)<r+1.
theorem affine_bin_cap (h r : Int) (hr : r^2 <= h) (r0 : 16384 <= r) :
    4*(2048*(r+1)+3) <= h := by
  have p := Int.mul_nonneg (show 0 <= r-16384 by omega) (show 0 <= r by omega)
  grind

-- Large periods: if each occupied coset has at most h/4 elements,
-- k>=2 implies |A+P|-|P| >= 2a.
theorem large_kernel (a h k : Int) (ha : 0 <= a) (hh : 0 <= h) (hk : 2 <= k)
    (cap : 4*a <= k*h) : 2*a <= k*h-h := by
  have p := Int.mul_nonneg (show 0 <= k-2 by omega) hh
  grind

-- Small periods: k cosets have total deficit at least k-1.
theorem small_kernel (a h k : Int) (ha : 4*H*H <= a) (hh : 2 <= h) (hH : h < H)
    (hk : 2 <= k) (cap : a <= k*(h-1)+1) :
    D*(k*h-h-a) >= 2*a := by
  have hkH : a-1 <= k*H := by
    have x := Int.mul_nonneg (show 0 <= k by omega) (show 0 <= H-h by omega)
    grind
  simp [H, D] at *
  grind

-- Two end fibers x and central fiber y in the 3-value projection.
-- 2A occupies five different levels.  At most H lost at each level.
theorem three_fibers (x y z a : Int) (hx : 0 <= x) (hy : 0 <= y)
    (a_eq : a = 2*x+y) (z1 : 2*x <= z) (z2 : 2*y <= z) (ha : 10*H <= a) :
    2*(6*x+2*y+z-5*H) >= 5*a := by omega

-- The exact rational gates used for Green--Ruzsa's density threshold.
-- 10*(129/64)^2 < 41 and (1/24)/(129/64)>1/64.
theorem rectification_constants :
    (10*129^2 : Int) < 41*64^2 ∧ 24*129 < 64*64 ∧ 20 < 24 ∧
    2*64*D+64 <= 129*D := by decide

theorem density_gate (s a n : Int) (hs : 2^249 <= s) (ha : a = 2*s+1)
    (hn : 3*s*s <= 5*n) : 2^246*a < n := by
  have p := Int.mul_nonneg (show 0 <= s-2^249 by omega) (show 0 <= s by omega)
  have q : 1 <= s := by omega
  grind

-- Progression weights: 2D J <= 2(D+1)s+2D and a maximum total U
-- bounded by sJ-s(s-1)/2.  The 3s^2/5 ambient room exceeds U.
theorem no_wrap (s j u n : Int) (hs : 100 <= s)
    (hj : D*j <= (D+1)*s+D) (hu : 2*u <= 2*s*j-s*(s-1))
    (hn : 3*s*s <= 5*n) : u < n := by
  simp [D] at *
  have p := Int.mul_nonneg (show 0 <= s by omega) (show 0 <= 1073741825*s+1073741824-1073741824*j by omega)
  have r := Int.mul_nonneg (show 0 <= s-100 by omega) (show 0 <= s by omega)
  grind

-- Near-symmetric descendant: >=15/16 of its terms are paired-core,
-- so n >= r^2/4 + p^2/2 > 3r^2/5.
theorem descent_room (r p n b bc : Int) (hr : 0 < r) (hp : 15*r <= 16*p)
    (hb : r*r <= 4*b) (hc : p*p <= 2*bc) (hn : b+bc <= n) :
    3*r*r < 5*n := by
  have pp : 0 <= p := by omega
  have a := Int.mul_nonneg (show 0 <= 16*p-15*r by omega) (show 0 <= 16*p+15*r by omega)
  have r2 : 0 < r*r := Int.mul_pos hr hr
  grind

-- Quantitative boundary increment inherited from A41, now with explicit D.
theorem boundary_increment (s g b a : Int) (hs : 576*D <= s)
    (glo : (8*D+1)*s <= 4*D*g) (ghi : g <= 3*s)
    (hb : s*s <= 4*b) (ha : 0 <= a) (pay : g*b <= a*(2*b+4*g)) :
    (16*D+1)*s <= 16*D*a := by
  have spos : 0 < s := by simp [D] at hs; omega
  have gpos : 0 < g := by simp [D] at glo; omega
  have bpos : 0 < b := by
    have := Int.mul_pos spos spos
    omega
  have h : g <= 2*a+72 := by
    by_cases h : g <= 2*a+72
    · exact h
    · have p := Int.mul_pos (show 0 < g-2*a-72 by omega) bpos
      have q := Int.mul_pos (show 0 < g-2*a by omega) gpos
      have r := Int.mul_nonneg (show 0 <= 3*s-g by omega) (show 0 <= 3*s+g by omega)
      grind
  simp [D] at *
  omega

-- If m >= 2^270 then R=ceil(m/2^20) >= 2^250,
-- R < m/2^19, and the final surplus is strictly larger than R^2.
theorem cutoff_descent (m r s : Int) (hm : 2^270 <= m) (hr : 0 <= r)
    (rlo : m <= 2^20*r) (rhi : 2^20*r < m+2^20) (hs : m <= 2*s) :
    2^249 <= r ∧ 2^19*r < m ∧ 2^35*r*r < s*(s+1)-r*(r+1) := by
  have hpos : 0 <= s := by omega
  have a : 2^19*r < m := by omega
  have b := Int.mul_pos (show 0 < m-2^19*r by omega) (show 0 < m+2^19*r by omega)
  have c := Int.mul_nonneg (show 0 <= 2*s-m by omega) (show 0 <= 2*s+m by omega)
  have d := Int.mul_nonneg (show 0 <= s-r by omega) (show 0 <= s+r by omega)
  grind

-- Dyadic induction for the A112 logarithmic bound.  For j>=270,
-- 32(12(j+1)+49)*2^48 <= 2^j.
theorem dyadic_bound (k : Nat) :
    32*(12*(270+k+1)+49)*2^48 <= 2^(270+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2^(270+(k+1)) = 2^(270+k)*2 := by
      rw [show 270+(k+1)=270+k+1 by omega, Nat.pow_succ]
    rw [he]
    calc
      32*(12*(270+(k+1)+1)+49)*2^48
          <= 32*(2*(12*(270+k+1)+49))*2^48 := by
            exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by omega))
      _ = (32*(12*(270+k+1)+49)*2^48)*2 := by ac_rfl
      _ <= 2^(270+k)*2 := Nat.mul_le_mul_right _ ih

theorem singleton_ratio (m u l : Int) (hm : 0 < m) (hu : 0 <= u)
    (hnear : u*u <= 32*m*(12*l+49)) (hl : 32*(12*l+49)*2^48 <= m) :
    2^24*u <= m := by
  by_cases h : 2^24*u <= m
  · exact h
  · have q := Int.mul_pos (show 0 < 2^24*u-m by omega) (show 0 < 2^24*u+m by omega)
    have p := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= m-32*(12*l+49)*2^48 by omega)
    grind

#print axioms constants
#print axioms affine_bin_cap
#print axioms large_kernel
#print axioms small_kernel
#print axioms three_fibers
#print axioms rectification_constants
#print axioms density_gate
#print axioms no_wrap
#print axioms descent_room
#print axioms boundary_increment
#print axioms cutoff_descent
#print axioms dyadic_bound
#print axioms singleton_ratio
end RankOneEffective107
