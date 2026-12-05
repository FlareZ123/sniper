import Std

namespace Sniper.Desai

def topFive (n s : Int) : Int :=
  -n*n*s - 3*n*n - 4*n*s*s + 3*n*s + 15*n + s*s*s + 18*s*s + 11*s - 12

def quotientFive (n s : Int) : Int :=
  -n*n + 15*n + s*s + s*(15-4*n) - 34

theorem quotient_identity (n s : Int) :
  topFive n s = (s+3)*quotientFive n s - 30*(n-3) := by
  unfold topFive quotientFive
  grind

theorem q_bounds (n s q : Int) (hn : 4 <= n) (hs : 2 <= s)
    (ha : n <= s+3) (hq : (s+3)*q = 30*(n-3)) : 1 <= q ∧ q <= 29 := by
  constructor
  · by_cases h : 1 <= q
    · exact h
    have hq0 : q <= 0 := by omega
    have hm : (s+3)*q <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hq0
    omega
  · by_cases h : q <= 29
    · exact h
    have hq30 : 30 <= q := by omega
    have hm : (s+3)*30 <= (s+3)*q := Int.mul_le_mul_of_nonneg_left hq30 (by omega)
    omega

def aa (q : Int) : Int := q*q + 120*q - 900
def bb (q : Int) : Int := 6*q*q + 90*q - 2700
def cc (q : Int) : Int := 9*q*q + 90*q - 1800

theorem elimination_identity (n s q : Int) :
  900 * topFive n s + (s+3)*(aa q*s*s+bb q*s+cc q) =
  ((s+3)*q - 30*(n-3)) *
    (30*n*(s+3)+q*(s+3)*(s+3)+120*s*s-180) := by
  unfold topFive aa bb cc
  grind


def poly (q s : Int) : Int := aa q*s*s+bb q*s+cc q

theorem sq_between_nonneg (x m : Int) (hx : 0 <= x) (hm : 0 <= m)
    (hlo : m*m < x*x) (hhi : x*x < (m+1)*(m+1)) : False := by
  by_cases h : x <= m
  · have hn := Int.mul_nonneg (show 0 <= m-x by omega) (show 0 <= m+x by omega)
    grind
  · have hn := Int.mul_nonneg (show 0 <= x-(m+1) by omega) (show 0 <= x+(m+1) by omega)
    grind

theorem sq_between (x m : Int) (hm : 0 <= m)
    (hlo : m*m < x*x) (hhi : x*x < (m+1)*(m+1)) : False := by
  by_cases hx : 0 <= x
  · exact sq_between_nonneg x m hx hm hlo hhi
  · have h : (-x)*(-x) = x*x := by grind
    exact sq_between_nonneg (-x) m (by omega) hm (by rw [h]; exact hlo) (by rw [h]; exact hhi)

theorem poly_small_q (q s : Int) (hq : 1 <= q) (hq7 : q <= 7) (hs : 2 <= s) : poly q s < 0 := by
  have hq2 := Int.mul_nonneg (show 0 <= 7-q by omega) (show 0 <= 7+q by omega)
  have ha : aa q <= -11 := by unfold aa; grind
  have hb : bb q <= -1776 := by unfold bb; grind
  have hc : cc q <= -729 := by unfold cc; grind
  have h1 := Int.mul_nonpos_of_nonpos_of_nonneg (show aa q <= 0 by omega) (show 0 <= s by omega)
  have h2 := Int.mul_nonpos_of_nonpos_of_nonneg h1 (show 0 <= s by omega)
  have h3 := Int.mul_nonpos_of_nonpos_of_nonneg (show bb q <= 0 by omega) (show 0 <= s by omega)
  unfold poly
  omega

theorem poly_large_q (q s : Int) (hq : 12 <= q) (hs : 2 <= s) : 0 < poly q s := by
  have he : poly q s = 684*s*s-756*s+576 +
      (q-12)*((q+12)*(s+3)*(s+3)+120*s*s+90*s+90) := by
    unfold poly aa bb cc
    grind
  have h1 := Int.mul_nonneg (show 0 <= q+12 by omega) (show 0 <= s+3 by omega)
  have h2 := Int.mul_nonneg h1 (show 0 <= s+3 by omega)
  have h3 := Int.mul_nonneg (show 0 <= 120*s by omega) (show 0 <= s by omega)
  have h4 : 0 <= (q+12)*(s+3)*(s+3)+120*s*s+90*s+90 := by omega
  have h5 := Int.mul_nonneg (show 0 <= q-12 by omega) h4
  have h6 := Int.mul_nonneg (show 0 <= 684*s-756 by omega) (show 0 <= s by omega)
  grind

