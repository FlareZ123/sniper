import Std

namespace CantorvalGapAlignment43

/-- The non-overlap condition already holds at q=0.47 and increases thereafter. -/
theorem threshold_margin (q : Rat) (hq : 47/100 ≤ q ∧ q < 1/2) :
    (1-2*q)*(1-q*q) < q*q*q*q := by
  have hq0 : 0 ≤ q := by grind
  have hq1 : 0 ≤ 1-2*q := by grind
  have hq2 := Rat.mul_le_mul_of_nonneg_right hq.1 hq0
  have hq3 := Rat.mul_le_mul_of_nonneg_left hq.1 (show 0 ≤ (47/100:Rat) by grind)
  have hs : (47/100:Rat)*(47/100) ≤ q*q := by grind
  have hss1 := Rat.mul_le_mul_of_nonneg_right hs (Rat.mul_nonneg hq0 hq0)
  have hss2 := Rat.mul_le_mul_of_nonneg_left hs (show 0 ≤ (47/100:Rat)*(47/100) by grind)
  have hu1 := Rat.mul_le_mul_of_nonneg_right (show 1-q*q ≤ 1-(47/100:Rat)*(47/100) by grind) hq1
  have hu2 := Rat.mul_le_mul_of_nonneg_left (show 1-2*q ≤ 6/100 by grind) (show 0 ≤ 1-(47/100:Rat)*(47/100) by grind)
  grind

/-- The top gap lies strictly between q² and q−q²; the midpoint
    witness works through half its right endpoint. -/
theorem midpoint_witness (q a : Rat) (hq : 0 < q ∧ q < 1/2)
    (ha : q*q/2 < a ∧ a ≤ (q-q*q)/2) :
    q*q/2 < a ∧ q*q < q*q/2+a ∧ q*q/2+a < q-q*q := by
  have hs := Rat.mul_lt_mul_of_pos_left hq.2 hq.1
  grind

/-- For the remaining small distances, translate the entire largest gap
    into the first q² copy, strictly below the target distance. -/
theorem small_translated_gap (q a : Rat) (_hq : 47/100 ≤ q ∧ q < 1/2)
    (ha : (q-q*q)/2 < a ∧ a ≤ q*q) :
    0 ≤ q*q-a ∧ q-q*q-a < a ∧ q-q*q-a ≤ q*q := by grind

/-- A scaled copy's largest unfilled gap is strictly shorter than the
    original largest gap. -/
theorem scaled_gap_shorter (q : Rat) (hq : 0 < q ∧ q < 1/2) :
    q*q*(q-2*q*q) < q-2*q*q := by
  have hq2 := Rat.mul_lt_mul_of_pos_left hq.2 hq.1
  have hg : 0 < q-2*q*q := by grind
  have hs : q*q < 1 := by grind
  have h := Rat.mul_lt_mul_of_pos_right hs hg
  grind

/-- The exceptional distance q−q² has a nonempty interval of central
    witnesses whose minus translate lies in the large gap. -/
theorem exceptional_witness (q x : Rat) (hq : 0 < q ∧ q < 1/2)
    (hx : q < x ∧ x < 2*(q-q*q)) :
    q < x ∧ x < 1-q ∧ q*q < x-(q-q*q) ∧ x-(q-q*q) < q-q*q := by
  have hs : 0 ≤ (q-1/2)*(q-1/2) := Rat.mul_nonneg (by grind : 0 ≤ 1/2-q) (by grind : 0 ≤ 1/2-q) |> fun h => by grind
  grind

/-- The plus translate of that interval has length q(1−2q),
    larger than every filled interval in a q² copy. -/
theorem exceptional_interval_length (q : Rat) (hq : 0 < q ∧ q < 1/2) :
    3*(q-q*q)-(2*q-q*q) = q*(1-2*q) ∧
    q*q*(1-2*q) < q*(1-2*q) := by
  have hs : q*q < q := by
    have h := Rat.mul_lt_mul_of_pos_left (show q < 1 by grind) hq.1
    grind
  have h := Rat.mul_lt_mul_of_pos_right hs (show 0 < 1-2*q by grind)
  constructor <;> grind

