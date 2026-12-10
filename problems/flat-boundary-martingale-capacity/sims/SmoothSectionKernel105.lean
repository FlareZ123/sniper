import Std
open Lean.Grind Std
namespace SmoothSectionKernel105
set_option maxHeartbeats 1500000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Ordered-field formulation, so the same exact inequalities apply over Q or R.
noncomputable def cut (q : R) : R := by
  classical
  exact if 1-8*q <= 0 then 0 else 1-8*q

theorem cutoff_range (q : R) (hq : 0 <= q) :
    0 <= cut q ∧ cut q <= 1 := by
  unfold cut
  split <;> grind

theorem cutoff_lipschitz (q q' s : R) (hs : 0 <= s)
    (hlo : q-s <= q') (hhi : q' <= q+s) :
    cut q-8*s <= cut q' ∧ cut q' <= cut q+8*s := by
  unfold cut
  split <;> split <;> grind

-- Transfer of a gauge bound through a (1 +/- 8s) section comparison.
-- q is the old gauge of v, u the old gauge of the shifted v, q' the new gauge.
theorem moving_gauge_bound (q u q' s : R)
    (hs : 0 <= s) (hsmall : s <= 1/64)
    (hq : 0 <= q) (hsupp : q <= 1/8)
    (hshiftlo : q-2*s <= u) (hshifthi : u <= q+2*s)
    (hnewlo : u <= (1+8*s)*q') (hnewhi : (1-8*s)*q' <= u) :
    q-4*s <= q' ∧ q' <= q+4*s := by
  have h8 : 0 <= 8*s := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_left hsupp h8
  have hsmallprod := OrderedRing.mul_le_mul_of_nonneg_left hsmall (show 0 <= 32*s by grind)
  have hsquare : 0 <= s*s := OrderedRing.mul_nonneg hs hs
  have hpos : 0 < 1-8*s := by grind
  have hpos' : 0 < 1+8*s := by grind
  constructor
  · by_cases hn : q-4*s <= q'
    · exact hn
    · have hlt : q' < q-4*s := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt hpos'
      grind
  · by_cases hn : q' <= q+4*s
    · exact hn
    · have hlt : q+4*s < q' := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt hpos
      grind

-- The same argument for changing the section center itself (smaller distortion).
theorem moving_center_bound (q u q' s : R)
    (hs : 0 <= s) (hsmall : s <= 1/64)
    (hq : 0 <= q) (hsupp : q <= 1/8)
    (hshiftlo : q-s <= u) (hshifthi : u <= q+s)
    (hnewlo : u <= (1+4*s)*q') (hnewhi : (1-4*s)*q' <= u) :
    q-2*s <= q' ∧ q' <= q+2*s := by
  have h4 : 0 <= 4*s := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_left hsupp h4
  have hsmallprod := OrderedRing.mul_le_mul_of_nonneg_left hsmall (show 0 <= 8*s by grind)
  have hsquare : 0 <= s*s := OrderedRing.mul_nonneg hs hs
  have hpos : 0 < 1-4*s := by grind
  have hpos' : 0 < 1+4*s := by grind
  constructor
  · by_cases hn : q-2*s <= q'
    · exact hn
    · have hlt : q' < q-2*s := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt hpos'
      grind
  · by_cases hn : q' <= q+2*s
    · exact hn
    · have hlt : q+2*s < q' := by grind
      have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt hpos
      grind

-- Product of two [0,1] cutoffs: coordinate errors add, not multiply.
theorem product_lipschitz (a b a' b' e f : R)
    (ha : 0 <= a) (ha1 : a <= 1) (hb : 0 <= b) (hb1 : b <= 1)
    (ha' : 0 <= a') (ha1' : a' <= 1) (hb' : 0 <= b') (hb1' : b' <= 1)
    (he : 0 <= e) (hf : 0 <= f)
    (hal : a-e <= a') (hah : a' <= a+e)
    (hbl : b-f <= b') (hbh : b' <= b+f) :
    a*b-(e+f) <= a'*b' ∧ a'*b' <= a*b+(e+f) := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hal hb'
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hah hb'
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hbl ha
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left hbh ha
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left hb1' he
  have h6 := OrderedRing.mul_le_mul_of_nonneg_right ha1 hf
  grind

-- The numerator of the two-sided section kernel when moving y.
theorem two_cutoff_bound (q r q' r' s : R)
    (hq : 0 <= q) (hr : 0 <= r) (hq' : 0 <= q') (hr' : 0 <= r')
    (hs : 0 <= s)
    (hql : q-s <= q') (hqh : q' <= q+s)
    (hrl : r-4*s <= r') (hrh : r' <= r+4*s) :
    cut q*cut r-40*s <= cut q'*cut r' ∧
      cut q'*cut r' <= cut q*cut r+40*s := by
  have Q := cutoff_range q hq
  have Rr := cutoff_range r hr
  have Q' := cutoff_range q' hq'
  have Rr' := cutoff_range r' hr'
  have e := cutoff_lipschitz q q' s hs hql hqh
  have f := cutoff_lipschitz r r' (4*s) (by grind) hrl hrh
  have h := product_lipschitz (cut q) (cut r) (cut q') (cut r') (8*s) (32*s)
    Q.1 Q.2 Rr.1 Rr.2 Q'.1 Q'.2 Rr'.1 Rr'.2 (by grind) (by grind)
    e.1 e.2 (by grind) (by grind)
  grind

-- Lower bound in the mutual 1/32 core, including the 1/28 reverse gauge.
theorem mutual_core_lower (q r : R) (hq : 0 <= q) (hr : 0 <= r)
    (h1 : q <= 1/32) (h2 : r <= 1/28) : 1/2 <= cut q*cut r := by
  have qpos : 0 < 1-8*q := by grind
  have rpos : 0 < 1-8*r := by grind
  have qlo : 3/4 <= cut q := by unfold cut; split <;> grind
  have rlo : 5/7 <= cut r := by unfold cut; split <;> grind
  have rnn : 0 <= cut r := (cutoff_range r hr).1
  have hmul := OrderedRing.mul_le_mul_of_nonneg_right qlo rnn
  have hmul' := OrderedRing.mul_le_mul_of_nonneg_left rlo (show 0 <= (3:R)/4 by grind)
  grind

-- Normalization by varying max-volume denominators. A relative denominator
-- error h and numerator error e give at most (e+2h)/D pointwise error.
theorem normalized_kernel_bound (A B D D' e h : R)
    (ha : 0 <= A) (ha1 : A <= 1) (hb : 0 <= B) (hb1 : B <= 1)
    (hd : 0 < D) (hd' : 0 < D') (he : 0 <= e)
    (hh : 0 <= h) (hhsmall : h <= 1/2)
    (hel : A-e <= B) (heh : B <= A+e)
    (hdl : (1-h)*D <= D') (hdh : D' <= (1+h)*D) :
    A/D-(e+2*h)/D <= B/D' ∧ B/D' <= A/D+(e+2*h)/D := by
  have hd0 : D ≠ 0 := by grind
  have hd0' : D' ≠ 0 := by grind
  have invd : 0 < D⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hd
  have invd' : 0 < D'⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hd'
  have hdinv := OrderedRing.mul_le_mul_of_nonneg_right hdl (show 0 <= D'⁻¹ by grind)
  have hdinv' := OrderedRing.mul_le_mul_of_nonneg_right hdh (show 0 <= D'⁻¹ by grind)
  have hd1 : (1-h)*D*D'⁻¹ <= 1 := by grind
  have hd2 : 1 <= (1+h)*D*D'⁻¹ := by grind
  have h1 : D*D'⁻¹ <= 2 := by
    have hm := OrderedRing.mul_le_mul_of_nonneg_right (show (1:R)/2 <= 1-h by grind)
      (OrderedRing.mul_nonneg (show 0 <= D by grind) (show 0 <= D'⁻¹ by grind))
    grind
  have h2 : D*D'⁻¹-1 <= 2*h := by
    have hm := OrderedRing.mul_le_mul_of_nonneg_left h1 hh
    grind
  have h3 : 1-D*D'⁻¹ <= 2*h := by
    have hm := OrderedRing.mul_le_mul_of_nonneg_left h1 hh
    grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 hb
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left h3 hb
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left hb1 (show 0 <= 2*h by grind)
  have hh1 : A-(e+2*h) <= B*D*D'⁻¹ := by grind
  have hh2 : B*D*D'⁻¹ <= A+(e+2*h) := by grind
  have h7 := OrderedRing.mul_le_mul_of_nonneg_right hh1 (show 0 <= D⁻¹ by grind)
  have h8 := OrderedRing.mul_le_mul_of_nonneg_right hh2 (show 0 <= D⁻¹ by grind)
  grind

#print axioms cutoff_range
#print axioms cutoff_lipschitz
#print axioms moving_gauge_bound
#print axioms moving_center_bound
#print axioms product_lipschitz
#print axioms two_cutoff_bound
#print axioms mutual_core_lower
#print axioms normalized_kernel_bound
end SmoothSectionKernel105