theorem discriminant_square (q s : Int) (h : poly q s = 0) :
    (2*aa q*s+bb q)*(2*aa q*s+bb q) = bb q*bb q-4*aa q*cc q := by
  unfold poly at h
  have he : (2*aa q*s+bb q)*(2*aa q*s+bb q) - (bb q*bb q-4*aa q*cc q) =
      4*aa q*(aa q*s*s+bb q*s+cc q) := by grind
  rw [h] at he
  omega

theorem top_even_five_nonzero (n s : Int) (hn : 4 <= n) (hs : 2 <= s)
    (ha : n <= s+3) (heven : n % 2 = 0) : topFive n s ≠ 0 := by
  intro hf
  let q := quotientFive n s
  have hq : (s+3)*q = 30*(n-3) := by
    have h := quotient_identity n s
    rw [hf] at h
    change (s+3)*quotientFive n s = 30*(n-3)
    omega
  have hb := q_bounds n s q hn hs ha hq
  have hp0 := elimination_identity n s q
  have hz : (s+3)*poly q s = 0 := by
    unfold poly
    rw [hf,hq] at hp0
    simp at hp0
    exact hp0
  have hp : poly q s = 0 := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  have h8 : 8 <= q := by
    by_cases hh : q <= 7
    · have h := poly_small_q q s hb.1 hh hs
      omega
    · omega
  have h11 : q <= 11 := by
    by_cases hh : 12 <= q
    · have h := poly_large_q q s hh hs
      omega
    · omega
  have hc : q = 8 ∨ q = 9 ∨ q = 10 ∨ q = 11 := by omega
  rcases hc with h | h | h | h
  · have hd := discriminant_square q s hp
    rw [h] at hd
    norm_cast at hd
    have he : (2*aa 8*s+bb 8)*(2*aa 8*s+bb 8) = 2797200 := by simpa [aa,bb,cc] using hd
    exact sq_between (2*aa 8*s+bb 8) 1672 (by decide) (by rw [he]; decide) (by rw [he]; decide)
  · have hd := discriminant_square q s hp
    rw [h] at hd
    have he : (2*aa 9*s+bb 9)*(2*aa 9*s+bb 9) = 2243700 := by simpa [aa,bb,cc] using hd
    exact sq_between (2*aa 9*s+bb 9) 1497 (by decide) (by rw [he]; decide) (by rw [he]; decide)
  · rw [h] at hp hq
    have hprod : 400*s*(s-3) = 0 := by
      unfold poly aa bb cc at hp
      grind
    have hs3 : s = 3 := by
      have hz := Int.mul_eq_zero.mp hprod
      rcases hz with hh | hh
      · omega
      · omega
    omega
  · have hd := discriminant_square q s hp
    rw [h] at hd
    have he : (2*aa 11*s+bb 11)*(2*aa 11*s+bb 11) = 364500 := by simpa [aa,bb,cc] using hd
    exact sq_between (2*aa 11*s+bb 11) 603 (by decide) (by rw [he]; decide) (by rw [he]; decide)


def oddTop (c a b n s : Int) : Int :=
  c*n*(n-2)-a*(n-2)*(2*s+n)+b*(2*s+n)*(2*s+n+2)

def evenTop (c a b n s : Int) : Int :=
  c*(s-1)*(n-1)*(n-3)-a*(s+1)*(n-3)*(2*s+n-1)+b*(s+3)*(2*s+n-1)*(2*s+n+1)

theorem odd_top_five_pell (n u : Int) :
  oddTop 5 10 1 n (n-3+u) =
    (2*u+5-2*n)*(2*u+5-2*n)-5*(2*n-5)*(2*n-5)+4 := by
  unfold oddTop
  grind

theorem even_top_five_identity (n s : Int) : evenTop 5 10 1 n s = 4*topFive n s := by
  unfold evenTop topFive
  grind

theorem odd_top_six_positive (n u : Int) (hn : 5 <= n) (hu : 0 <= u) :
    0 < oddTop 3 10 3 n (n-4+u) := by
  have he : oddTop 3 10 3 n (n-4+u) = 4*((4*n-11)*u+2*n-4+3*u*u) := by unfold oddTop; grind
  have h1 := Int.mul_nonneg (show 0 <= 4*n-11 by omega) hu
  have h2 := Int.mul_nonneg (show 0 <= 3*u by omega) hu
  omega

theorem odd_top_three_three_positive (n u : Int) (hn : 4 <= n) (hu : 0 <= u) :
    0 < oddTop 9 6 1 n (n-2+u) := by
  have he : oddTop 9 6 1 n (n-2+u) = 4*(6*n+u*u+3*u-10) := by unfold oddTop; grind
  have h1 := Int.mul_nonneg hu hu
  omega

