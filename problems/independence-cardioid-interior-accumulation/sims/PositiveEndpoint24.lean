import Std
set_option warningAsError true
open Lean.Grind
namespace PositiveEndpoint24
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- If H=cos(gamma/2) with 0<gamma<pi, then H^2<H.
theorem square_lt_self (H : F) (h0 : 0 < H) (h1 : H < 1) : H*H < H := by
  have hp := OrderedRing.mul_pos h0 (show 0 < 1-H by grind)
  grind

-- The endpoint cosine-product bound contradicts L=4.
-- D=cos((x-B)/2)*cos((y-B)/2), X=sin A, Y=sin gamma.
-- Root coefficient inequalities give L*D^2<=H^4.
theorem positive_endpoint_exclusion (L D H X Y : F)
    (hH0 : 0 < H) (hH1 : H < 1) (hX : H ≤ X) (hY : 0 ≤ Y)
    (hD : X+Y ≤ 2*D) (hroot : L*D*D ≤ H*H*H*H) : L < 4 := by
  have hh : H*H < H := square_lt_self H hH0 hH1
  have hd : 0 < D := by grind
  have h2 : H*H < 2*D := by grind
  have hH2 : 0 < H*H := OrderedRing.mul_pos hH0 hH0
  have h3 : 0 < (2*D-H*H)*(2*D+H*H) := OrderedRing.mul_pos (by grind) (by grind)
  have he : H*H*H*H < 4*D*D := by grind
  by_cases hn : L < 4
  · exact hn
  · have hD2 : 0 ≤ D*D := OrderedRing.mul_nonneg (by grind) (by grind)
    have hp : (4:F)*(D*D) ≤ L*(D*D) := OrderedRing.mul_le_mul_of_nonneg_right (by grind) hD2
    grind

-- Cross-multiplication of the independent root bounds; no division is used.
theorem root_product (r s U V H : F)
    (_hr : 0 ≤ r) (hs : 0 ≤ s) (_hU : 0 ≤ U) (hV : 0 ≤ V)
    (hH : 0 ≤ H) (ha : r*U*U ≤ H*H) (hb : s*V*V ≤ H*H) :
    (r*s)*(U*V)*(U*V) ≤ H*H*H*H := by
  have hb0 : 0 ≤ s*V*V := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hs hV) hV
  have hH2 : 0 ≤ H*H := OrderedRing.mul_nonneg hH hH
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha hb0
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hb hH2
  grind

-- A useful quantitative form: if H<=h<1, then L<=4*h^2.
-- D>=H/2 is already enough.
theorem quantitative_endpoint_bound (L D H h : F)
    (hL : 0 ≤ L) (hH : 0 < H) (hHh : H ≤ h)
    (hD : H ≤ 2*D) (hroot : L*D*D ≤ H*H*H*H) : L ≤ 4*h*h := by
  have hd : 0 < D := by grind
  have h1 : 0 ≤ (2*D-H)*(2*D+H) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h2 : H*H ≤ 4*D*D := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h2 hL
  have hh : 0 ≤ (h-H)*(h+H) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h4 : H*H ≤ h*h := by grind
  have hH2 : 0 < H*H := OrderedRing.mul_pos hH hH
  have h5 := OrderedRing.mul_le_mul_of_nonneg_right h4 (show 0 ≤ H*H by grind)
  by_cases hn : L ≤ 4*h*h
  · exact hn
  · have hz : 0 < (L-4*h*h)*(H*H) := OrderedRing.mul_pos (by grind) hH2
    grind

#print axioms square_lt_self
#print axioms positive_endpoint_exclusion
#print axioms root_product
#print axioms quantitative_endpoint_bound
end PositiveEndpoint24
