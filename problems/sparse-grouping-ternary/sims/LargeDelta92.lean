import Std

/-! Scalar arithmetic in the large-delta near-one extension. The geometric
cover and the logarithmic variance extraction are proved in the manuscript. -/
namespace LargeDelta92

/-- Relative mass of two equal windows after chaining two half overlaps. -/
theorem overlap_ratio (a : Rat) (ha : 0≤a) (hb : a≤1/512) :
    (1+4*a)^2≤(1+20*a)*(1-4*a)^2 := by
  have h1 : 0≤a*a := Rat.mul_nonneg ha ha
  have h2 : a*a≤a/512 := by
    have H := Rat.mul_le_mul_of_nonneg_left hb ha
    grind
  have h3 : 0≤a*a*a := Rat.mul_nonneg h1 ha
  grind

/-- Approximate mean transport from an arbitrary length to a dyadic window. -/
theorem mean_transport (a : Rat) (ha : 0≤a) (hb : a≤1/512) :
    1+36*a≤(1+64*a)*(1-24*a) := by
  have H := Rat.mul_le_mul_of_nonneg_left hb ha
  grind

/-- If beta^2>=256 eta, global light entries remain light in the selected window. -/
theorem light_threshold (a b : Rat) (ha : 0≤a) (hb : 0≤b) (hb1 : b≤1)
    (H : 256*a≤b*b) : (1-b)*(1+64*a)≤1-b/2 := by
  have H1 := Rat.mul_le_mul_of_nonneg_left hb1 hb
  have H2 : 0≤a*b := Rat.mul_nonneg ha hb
  grind

/-- At the two m-level leaves of a coarse block with sufficient density,
all retained heavy leaves are above the light threshold. -/
theorem leaf_threshold (a b : Rat) (ha : 0≤a) (hb : 0≤b) (hb1 : b≤1)
    (H : 256*a≤b*b) : (1-a)^2*(1-b/4)≥1-b/2 := by
  have H1 := Rat.mul_le_mul_of_nonneg_left hb1 hb
  have H2 : 0≤a*a := Rat.mul_nonneg ha ha
  have H3 : 0≤a*b := Rat.mul_nonneg ha hb
  have H4 := Rat.mul_le_mul_of_nonneg_left hb1 H2
  grind

/-- The selected window has at least beta/4 light entries; good blocks
lose at most 2 eta of their leaves. -/
theorem low_block_fraction (a b p : Rat) (_ha : 0≤a) (hb : 0≤b) (hb1 : b≤1)
    (H : 256*a≤b*b) (Hcount : b/4≤p+2*a) : b/8≤p := by
  have H1 := Rat.mul_le_mul_of_nonneg_left hb1 hb
  grind

/-- Variance contribution of a beta/8 fraction of blocks with deficit beta/4. -/
theorem variance_deficit (b p v : Rat) (hb : 0≤b) (hp : b/8≤p)
    (hv : p*(b/4)^2≤v) : b^3/128≤v := by
  have hb4 : 0≤b/4 := by grind
  have hsq : 0≤(b/4)^2 := by
    simpa [Rat.pow_succ] using Rat.mul_nonneg hb4 hb4
  have H := Rat.mul_le_mul_of_nonneg_right hp hsq
  grind

#print axioms overlap_ratio
#print axioms mean_transport
#print axioms light_threshold
#print axioms leaf_threshold
#print axioms low_block_fraction
#print axioms variance_deficit
end LargeDelta92
