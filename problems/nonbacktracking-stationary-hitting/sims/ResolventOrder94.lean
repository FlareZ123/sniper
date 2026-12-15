import Std

/-
For positive spectral values a,b and a nonnegative resolvent shift d, the
symmetrized two-eigenvalue kernel is an exact square. The graph application
and spectral-sum identity are documented in the accompanying research note.
-/

theorem resolvent_pair_kernel (a b d : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 ≤ d) :
    (a - b) / (1 + d * b) - (a - b) / (1 + d * a) =
      d * (a - b) ^ 2 / ((1 + d * a) * (1 + d * b)) := by
  have hda : 0 ≤ d * a := Rat.mul_nonneg hd (Rat.le_of_lt ha)
  have hdb : 0 ≤ d * b := Rat.mul_nonneg hd (Rat.le_of_lt hb)
  have h1 : 0 < 1 + d * a := by
    have h : 1 ≤ 1 + d * a := by
      have z : 1 + 0 ≤ 1 + d * a := (Rat.add_le_add_left (c := (1:Rat))).2 hda
      simpa [Rat.add_zero] using z
    grind
  have h2 : 0 < 1 + d * b := by
    have h : 1 ≤ 1 + d * b := by
      have z : 1 + 0 ≤ 1 + d * b := (Rat.add_le_add_left (c := (1:Rat))).2 hdb
      simpa [Rat.add_zero] using z
    grind
  have h3 : (1 + d * a) * (1 + d * b) ≠ 0 := by
    have hp : 0 < (1 + d * a) * (1 + d * b) := Rat.mul_pos h1 h2
    exact Rat.ne_of_gt hp
  grind

theorem resolvent_pair_kernel_nonneg (a b d w v : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 ≤ d)
    (hw : 0 ≤ w) (hv : 0 ≤ v) :
    0 ≤ d * w * v * a * b * (a - b) ^ 2 /
      ((1 + d * a) * (1 + d * b)) := by
  have h1 : 0 < 1 + d * a := by
    have h : 0 ≤ d * a := Rat.mul_nonneg hd (Rat.le_of_lt ha)
    have z : 1 ≤ 1 + d * a := by
      have q : 1 + 0 ≤ 1 + d * a := (Rat.add_le_add_left (c := (1:Rat))).2 h
      simpa [Rat.add_zero] using q
    grind
  have h2 : 0 < 1 + d * b := by
    have h : 0 ≤ d * b := Rat.mul_nonneg hd (Rat.le_of_lt hb)
    have z : 1 ≤ 1 + d * b := by
      have q : 1 + 0 ≤ 1 + d * b := (Rat.add_le_add_left (c := (1:Rat))).2 h
      simpa [Rat.add_zero] using q
    grind
  have hsq : 0 ≤ (a-b)^2 := by
    rcases Rat.le_total (a := a) (b := b) with hab | hba
    · have h : 0 ≤ b-a := (Rat.le_iff_sub_nonneg a b).mp hab
      have hn : 0 ≤ -(a-b) := by simpa [Rat.neg_sub] using h
      have hp : 0 ≤ (b-a)^2 := Rat.pow_nonneg h
      have heq : (a-b)^2 = (b-a)^2 := by
        rw [← Rat.neg_sub b a]
        grind
      rw [heq]
      exact hp
    · have h : 0 ≤ a-b := (Rat.le_iff_sub_nonneg b a).mp hba
      exact Rat.pow_nonneg h
  have hn : 0 ≤ d * w * v * a * b * (a-b)^2 := by
    have hda : 0 ≤ d := hd
    have hwa : 0 ≤ w := hw
    have hva : 0 ≤ v := hv
    have haa : 0 ≤ a := Rat.le_of_lt ha
    have hbb : 0 ≤ b := Rat.le_of_lt hb
    repeat apply Rat.mul_nonneg <;> try assumption
  have hden : 0 < (1+d*a)*(1+d*b) := Rat.mul_pos h1 h2
  rw [Rat.div_def]
  exact Rat.mul_nonneg hn (Rat.le_of_lt ((Rat.inv_pos).2 hden))

#print axioms resolvent_pair_kernel
#print axioms resolvent_pair_kernel_nonneg
