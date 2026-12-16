import Std

namespace CliqueCompression21

-- A list represents an ordered finite subset.  No monotonicity of the
-- abstract rank function is needed for the compression theorem itself.
def Robust {α : Type} (rk : List α → Nat) (h : Nat) (s : List α) : Prop :=
  ∀ u : List α, u.Sublist s → s.length ≤ 3 * u.length → rk s < rk u + h

theorem compress_exists {α : Type} (rk : List α → Nat) (h : Nat)
    (hh : 0 < h) (s : List α) :
    ∃ u : List α, u.Sublist s ∧ Robust rk h u ∧
      ∃ q : Nat, q * h + rk u ≤ rk s ∧ s.length ≤ 3 ^ q * u.length := by
  classical
  -- Induct on the rank bound, allowing the underlying list to change.
  suffices ∀ r : Nat, ∀ s : List α, rk s = r →
      ∃ u : List α, u.Sublist s ∧ Robust rk h u ∧
        ∃ q : Nat, q * h + rk u ≤ rk s ∧ s.length ≤ 3 ^ q * u.length by
    exact this (rk s) s rfl
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    intro s hr
    by_cases hs : Robust rk h s
    · exact ⟨s, List.Sublist.refl s, hs, 0, by simp, by simp⟩
    · simp only [Robust, Classical.not_forall, Nat.not_lt] at hs
      obtain ⟨v, hsub, hsize, hdrop⟩ := hs
      have hlt : rk v < r := by omega
      obtain ⟨u, husub, hu, q, hq, hsize'⟩ := ih (rk v) hlt v rfl
      refine ⟨u, husub.trans hsub, hu, q + 1, ?_, ?_⟩
      · rw [Nat.add_mul]
        omega
      · calc
          s.length ≤ 3 * v.length := hsize
          _ ≤ 3 * (3 ^ q * u.length) := Nat.mul_le_mul_left 3 hsize'
          _ = 3 ^ (q + 1) * u.length := by
            rw [Nat.pow_succ]
            ac_rfl

theorem one_large_side (n l r : Nat) (hn : 3 ≤ n)
    (hc : n ≤ l + r + 1) : n ≤ 3*l ∨ n ≤ 3*r := by omega

theorem low_rank_of_large_kernel {α : Type} (rk : List α → Nat)
    (h : Nat) (s u : List α) (hr : Robust rk h s)
    (hs : u.Sublist s) (hsize : s.length ≤ 3*u.length)
    (a : Nat) (hnull : rk u + a ≤ rk s) : a < h := by
  have := hr u hs hsize
  omega

-- This covers one-sided zero kernels of a projected clique, allowing the
-- diagonal pair to be an exception.  The hypotheses hleft and hright are
-- the rank-nullity inequalities for the spans of the zero-neighbor lists.
theorem one_low_rank_side {α : Type} (rk : List α → Nat)
    (h : Nat) (s l r : List α) (hr : Robust rk h s)
    (hn : 3 ≤ s.length) (hl : l.Sublist s) (hr' : r.Sublist s)
    (hc : s.length ≤ l.length + r.length + 1) (a b : Nat)
    (hleft : rk l + a ≤ rk s) (hright : rk r + b ≤ rk s) :
    a < h ∨ b < h := by
  rcases one_large_side s.length l.length r.length hn hc with hL | hR
  · exact Or.inl (low_rank_of_large_kernel rk h s l hr hl hL a hleft)
  · exact Or.inr (low_rank_of_large_kernel rk h s r hr hr' hR b hright)

-- If the left/right labels cover s, one large class has rank within h of s.
theorem large_class_rank {α : Type} (rk : List α → Nat) (h : Nat)
    (s l r : List α) (hr : Robust rk h s) (hl : l.Sublist s)
    (hr' : r.Sublist s) (hc : s.length ≤ l.length + r.length) :
    rk s < rk l + h ∨ rk s < rk r + h := by
  have hsize : s.length ≤ 3*l.length ∨ s.length ≤ 3*r.length := by omega
  exact hsize.elim (fun hs => Or.inl (hr l hl hs)) (fun hs => Or.inr (hr r hr' hs))

-- Scalar majorant for the logarithmic probability bound; use a signed ring
-- of integers so the conclusion can express a negative exponent directly.
theorem exponent_majorant (n t r h : Int) (ht : 0 ≤ t) (hr : 0 ≤ r)
    (hh : 0 ≤ h) (_hhr : h ≤ r) :
    n*r + (r-h)*(-t*r + h*(t+r)) ≤ r*(n-t*r + h*(2*t+r)) := by
  have hnn : 0 ≤ h*h*(t+r) :=
    Int.mul_nonneg (Int.mul_nonneg hh hh) (Int.add_nonneg ht hr)
  calc
    n*r + (r-h)*(-t*r + h*(t+r)) =
        r*(n-t*r + h*(2*t+r)) - h*h*(t+r) := by
          grind [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_comm,
            Int.mul_assoc, Int.mul_left_comm]
    _ ≤ _ := by omega

#print axioms compress_exists
#print axioms one_large_side
#print axioms low_rank_of_large_kernel
#print axioms one_low_rank_side
#print axioms large_class_rank
#print axioms exponent_majorant

end CliqueCompression21
