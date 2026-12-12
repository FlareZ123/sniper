import Std

/-! Arithmetic certificates for the collision-free even-order reduction.
The ambient finite group, Hamidoune--Plagne representation and Kneser
arguments are separate mathematical lemmas in the manuscript. -/
namespace EvenBoundary116

private theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Seven possible lost parity increments and at most s-1 terminal ranks.
def D (s b : Int) : Int := 4*b*b+4*b*(s+8)+5*s*s-20*s+24

theorem weight_bound (s b q h : Int) (hs : 1 ≤ s) (hh : h ≤ s) :
  (2*b+5)*(2*b+5+2*s+6)+q*(2*s-q-2)-28*(s+1)+4*(s+1)*(h-1) ≤ D s b := by
  have hq := sq_nonneg (q-s+1)
  have hh' := Int.mul_nonneg (show 0 ≤ s+1 by omega) (show 0 ≤ s-h by omega)
  unfold D
  grind

theorem weak_boundary (s b : Int) (hs : 26 ≤ s)
    (hb : s*s-3*s+6 ≤ 2*b) :
    (s-2)*D s b < 4*(s+1)*b*(b-1) := by
  let u := s-26
  let v := 2*b-(s*s-3*s+6)
  have hu : 0 ≤ u := by dsimp [u]; omega
  have hv : 0 ≤ v := by dsimp [v]; omega
  have h2 := Int.mul_nonneg hu hu
  have h3 := Int.mul_nonneg h2 hu
  have h4 := Int.mul_nonneg h3 hu
  have huv := Int.mul_nonneg hu hv
  have h2v := Int.mul_nonneg h2 hv
  have hv2 := Int.mul_nonneg hv hv
  have hid : 4*(s+1)*b*(b-1)-(s-2)*D s b =
      u^4+73*u^3+4*u^2*v+1791*u^2+176*u*v+15046*u+3*v^2+1938*v+6888 := by
    dsimp [u,v,D]
    grind
  grind

theorem strong_boundary (s b : Int) (hs : 18 ≤ s) (hb : 3*s*s ≤ 4*b) :
    (s-1)*D s b < 4*(s+1)*b*(b-1) := by
  let u := s-18
  let v := 4*b-3*s*s
  have hu : 0 ≤ u := by dsimp [u]; omega
  have hv : 0 ≤ v := by dsimp [v]; omega
  have h2 := Int.mul_nonneg hu hu
  have h3 := Int.mul_nonneg h2 hu
  have h4 := Int.mul_nonneg h3 hu
  have huv := Int.mul_nonneg hu hv
  have h2v := Int.mul_nonneg h2 hv
  have hv2 := Int.mul_nonneg hv hv
  have hid : 16*(4*(s+1)*b*(b-1)-(s-1)*D s b) =
      24*u^4+1264*u^3+32*u^2*v+22336*u^2+1024*u*v+134656*u+8*v^2+8176*v+39552 := by
    dsimp [u,v,D]
    grind
  grind

