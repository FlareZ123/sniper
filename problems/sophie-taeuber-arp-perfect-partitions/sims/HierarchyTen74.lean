import Std

namespace HierarchyTen74

-- Saturation of the interior/outer adjacency ledger for ten children.
theorem saturated_core (h q b eII eBI eBB k : Nat)
    (hh : 1 <= h) (ht : 3 <= h+q) (hk : k=h+q+b) (h10 : k<=10)
    (hpl : eII+6<=3*(h+q)) (hdeg : 6*h+5*q<=2*eII+eBI)
    (hbd : 2*eBB+eBI+6<=4*b+q) (hcycle : b<=eBB) :
    h=1 ∧ k=10 ∧ b+q=9 ∧ eII+6=3*(h+q) ∧
      eBB=b ∧ eBI+6=2*b+q := by omega

theorem saturated_core_three (h q t b : Nat)
    (hh : h=1) (ht : t=h+q) (ht3 : 3<=t) (hq : q<=3)
    (hb : b+q=9) (hdegree : q=3 → 6<=t-1) :
    t=3 ∧ q=2 ∧ b=7 := by omega

theorem two_hex_saturation (h q b eII eBI eBB k : Nat)
    (hh : 2<=h) (ht : h+q=2) (hk : k=h+q+b) (h10 : k<=10)
    (hpl : eII<=1) (hdeg : 6*h+5*q<=2*eII+eBI)
    (hbd : 2*eBB+eBI+6<=4*b+q) (hcycle : b<=eBB) :
    h=2 ∧ q=0 ∧ b=8 ∧ eII=1 ∧ eBI=10 ∧ eBB=8 := by omega

theorem mixed_two_core_cases (eII eBI eBB : Nat)
    (hpl : eII<=1) (hdeg : 11<=2*eII+eBI)
    (hbd : 2*eBB+eBI+6<=33) (hcycle : 8<=eBB)
    (he : eII+eBI+eBB=19) (hadj : 1<=eII) :
    (eII=1 ∧ eBI=9 ∧ eBB=9) ∨ (eII=1 ∧ eBI=10 ∧ eBB=8) := by omega

-- Exactly two large directions may be opposite; the determinant contribution
-- of their pair is zero. This lemma is the remaining product bound.
theorem thin_pair_product (x y z : Rat) (hx : 32<=x)
    (hy : 0<=y) (hxy : y*x<=4) (hxz : (z-x)*x<=2) :
    y*z<=5 := by
  have hy1 := Rat.mul_le_mul_of_nonneg_left hx hy
  have hy2 : y<=1/8 := by grind
  have hz1 : z-x<=1/16 := by
    by_cases h : z-x<=1/16
    · exact h
    · have hp : 0<=z-x := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hx hp
      grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hz1 hy
  have h2 := Rat.mul_le_mul_of_nonneg_right hy2 (show 0<=(1:Rat)/16 by grind)
  grind

-- The two-core closure with four decreasing outer lengths and a short end.
theorem short_end_bounds (l0 l1 l2 l3 l4 l5 : Rat)
    (hl0 : 0<=l0) (hl1 : 0<=l1) (hl2 : 0<=l2) (hl3 : 0<=l3)
    (hl4 : 0<=l4) (hl5 : 0<=l5)
    (h12 : l2<l1) (h23 : l3<l2) (h34 : l4<l3)
    (h5 : l5<=1) (hc1 : l1+l2=l4+l5) (hc2 : l0+l1=l3+l4) :
    l0<=2 ∧ l1<=1 ∧ l2<=1 ∧ l3<=1 ∧ l4<=1 := by grind

-- Three-core large-side argument: the second outer side being long forces
-- the opposite-direction side l5 to be at least half as long.
theorem large_fifth (l0 l1 l2 l3 l4 l5 u : Rat)
    (h0 : 0<l0) (h1 : 0<l1) (h2 : 2<=l2)
    (h3 : l3<l2) (h4 : l4<l3)
    (hu : 0<=u) (hprod : l0*u<=1) (hstart : l2<l1+u)
    (hc1 : l1+l2=l4+l5) (hc2 : l0+l1=l3+l4) : l2/2<=l5 := by
  by_cases hn : l2/2<=l5
  · exact hn
  · have hl5 := Rat.not_le.mp hn
    have h1' : l1<l2/2 := by grind
    have hu' : l2/2<u := by grind
    have hu1 : 1<u := by grind
    have hl0' : l0<1 := by
      by_cases hn' : l0<1
      · exact hn'
      · have hge := Rat.not_lt.mp hn'
        have hm := Rat.mul_le_mul_of_nonneg_right hge hu
        grind
    grind

theorem bounded_gap (l d e f : Rat)
    (hl : 0<l) (hd : 0<=d) (hprod : l*d<=9)
    (hgap : d<=l+e+f) (hs : e+f<=1) : d<=4 := by
  by_cases h : l<=3
  · grind
  · have hlt : 3<l := Rat.not_le.mp h
    have hm := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hlt) hd
    grind

theorem short_cap (l d e f : Rat)
    (hl : l<=1) (he : 0<=e) (hf : 0<=f) (hl0 : 0<=l)
    (hs : e+f<=1/10) (hd : d<=(l+e+f)*(l+e+f)) : d<4/3 := by
  have hx : 0<=l+e+f := by grind
  have hy : l+e+f<=11/10 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hy hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hy (show 0<=(11:Rat)/10 by grind)
  grind

theorem cap_strip (d t L K : Rat) (hK : K<=2*d*L)
    (hd : 0<=d) (hd' : d<=1/100) (hL : 0<=L) (hL' : L<=3) : K<2/3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hd' hL
  have h2 := Rat.mul_le_mul_of_nonneg_left hL' (show 0<=(1:Rat)/100 by grind)
  grind

theorem corner_rectangle (d e K : Rat) (hd : 0<=d) (he : 0<=e)
    (hd4 : d<=4) (he' : e<=3/50) (hK : K<=2*d*e) : K<2/3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hd4 he
  have h2 := Rat.mul_le_mul_of_nonneg_left he' (show 0<=(4:Rat) by decide)
  grind

theorem flat_extension_bound (l u : Rat)
    (hl : 0<l) (hu : 0<=u) (hprod : l*u<=1) (hrel : l<1+u) : l<2 := by
  by_cases hn : l<2
  · exact hn
  · have hl2 := Rat.not_lt.mp hn
    have hm := Rat.mul_le_mul_of_nonneg_right hl2 hu
    grind

-- Components after removing charged nodes and producers with internal pentagons.
theorem hierarchy_bound (r N J Bad C U L : Nat)
    (hJ : J<=2*L) (hBad : Bad<=J) (hC : C<=1+10*(J+Bad))
    (hU : U<=60000010*C) (hN : N=J+Bad+U) (hr : r<=9*N+1) :
    r<=22000000000*(L+1) := by omega

end HierarchyTen74
#print axioms HierarchyTen74.saturated_core
#print axioms HierarchyTen74.saturated_core_three
#print axioms HierarchyTen74.two_hex_saturation
#print axioms HierarchyTen74.mixed_two_core_cases
#print axioms HierarchyTen74.thin_pair_product
#print axioms HierarchyTen74.short_end_bounds
#print axioms HierarchyTen74.large_fifth
#print axioms HierarchyTen74.bounded_gap
#print axioms HierarchyTen74.short_cap
#print axioms HierarchyTen74.cap_strip
#print axioms HierarchyTen74.corner_rectangle
#print axioms HierarchyTen74.flat_extension_bound
#print axioms HierarchyTen74.hierarchy_bound