/-- For q−q²<a≤(1−q²)/2 the entire rightmost fourth-order
    gap in the second block sits strictly inside [a,a+q²]. -/
theorem first_alignment_containment (q a : Rat)
    (hq : 47/100 ≤ q ∧ q < 1/2)
    (ha : q-q*q < a ∧ a ≤ (1-q*q)/2) :
    a < q-q*q*q+q*q*q*q ∧ q-q*q*q*q < a+q*q := by
  have hm := threshold_margin q hq
  have hq0 : 0 ≤ q := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hq0 hq0) (Rat.mul_nonneg hq0 hq0)
  constructor <;> grind

/-- Equality of endpoints with one of the first-copy largest gaps forces
    either the usual paired-block distance or q−q³. -/
theorem first_alignment_candidates (q a : Rat)
    (h : q-q*q*q+q*q*q*q-a=q*q*q*q ∨
      q-q*q*q+q*q*q*q-a=q*q-q*q*q+q*q*q*q) :
    a=q-q*q*q ∨ a=q-q*q := by grind

/-- The next largest gap in the first right copy is contained in the
    translated block at the only remaining candidate a=q−q³. -/
theorem second_alignment_containment (q : Rat) (hq : 47/100 ≤ q ∧ q < 1/2) :
    q-q*q*q < 1-q+q*q*q*q ∧
    1-q+q*q*q-q*q*q*q < q-q*q*q+q*q := by
  have hm := threshold_margin q hq
  have hq0 : 0 ≤ q := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hq0 hq0) hq0
  have hp2 := Rat.mul_nonneg hp hq0
  constructor <;> grind

/-- That gap cannot align with either of the first-copy largest gaps. -/
theorem second_alignment_impossible (q : Rat) (hq : 0 < q ∧ q < 1/2) :
    1-q+q*q*q*q-(q-q*q*q) ≠ q*q*q*q ∧
    1-q+q*q*q*q-(q-q*q*q) ≠ q*q-q*q*q+q*q*q*q := by
  have hq2 := Rat.mul_lt_mul_of_pos_left hq.2 hq.1
  have hq3 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.le_of_lt hq.1) (Rat.le_of_lt hq.1)) (Rat.le_of_lt hq.1)
  have hp := Rat.mul_pos (show 0 < 1-2*q by grind) (show 0 < 1-q*q by grind)
  constructor <;> grind

/-- For larger distances, translating the right largest gap back lands
    inside the second q² copy and strictly before a. -/
theorem large_translated_gap (q a : Rat) (hq : 47/100 ≤ q ∧ q < 1/2)
    (ha : (1-q*q)/2 < a ∧ a ≤ 1/2) :
    q-q*q < 1-q+q*q-a ∧ 1-q*q-a < q ∧ 1-q*q-a < a := by
  have hs : 0 < (1/2-q)*(1/2-q) := Rat.mul_pos (by grind) (by grind)
  have hs2 := Rat.mul_pos (show 0 < (2:Rat) by grind) hs
  have hs3 : 0 < 1/2-2*q+2*q*q := by
    calc
      0 < 2*((1/2-q)*(1/2-q)) := hs2
      _ = 1/2-2*q+2*q*q := by grind
  have hq2 := Rat.mul_le_mul_of_nonneg_right hq.1 (show 0 ≤ q by grind)
  have hq3 := Rat.mul_le_mul_of_nonneg_left hq.1 (show 0 ≤ (47/100:Rat) by grind)
  constructor
  · apply (Rat.lt_iff_sub_pos _ _).mpr
    have heq : (1-q+q*q-a)-(q-q*q) = (1/2-2*q+2*q*q)+(1/2-a) := by grind
    rw [heq]
    have hn : 0 ≤ 1/2-a := by grind
    grind
  · constructor <;> grind

#print axioms threshold_margin
#print axioms midpoint_witness
#print axioms small_translated_gap
#print axioms scaled_gap_shorter
#print axioms exceptional_witness
#print axioms exceptional_interval_length
#print axioms first_alignment_containment
#print axioms first_alignment_candidates
#print axioms second_alignment_containment
#print axioms second_alignment_impossible
#print axioms large_translated_gap

end CantorvalGapAlignment43
