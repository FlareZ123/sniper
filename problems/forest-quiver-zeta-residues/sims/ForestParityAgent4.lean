import Std
open Rat

namespace ForestParityAgent4

def signedTerm (oddDepth : Bool) (w b : Rat) : Rat :=
  if oddDepth then -(w*b) else w*b

theorem even_branch_nonpos {w b : Rat} (hw : 0 ≤ w) (hb : b ≤ 0) :
    signedTerm false w b ≤ 0 := by
  simpa [signedTerm] using Rat.mul_le_mul_of_nonneg_left hb hw

theorem odd_leaf_nonpos {w b : Rat} (hw : 0 ≤ w) (hb : 0 ≤ b) :
    signedTerm true w b ≤ 0 := by
  have h := Rat.neg_le_neg (Rat.mul_nonneg hw hb)
  simpa [signedTerm] using h

theorem even_branch_strict {w b : Rat} (hw : 0 < w) (hb : b < 0) :
    signedTerm false w b < 0 := by
  simpa [signedTerm] using (Rat.mul_neg_iff_of_pos_left hw).2 hb

theorem odd_leaf_strict {w b : Rat} (hw : 0 < w) (hb : 0 < b) :
    signedTerm true w b < 0 := by
  have h := Rat.neg_lt_neg (Rat.mul_pos hw hb)
  simpa [signedTerm] using h

def sumTerms : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumTerms xs

theorem sum_nonpos (xs : List Rat) (h : ∀ a ∈ xs, a ≤ 0) : sumTerms xs ≤ 0 := by
  induction xs with
  | nil => simp [sumTerms]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    have h1 : a + sumTerms xs ≤ 0 + sumTerms xs := (Rat.add_le_add_right).2 ha
    rw [Rat.zero_add] at h1
    exact Rat.le_trans h1 hs

theorem strict_with_tail (a : Rat) (xs : List Rat) (ha : a < 0)
    (h : ∀ b ∈ xs, b ≤ 0) : a + sumTerms xs < 0 := by
  have hs := sum_nonpos xs h
  have h1 : a + sumTerms xs ≤ a + 0 := (Rat.add_le_add_left).2 hs
  rw [Rat.add_zero] at h1
  have hh := Rat.lt_iff_le_and_not_ge.mp ha
  exact Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans h1 hh.1, fun hbad => hh.2 (Rat.le_trans hbad h1)⟩

-- A strictly negative branching contribution and any number of parity-compatible
-- even-branch, odd-leaf, or zero unary terms force noncancellation.
theorem signed_recurrence_nonzero (b : Rat) (xs : List (Bool × Rat × Rat))
    (hb : b < 0)
    (h : ∀ x ∈ xs, 0 ≤ x.2.1 ∧ (if x.1 then 0 ≤ x.2.2 else x.2.2 ≤ 0)) :
    b + sumTerms (xs.map (fun x => signedTerm x.1 x.2.1 x.2.2)) < 0 := by
  apply strict_with_tail b _ hb
  intro a ha
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ha
  have hh := h x hx
  cases he : x.1 with
  | false => simpa [he] using even_branch_nonpos hh.1 (by simpa [he] using hh.2)
  | true => simpa [he] using odd_leaf_nonpos hh.1 (by simpa [he] using hh.2)

#print axioms even_branch_nonpos
#print axioms odd_leaf_nonpos
#print axioms even_branch_strict
#print axioms odd_leaf_strict
#print axioms sum_nonpos
#print axioms strict_with_tail
#print axioms signed_recurrence_nonzero
end ForestParityAgent4
