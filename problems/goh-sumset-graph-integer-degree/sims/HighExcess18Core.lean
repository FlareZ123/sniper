import Std
import Lean

namespace HighExcess18

-- All quantities below are normalized by the ambient order. This theorem
-- excludes a rational relaxation of the high-excess integer problem.
structure Box where
  b : Rat
  B : Rat
  c : Rat
  C : Rat
  s : Rat
  S : Rat
  deriving Repr

def inside (R : Box) (x y z : Rat) : Prop :=
  R.b ≤ x ∧ x ≤ R.B ∧ R.c ≤ y ∧ y ≤ R.C ∧ R.s ≤ z ∧ z ≤ R.S

def admissible (x y z t L : Rat) : Prop :=
  0 ≤ t ∧ 0 ≤ y ∧
  2*x+y-1/90 ≤ z ∧
  t ≤ y ∧ t ≤ 1-z ∧ t ≤ z-2*x+1/90 ∧
  z ≤ 18*x*t ∧
  y ≤ max (z-3*x+2/90) (z-2*x-t+2/90) ∧
  y ≤ L ∧ min (1/2) (2*y-1/23) ≤ L ∧
  max 0 (L-1/90)*max 0 (2*t+z-1) ≤ y*y

def T (R : Box) : Rat := R.s / (18*R.B)
def lowDiff (R : Box) : Rat := max R.c (min (1/2) (2*R.c-1/23))
def close (R : Box) : Bool :=
  decide (R.S < 2*R.b+R.c-1/90 ∨
    min R.C (min (1-R.s) (R.S-2*R.b+1/90)) < T R ∨
    max (R.S-3*R.b+2/90) (R.S-2*R.b-T R+2/90) < R.c ∨
    R.C*R.C < max 0 (lowDiff R-1/90)*max 0 (2*T R+R.s-1))

private theorem tLower (R : Box) (x y z t L : Rat)
    (hB : 0 < R.B) (h : inside R x y z) (ha : admissible x y z t L) :
    T R ≤ t := by
  obtain ⟨hb,hB',hc,hC,hs,hS⟩ := h
  obtain ⟨ht0,hy0,hK,hty,htu,hts,hr,hex,hLy,hLm,hd⟩ := ha
  have hm := Rat.mul_le_mul_of_nonneg_right hB' ht0
  have hm' : R.s ≤ t*(18*R.B) := by grind
  unfold T
  have hpos : 0 < 18*R.B := by grind
  -- A strict reverse inequality would contradict the ratio.
  apply Rat.not_lt.mp
  intro hlt
  have hlt' := (Rat.lt_div_iff hpos).mp hlt
  grind

private theorem close_sound (R : Box) (x y z t L : Rat)
    (hB : 0 < R.B) (h : inside R x y z) (ha : admissible x y z t L) :
    close R = false := by
  have hT := tLower R x y z t L hB h ha
  obtain ⟨hb,hB',hc,hC,hs,hS⟩ := h
  obtain ⟨ht0,hy0,hK,hty,htu,hts,hr,hex,hLy,hLm,hd⟩ := ha
  have hC2 : 0 ≤ R.C := by grind
  have hsq1 := Rat.mul_le_mul_of_nonneg_left hC hy0
  have hsq2 := Rat.mul_le_mul_of_nonneg_right hC hC2
  have hL : lowDiff R ≤ L := by
    unfold lowDiff
    rw [Rat.max_def, Rat.min_def] at *
    split <;> split <;> split at hLm <;> grind
  have hleft : max 0 (lowDiff R-1/90) ≤ max 0 (L-1/90) := by
    rw [Rat.max_def,Rat.max_def]
    split <;> split <;> grind
  have hright : max 0 (2*T R+R.s-1) ≤ max 0 (2*t+z-1) := by
    rw [Rat.max_def,Rat.max_def]
    split <;> split <;> grind
  have hleft0 : 0 ≤ max 0 (lowDiff R-1/90) := by
    rw [Rat.max_def]; split <;> grind
  have hright0 : 0 ≤ max 0 (2*t+z-1) := by
    rw [Rat.max_def]; split <;> grind
  have hprod1 := Rat.mul_le_mul_of_nonneg_left hright hleft0
  have hprod2 := Rat.mul_le_mul_of_nonneg_right hleft hright0
  unfold close
  apply decide_eq_false
  intro hbad
  rcases hbad with hbad | hbad | hbad | hbad
  · grind
  · rw [Rat.min_def,Rat.min_def] at hbad
    split at hbad <;> split at hbad <;> grind
  · rw [Rat.max_def] at hbad hex
    split at hbad <;> split at hex <;> grind
  · grind

-- A certificate is a tree of closed boxes, each pruned by close_sound.
def Excluded (R : Box) : Prop :=
  ∀ x y z t L : Rat, inside R x y z → admissible x y z t L → False

theorem leaf (R : Box) (hB : 0 < R.B) (hc : close R = true) : Excluded R := by
  intro x y z t L h ha
  have h' := close_sound R x y z t L hB h ha
  rw [hc] at h'
  contradiction

theorem joinB (R : Box) (m : Rat)
    (hl : Excluded {R with B := m}) (hr : Excluded {R with b := m}) : Excluded R := by
  intro x y z t L h ha
  by_cases hm : x ≤ m
  · apply hl x y z t L _ ha
    unfold inside at *
    grind
  · apply hr x y z t L _ ha
    unfold inside at *
    grind

theorem joinC (R : Box) (m : Rat)
    (hl : Excluded {R with C := m}) (hr : Excluded {R with c := m}) : Excluded R := by
  intro x y z t L h ha
  by_cases hm : y ≤ m
  · apply hl x y z t L _ ha
    unfold inside at *
    grind
  · apply hr x y z t L _ ha
    unfold inside at *
    grind

theorem joinS (R : Box) (m : Rat)
    (hl : Excluded {R with S := m}) (hr : Excluded {R with s := m}) : Excluded R := by
  intro x y z t L h ha
  by_cases hm : z ≤ m
  · apply hl x y z t L _ ha
    unfold inside at *
    grind
  · apply hr x y z t L _ ha
    unfold inside at *
    grind

end HighExcess18
