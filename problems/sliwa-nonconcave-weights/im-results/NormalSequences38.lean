import Std

namespace NormalSequences38

-- Two-size gluing estimate over exact rational masses.
theorem glue_small (w u phi delta : Rat)
    (hp : 1 ≤ phi) (hd : 0 ≤ delta)
    (hw : w ≤ (1-delta)*phi) (hu : u ≤ delta/2) :
    w + u ≤ (1-delta/2)*phi := by
  have h := Rat.mul_le_mul_of_nonneg_left hp (show 0 ≤ delta/2 by grind)
  grind

theorem glue_large (w u phi eps : Rat)
    (hw : w ≤ eps*phi) (hu : u ≤ (1-2*eps)*phi) :
    w+u ≤ (1-eps)*phi := by
  grind

-- Two-range prefix proof for record-low slopes.
theorem record_small (S a m M delta phi : Rat)
    (ha : 0 ≤ a) (hm : m ≤ M)
    (hmargin : S+delta ≤ phi) (hsmall : a*M < delta) :
    S + a*m < phi := by
  have h := Rat.mul_le_mul_of_nonneg_left hm ha
  grind

theorem record_large (S a m phi eps : Rat)
    (hS : S < eps*phi) (ha : a*m ≤ (1-2*eps)*phi)
    (he : 0 ≤ eps) (hp : 0 ≤ phi) : S+a*m < phi := by
  have h := Rat.mul_nonneg he hp
  grind

theorem record_contact (L N eta : Rat)
    (he : 0 ≤ 1-2*eta)
    (hL : L ≤ eta*N) : (N-L)*(1-2*eta) ≥ (1-eta)*(1-2*eta)*N := by
  have h : (1-eta)*N ≤ N-L := by grind
  have h' := Rat.mul_le_mul_of_nonneg_right h he
  grind

-- Finite weighted cover double counting in exact integer scale.
def sumOn (xs : List Nat) (w : Nat → Nat) : Nat := (xs.map w).sum

theorem sumOn_mono (xs : List Nat) (f g : Nat → Nat)
    (h : ∀ i, i ∈ xs → f i ≤ g i) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp [sumOn] at ht ⊢
    omega

theorem sumOn_add (xs : List Nat) (f g : Nat → Nat) :
    sumOn xs (fun i => f i + g i) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp [sumOn] at ih ⊢
    omega

theorem sumOn_const_mul (xs : List Nat) (w : Nat → Nat) (r : Nat) :
    sumOn xs (fun i => r*w i) = r*sumOn xs w := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih => simp [sumOn, Nat.mul_add] at ih ⊢; omega

-- Incidence rows are functions into Nat (0/1 rows are the intended case).
def colCount (rows : List (Nat → Nat)) (i : Nat) : Nat := (rows.map (fun r => r i)).sum

def rowMass (xs : List Nat) (w : Nat → Nat) (r : Nat → Nat) : Nat :=
  sumOn xs (fun i => r i*w i)

theorem sumOn_zero (xs : List Nat) : sumOn xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumOn] at ih ⊢; exact ih

theorem row_col_mass (xs : List Nat) (w : Nat → Nat) (rows : List (Nat → Nat)) :
    (rows.map (rowMass xs w)).sum = sumOn xs (fun i => colCount rows i*w i) := by
  induction rows with
  | nil => simp [colCount, sumOn_zero]
  | cons r rs ih =>
    simp only [List.map_cons, List.sum_cons, ih, colCount, Nat.add_mul]
    rw [sumOn_add]
    rfl

theorem bounded_row_mass (xs : List Nat) (w : Nat → Nat)
    (rows : List (Nat → Nat)) (scale : Nat)
    (h : ∀ r, r ∈ rows → rowMass xs w r ≤ scale) :
    (rows.map (rowMass xs w)).sum ≤ rows.length * scale := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem integer_multicover (xs : List Nat) (w demand : Nat → Nat)
    (rows : List (Nat → Nat)) (scale : Nat)
    (hcover : ∀ i, i ∈ xs → demand i ≤ colCount rows i)
    (hrows : ∀ r, r ∈ rows → rowMass xs w r ≤ scale) :
    sumOn xs (fun i => demand i * w i) ≤ rows.length * scale := by
  have h1 := sumOn_mono xs (fun i => demand i*w i) (fun i => colCount rows i*w i)
    (fun i hi => Nat.mul_le_mul_right (w i) (hcover i hi))
  rw [← row_col_mass] at h1
  exact Nat.le_trans h1 (bounded_row_mass xs w rows scale hrows)

-- Full finite block inequality: each block lists points, required
-- multiplicity, and guaranteed integer-scaled block mass.
structure Block where
  pts : List Nat
  mult : Nat
  lowerMass : Nat

def allPts (bs : List Block) : List Nat := bs.flatMap Block.pts

def requiredMass (bs : List Block) : Nat :=
  (bs.map (fun b => b.mult*b.lowerMass)).sum

theorem sumOn_append (xs ys : List Nat) (w : Nat → Nat) :
    sumOn (xs++ys) w = sumOn xs w + sumOn ys w := by
  simp [sumOn, List.sum_append]

theorem block_cover_lower (bs : List Block) (w : Nat → Nat)
    (rows : List (Nat → Nat))
    (hc : ∀ b, b ∈ bs → ∀ i, i ∈ b.pts → b.mult ≤ colCount rows i)
    (hm : ∀ b, b ∈ bs → b.lowerMass ≤ sumOn b.pts w) :
    requiredMass bs ≤ sumOn (allPts bs) (fun i => colCount rows i*w i) := by
  induction bs with
  | nil => simp [requiredMass, allPts, sumOn]
  | cons b bs ih =>
    have hb := hm b (by simp)
    have h1 := Nat.mul_le_mul_left b.mult hb
    have h2 := sumOn_mono b.pts (fun i => b.mult*w i) (fun i => colCount rows i*w i)
      (fun i hi => Nat.mul_le_mul_right (w i) (hc b (by simp) i hi))
    rw [sumOn_const_mul] at h2
    have h3 := ih (fun b hb => hc b (by simp [hb])) (fun b hb => hm b (by simp [hb]))
    simp [requiredMass, allPts, sumOn_append] at h3 ⊢
    omega

theorem integer_multicover_blocks (bs : List Block) (w : Nat → Nat)
    (rows : List (Nat → Nat)) (scale : Nat)
    (hc : ∀ b, b ∈ bs → ∀ i, i ∈ b.pts → b.mult ≤ colCount rows i)
    (hm : ∀ b, b ∈ bs → b.lowerMass ≤ sumOn b.pts w)
    (hr : ∀ r, r ∈ rows → rowMass (allPts bs) w r ≤ scale) :
    requiredMass bs ≤ rows.length * scale := by
  have h := block_cover_lower bs w rows hc hm
  rw [← row_col_mass] at h
  exact Nat.le_trans h (bounded_row_mass (allPts bs) w rows scale hr)

#print axioms glue_small
#print axioms glue_large
#print axioms record_small
#print axioms record_large
#print axioms record_contact
#print axioms integer_multicover
#print axioms integer_multicover_blocks

end NormalSequences38