theorem odd_top_three_four_positive (n u : Int) (hn : 5 <= n) (hu : 0 <= u) :
    0 < oddTop 3 4 1 n (n-3+u) := by
  have he : oddTop 3 4 1 n (n-3+u) = 4*((n-1)*u+3*n+u*u-6) := by unfold oddTop; grind
  have h1 := Int.mul_nonneg (show 0 <= n-1 by omega) hu
  have h2 := Int.mul_nonneg hu hu
  omega

theorem odd_top_four_four_positive (n u : Int) (hn : 6 <= n) (hu : 0 <= u) :
    0 < oddTop 1 2 1 n (n-4+u) := by
  have he : oddTop 1 2 1 n (n-4+u) = 4*((n-2)*(n-2)+(2*n-5)*u+u*u) := by unfold oddTop; grind
  have h1 := Int.mul_pos (show 0 < n-2 by omega) (show 0 < n-2 by omega)
  have h2 := Int.mul_nonneg (show 0 <= 2*n-5 by omega) hu
  have h3 := Int.mul_nonneg hu hu
  omega

theorem even_top_six_positive (n u : Int) (hn : 5 <= n) (hu : 0 <= u) :
    0 < evenTop 3 10 3 n (n-4+u) := by
  have he : evenTop 3 10 3 n (n-4+u) = 4*(n+u-3)*(4*n*u+18*n+3*u*(u-1)-48) := by unfold evenTop; grind
  have h1 := Int.mul_nonneg (show 0 <= 4*n by omega) hu
  have h2 : 0 <= 3*u*(u-1) := by
    by_cases hz : u=0
    · simp [hz]
    · exact Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 < 4*n*u+18*n+3*u*(u-1)-48 := by omega
  have h4 := Int.mul_pos (show 0 < 4*(n+u-3) by omega) h3
  rw [he]
  grind

theorem even_top_three_three_positive (n u : Int) (hn : 4 <= n) (hu : 0 <= u) :
    0 < evenTop 9 6 1 n (n-2+u) := by
  have he : evenTop 9 6 1 n (n-2+u) = 4*(6*n*(n-2)+6+(17*n-25)*u+(n+6)*u*u+u*u*u) := by unfold evenTop; grind
  have h1 := Int.mul_nonneg (show 0 <= 6*n by omega) (show 0 <= n-2 by omega)
  have h2 := Int.mul_nonneg (show 0 <= 17*n-25 by omega) hu
  have h3 := Int.mul_nonneg (Int.mul_nonneg (show 0 <= n+6 by omega) hu) hu
  have h4 := Int.mul_nonneg (Int.mul_nonneg hu hu) hu
  omega

theorem even_top_three_four_positive (n u : Int) (hn : 5 <= n) (hu : 0 <= u) :
    0 < evenTop 3 4 1 n (n-3+u) := by
  have he : evenTop 3 4 1 n (n-3+u) = 4*(n*(7*n-30)+33+(n*n+8*n-22)*u+2*n*u*u+u*u*u) := by unfold evenTop; grind
  have h1 := Int.mul_nonneg (show 0 <= n by omega) (show 0 <= 7*n-30 by omega)
  have hs := Int.mul_nonneg (show 0 <= n by omega) (show 0 <= n by omega)
  have h2 := Int.mul_nonneg (show 0 <= n*n+8*n-22 by omega) hu
  have h3 := Int.mul_nonneg (Int.mul_nonneg (show 0 <= 2*n by omega) hu) hu
  have h4 := Int.mul_nonneg (Int.mul_nonneg hu hu) hu
  omega

theorem even_top_four_four_positive (n u : Int) (hn : 6 <= n) (hu : 0 <= u) :
    0 < evenTop 1 2 1 n (n-4+u) := by
  have he : evenTop 1 2 1 n (n-4+u) = 4*(n+u-3)*(n*n-7+(2*n-3)*u+u*u) := by unfold evenTop; grind
  have h1 := Int.mul_nonneg (show 0 <= n-1 by omega) (show 0 <= n+1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= 2*n-3 by omega) hu
  have h3 := Int.mul_nonneg hu hu
  have h4 : 0 < n*n-7+(2*n-3)*u+u*u := by
    have hn2 := Int.mul_nonneg (show 0 <= n-6 by omega) (show 0 <= n+6 by omega)
    grind
  have h5 := Int.mul_pos (show 0 < 4*(n+u-3) by omega) h4
  rw [he]
  grind

end Sniper.Desai
