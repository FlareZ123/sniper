import Std

namespace PositiveSeries39

abbrev Series := Nat → Rat
def PosUpTo (a : Series) (n : Nat) : Prop := ∀ j ≤ n, 0 ≤ a j

theorem sum_nonneg (L : List Rat) (h : ∀ a ∈ L, 0 ≤ a) : 0 ≤ L.sum := by
  induction L with
  | nil => decide
  | cons a as ih =>
    rw [List.sum_cons]
    apply Rat.add_nonneg (h a (by simp))
    exact ih (fun x hx => h x (List.mem_cons_of_mem _ hx))

def conv (a b : Series) (n : Nat) : Rat :=
  ((List.range (n+1)).map fun j => a j * b (n-j)).sum

theorem conv_nonneg (a b : Series) (k : Nat)
    (ha : PosUpTo a k) (hb : PosUpTo b k) : PosUpTo (conv a b) k := by
  intro n hn
  unfold conv
  apply sum_nonneg
  intro x hx
  simp only [List.mem_map, List.mem_range] at hx
  obtain ⟨j,hj,rfl⟩ := hx
  exact Rat.mul_nonneg (ha j (by omega)) (hb (n-j) (by omega))

def shift (d : Nat) (a : Series) (n : Nat) : Rat := if d ≤ n then a (n-d) else 0

theorem shift_nonneg (a : Series) (k d : Nat) (ha : PosUpTo a k) :
    PosUpTo (shift d a) k := by
  intro n hn
  unfold shift
  split
  · exact ha _ (by omega)
  · decide

theorem cancel_positive_scale {c x : Rat} (hc : 0 < c) (h : 0 ≤ c*x) : 0 ≤ x := by
  apply Classical.byContradiction
  intro hn
  have hxn : x < 0 := Rat.not_le.mp hn
  have hneg := (Rat.mul_neg_iff_of_pos_left hc).2 hxn
  exact (Rat.not_lt.mpr h) hneg

-- A derivative coefficient identity of the shape in the high-field proof:
-- (k+1)H[k+1] is a finite sum of nonnegative weighted shifted convolutions.
-- The coefficients E encode exp(2(F_G-F_C)); g encode rooted magnetizations.
theorem induction_step (H : Series) (k : Nat)
    (terms : List (Rat × Nat × Series × Series))
    (ht : ∀ t ∈ terms, 0 ≤ t.1 ∧ PosUpTo t.2.2.1 k ∧ PosUpTo t.2.2.2 k)
    (hc : 0 < ((k+1 : Nat) : Rat))
    (heq : ((k+1 : Nat) : Rat) * H (k+1) =
      (terms.map fun t => t.1 * shift t.2.1 (conv t.2.2.1 t.2.2.2) k).sum) :
    0 ≤ H (k+1) := by
  apply cancel_positive_scale hc
  rw [heq]
  apply sum_nonneg
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨t,hm,rfl⟩ := hx
  obtain ⟨hd,hE,hg⟩ := ht t hm
  exact Rat.mul_nonneg hd (shift_nonneg _ k _ (conv_nonneg _ _ k hE hg) k (Nat.le_refl k))

-- If both lower-order series and a finite signed difference are encoded
-- exactly, subtracting a smaller nonnegative magnetization gives the
-- required nonnegative deletion gap before any multiplication.
theorem gap_nonneg (a b : Series) (k : Nat)
    (h : ∀ n ≤ k, b n ≤ a n) : PosUpTo (fun n => a n - b n) k := by
  intro n hn
  exact (Rat.le_iff_sub_nonneg (b n) (a n)).mp (h n hn)

#print axioms sum_nonneg
#print axioms conv_nonneg
#print axioms shift_nonneg
#print axioms cancel_positive_scale
#print axioms induction_step
#print axioms gap_nonneg
end PositiveSeries39
