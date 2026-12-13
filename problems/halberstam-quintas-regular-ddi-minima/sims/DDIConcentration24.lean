import Std

namespace DDIConcentration24

-- A balanced connector's smaller side is bounded by the short-profile count.
theorem balanced_min (d r a b z : Nat)
    (hr : 1 <= r) (hd : a+b+z=d) (hz : z<=r-1)
    (hc : a+b+min a b<=d+r+2) : min a b<=2*r+1 := by omega

-- Every connector has a side with at least d-3r neighbors.
theorem heavy_side (d r a b z : Nat)
    (hr : 1<=r) (hd : a+b+z=d) (hz : z<=r-1)
    (hc : min a b<=2*r+1) : d<=max a b+3*r := by omega

-- Two disjoint classes of short side vertices: opposite-heavy incidence
-- gives a large second sphere; no opposite-heavy incidence gives a small one.
theorem short_count (r high low short : Nat)
    (hh : high<=4*r+2) (hl : low<=5*r+1) (hs : short<=high+low) :
    short<=9*r+3 := by omega

theorem no_balanced (d r heavy short : Nat)
    (hd : d>12*r+3) (hh : d<=heavy+3*r)
    (hs : heavy<=short) (hb : short<=9*r+3) : False := by omega

-- A far B non-cross vertex misses at most q B neighbors, because its
-- connector set lies entirely in the q B-heavy connectors.
theorem far_count (q miss reached : Nat)
    (hm : miss<=q) (hf : reached<=miss) : reached<=q := by omega

-- Excluding a root's missing connector budget by an incidence double count.
theorem incidence (r q cols roots cap : Nat)
    (hc : cap<=r+q) (hcols : cols<=r) (hh : roots<=cols*cap) :
    roots<=r*(r+q) := by
  exact Nat.le_trans hh (Nat.mul_le_mul hcols hc)

-- The smaller opposite side q<=r/2 controls both anchor cases.
theorem anchor_low (r q err s : Nat)
    (hq : 2*q<=r) (hs : s<=3*q+err) : 2*s<=3*r+2*err := by omega

theorem anchor_high (r q err s : Nat)
    (hq : 2*q<=r) (hs : s<=q+r+err) : 2*s<=3*r+2*err := by omega

theorem target_cap (r q err cap : Nat)
    (hq : 2*q<=r) (hc : cap<=r+q+err) : 2*cap<=3*r+2*err := by omega

-- Multiply the two exact scalar bounds to obtain the 9/4 mass coefficient.
theorem mass_bound (r e cap s mass : Nat)
    (hc : 2*cap<=3*r+2*e) (hs : 2*s<=3*r+2*e)
    (hm : mass<=cap*s) : 4*mass<=(3*r+2*e)*(3*r+2*e) := by
  have h := Nat.mul_le_mul hc hs
  have hm4 := Nat.mul_le_mul_left 4 hm
  calc
    4*mass <= 4*(cap*s) := hm4
    _ = (2*cap)*(2*s) := by ac_rfl
    _ <= _ := h

#print axioms balanced_min
#print axioms heavy_side
#print axioms short_count
#print axioms no_balanced
#print axioms far_count
#print axioms incidence
#print axioms anchor_low
#print axioms anchor_high
#print axioms target_cap
#print axioms mass_bound
end DDIConcentration24