theorem defect_gap (s b g : Int) (hs : 22 ≤ s) (hb : s ≤ b)
    (hg : 1 ≤ g) (hg' : g ≤ s)
    (hbound : 4*(s+1)*b*(b-1) ≤ (s-g)*D s b) :
    4*(g+1)*b ≤ 11*s*s := by
  have hsn : 0 ≤ s := by omega
  have hbn : 0 ≤ b := by omega
  have hgn : 0 ≤ s-g := by omega
  have hs2 := Int.mul_nonneg hsn hsn
  have hcoef : 2*(s+1+(s-g)*(s+8)) ≤ 3*s*s := by
    have h1 := Int.mul_nonneg (show 0 ≤ s-22 by omega) hsn
    have h2 := Int.mul_nonneg (show 0 ≤ g by omega) (show 0 ≤ s+8 by omega)
    grind
  have hconst : (s-g)*(5*s*s-20*s+24) ≤ 5*s*s*b := by
    have h1 := Int.mul_nonneg (show 0 ≤ 20*s-24 by omega) hgn
    have h2 := Int.mul_nonneg hs2 (show 0 ≤ b-(s-g) by omega)
    grind
  have hcoef' := Int.mul_le_mul_of_nonneg_right hcoef hbn
  unfold D at hbound
  have hmul : (4*(g+1)*b)*b ≤ (11*s*s)*b := by grind
  by_cases h : 4*(g+1)*b ≤ 11*s*s
  · exact h
  · have hpos := Int.mul_pos (show 0 < 4*(g+1)*b-11*s*s by omega) (show 0 < b by omega)
    grind

-- A cheap involution extraction: large period lifts are impossible.
theorem large_lift (m a b c q : Int) (hm : 600 ≤ m) (_ha : 0 ≤ a)
    (hb : 0 ≤ b) (_hc : 0 ≤ c) (hq : 2 ≤ q)
    (hcost : 7*b ≤ 2*m) (hlen : m ≤ a+b+c)
    (hindex : 2*q ≤ m+4) (horigin : q*(a+1)*(a+1) < (m+2)*(m+2)) :
    q < c+1 := by
  by_cases H : q < c+1
  · exact H
  · have hcc : c+1 ≤ q := by omega
    have hn : 0 ≤ a+1 := by omega
    have hs2 := Int.mul_nonneg hn hn
    by_cases hq2 : q=2
    · have hlin : 5*m ≤ 7*(a+1) := by omega
      have h1 := Int.mul_nonneg (show 0 ≤ 7*(a+1)-5*m by omega)
        (show 0 ≤ 7*(a+1)+5*m by omega)
      have h2 := Int.mul_nonneg (show 0 ≤ m-600 by omega) (show 0 ≤ m+404 by omega)
      grind
    · have hq3 : 3 ≤ q := by omega
      by_cases hqsmall : 8*q ≤ m
      · have hlin : 7*(m+2) ≤ 12*(a+1) := by omega
        have h1 := Int.mul_nonneg (show 0 ≤ 12*(a+1)-7*(m+2) by omega)
          (show 0 ≤ 12*(a+1)+7*(m+2) by omega)
        have h2 := Int.mul_nonneg (show 0 ≤ q-3 by omega) hs2
        grind
      · have hq64 : 64 ≤ q := by omega
        have hlin : m+2 ≤ 8*(a+1) := by omega
        have h1 := Int.mul_nonneg (show 0 ≤ 8*(a+1)-(m+2) by omega)
          (show 0 ≤ 8*(a+1)+(m+2) by omega)
        have h2 := Int.mul_nonneg (show 0 ≤ q-64 by omega) hs2
        grind

-- In the small-lift range the fibre credit alone is already too large.
theorem small_lift (m a b c n : Int) (hm : 600 ≤ m) (_ha : 0 ≤ a)
    (hb : 0 ≤ b) (_hc : 0 ≤ c) (hn : 0 ≤ n) (hnm : n ≤ m)
    (hcost : 7*b ≤ 2*m) (hlen : m ≤ a+b+c) (ha2 : a*a ≤ 4*n) :
    m*m+4*m+10 < 2*(c*c+n*c) := by
  have hm0 : 0 ≤ m := by omega
  have hsmall : 14*a ≤ 3*m := by
    by_cases h : 14*a ≤ 3*m
    · exact h
    · have h1 := Int.mul_nonneg (show 0 ≤ 14*a-3*m by omega) (show 0 ≤ 14*a+3*m by omega)
      have h2 := Int.mul_nonneg (show 0 ≤ m-600 by omega) (show 0 ≤ m+500 by omega)
      grind
  have hc2 : m ≤ 2*c := by omega
  have h1 := sq_nonneg (7*c-5*m)
  have h2 := Int.mul_nonneg (show 0 ≤ 7*c+7*a-5*m by omega) hm0
  have h3 := Int.mul_nonneg (show 0 ≤ 2*c-m by omega) hn
  have h4 := sq_nonneg (7*a-40)
  have h5 : 0 ≤ 49*n-140*a+400 := by grind
  have h6 := Int.mul_nonneg h5 hm0
  have h7 := Int.mul_nonneg (show 0 ≤ m-600 by omega) (show 0 ≤ m+4 by omega)
  grind


-- AP branch: the weighted-bin lower bound and origin credit pay F(m).
theorem ap_payment (m a h L : Int) (hm : 44 ≤ m) (_hh : 3 ≤ h)
    (_ha : 0 ≤ a) (ha2 : a+2 ≤ h) (hmh : h ≤ m)
    (horigin : (a+1)*(a+1) < 4*h)
    (hweight : (m-a)*(m-a)+2*h*(m-a) ≤ 4*h*L) :
    m*m+2*m+5 ≤ 4*h*L-4*h+(a+1)*(a+1)+3 := by
  have hk : 1 ≤ h-a-1 := by omega
  have hma : 0 ≤ m-a := by omega
  have hbig : 2*h+1 ≤ (h-a-1)*(m-a) := by
    by_cases hs : h ≤ 15
    · have h1 := Int.mul_nonneg (show 0 ≤ h-a-2 by omega) hma
      grind
    · have hh16 : 16 ≤ h := by omega
      have ha' : 2*(a+1) ≤ h := by
        by_cases H : 2*(a+1) ≤ h
        · exact H
        · have h1 := Int.mul_nonneg (show 0 ≤ 2*(a+1)-h by omega) (show 0 ≤ 2*(a+1)+h by omega)
          have h2 := Int.mul_nonneg (show 0 ≤ h-16 by omega) (show 0 ≤ h by omega)
          grind
      have h1 := Int.mul_nonneg (show 0 ≤ 2*(h-a-1)-h by omega) (show 0 ≤ 2*(m-a) by omega)
      have h2 := Int.mul_nonneg (show 0 ≤ 2*(m-a)-h by omega) (show 0 ≤ h by omega)
      have h3 := Int.mul_nonneg (show 0 ≤ h-16 by omega) (show 0 ≤ h+8 by omega)
      grind
  grind

-- Exact rearrangement of the optimal weighted occupancy with cap 2h.
theorem weight_capacity (h t r n L : Int) (_hh : 0 ≤ h) (hr : 0 ≤ r)
    (hr2 : r ≤ 2*h) (hn : n=2*h*t+r)
    (hL : h*t*(t+1)+r*(t+1) ≤ L) :
    n*n+2*h*n ≤ 4*h*L := by
  have h1 := Int.mul_nonneg hr (show 0 ≤ 2*h-r by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hL (show 0 ≤ 4*h by omega)
  have hid : 4*h*(h*t*(t+1)+r*(t+1))-(n*n+2*h*n)=r*(2*h-r) := by
    subst n
    grind
  omega

#print axioms weight_bound
#print axioms weak_boundary
#print axioms strong_boundary
#print axioms defect_gap
#print axioms large_lift
#print axioms small_lift
#print axioms ap_payment
#print axioms weight_capacity
end EvenBoundary116
