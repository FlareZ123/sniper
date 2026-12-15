import AngularRank.AssemblyProof
import AngularRank.IntegerHeights
import Mathlib.Tactic.Ring

/-!
A formal local archimedean matching/height estimate used in Agent 146's
number-field height/degree tradeoff. The source project supplies the
place matrices and local certificates; this file formalizes the extra
matching estimate at an infinite place.
-/

namespace AngularRank.HeightTradeoff146

open NumberField
noncomputable section

variable {L : Type*} [Field L] [NumberField L] {n : ℕ}

/-- The local coordinate size at an infinite place. -/
def archSize (w : InfinitePlace L) (x y : L) : ℝ :=
  max 1 (max (w x) (w y))

/-- A matching charges each endpoint at most once. This is the combinatorial
matching estimate used in the source's integer-height development. -/
private theorem matching_le {w : Fin n → Fin n → ℝ} (H : Fin n → ℝ)
    (hH : ∀ i, 0 ≤ H i) (hw : ∀ i j, i ≠ j → w i j ≤ H i + H j) :
    matchingMax w ≤ ∑ i, H i := by
  obtain ⟨A, hA, hmax⟩ := matchingMax_attained w
  rw [hmax]
  calc
    _ ≤ ∑ e ∈ A, (H e.1 + H e.2) :=
      Finset.sum_le_sum fun e he => hw _ _ (hA.1 e he).ne
    _ = ∑ e ∈ A, ∑ i, if e.1 = i ∨ e.2 = i then H i else 0 := by
      apply Finset.sum_congr rfl
      intro e he
      have split (i) : (if e.1 = i ∨ e.2 = i then H i else 0) =
          (if e.1 = i then H i else 0) + (if e.2 = i then H i else 0) := by
        by_cases h : e.1 = i <;> by_cases h' : e.2 = i <;> simp [h, h']
        exact ((hA.1 e he).ne (h.trans h'.symm)).elim
      simp [split, Finset.sum_add_distrib]
    _ = ∑ i, ((A.filter fun e => e.1 = i ∨ e.2 = i).card : ℝ) * H i := by
      rw [Finset.sum_comm]
      simp only [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := Finset.sum_le_sum fun i _ =>
      (mul_le_mul_of_nonneg_right (by exact_mod_cast hA.2 i : (_ : ℝ) ≤ 1) (hH i)).trans_eq
        (one_mul _)

/-- At an infinite place, the negative matching budget of the cosine matrix
is paid for by the logarithmic sizes of the two coordinates, plus one
archimedean constant per matched edge. -/
theorem local_arch_matching
    {σ₀ : L →+* ℝ} {x y : Fin n → L}
    (h : BandConfiguration σ₀ x y) (w : InfinitePlace L) :
    matchingMax (fun i j => max (Real.log (w (cosL x y i j))) 0) ≤
      (∑ i, Real.log (archSize w (x i) (y i))) + (n : ℝ) / 2 * Real.log 2 := by
  let s i := archSize w (x i) (y i)
  let H i := Real.log (s i) + Real.log 2 / 2
  have hs i : 1 ≤ s i := le_max_left _ _
  have hp i : 0 < s i := zero_lt_one.trans_le (hs i)
  have hx i : w (x i) ≤ s i := (le_max_left ..).trans (le_max_right ..)
  have hy i : w (y i) ≤ s i := (le_max_right ..).trans (le_max_right ..)
  have hlog2 : 0 ≤ Real.log (2 : ℝ) := Real.log_nonneg (by norm_num)
  apply matching_le H
  · intro i
    dsimp [H]
    exact add_nonneg (Real.log_nonneg (hs i)) (by positivity)
  · intro i j hij
    have hc : 0 < w (cosL x y i j) :=
      w.1.pos_iff.mpr (h.cos_ne_zero hij)
    have hdot : w (cosL x y i j) ≤ 2 * s i * s j := by
      calc
        _ = w (x i * x j + y i * y j) := rfl
        _ ≤ w (x i * x j) + w (y i * y j) := w.add_le _ _
        _ = w (x i) * w (x j) + w (y i) * w (y j) := by simp only [map_mul]
        _ ≤ s i * s j + s i * s j := add_le_add
          (mul_le_mul (hx i) (hx j) (w.1.nonneg _) hp.le)
          (mul_le_mul (hy i) (hy j) (w.1.nonneg _) hp.le)
        _ = 2 * s i * s j := by ring
    have hlog : Real.log (w (cosL x y i j)) ≤
        Real.log (s i) + Real.log (s j) + Real.log 2 := by
      calc
        _ ≤ Real.log (2 * s i * s j) := Real.log_le_log hc hdot
        _ = Real.log (s i) + Real.log (s j) + Real.log 2 := by
          rw [Real.log_mul (by positivity) (by positivity),
            Real.log_mul hp.ne' hp.ne']
          ring
    have hnonneg : 0 ≤ H i + H j := add_nonneg
      (add_nonneg (Real.log_nonneg (hs i)) (by positivity))
      (add_nonneg (Real.log_nonneg (hs j)) (by positivity))
    calc
      _ ≤ Real.log (s i) + Real.log (s j) + Real.log 2 := max_le hlog (by positivity)
      _ = H i + H j := by dsimp [H]; ring
  · dsimp [H]
    rw [Finset.sum_add_distrib, Finset.sum_const, Fintype.card_fin]
    ring

end
end AngularRank.HeightTradeoff146
