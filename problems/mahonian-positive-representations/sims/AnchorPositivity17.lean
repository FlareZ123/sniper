import Std

namespace AnchorPositivity17

universe u
variable {α : Type u}

-- Append-reset squeeze, abstracting the analytic window-copy estimate.
theorem reset_squeeze (F : List α → Int) (w : List α) (a : α)
    (r : List α) (C : Int)
    (mono : ∀ (x y : List α), F x ≤ F (x ++ y))
    (reset : F ((w ++ [a]) ++ r) - F w ≤ C) :
    0 ≤ F (w ++ [a]) - F w ∧ F (w ++ [a]) - F w ≤ C := by
  have h₁ := mono w [a]
  have h₂ := mono (w ++ [a]) r
  omega

def rightDiff (F : List α → Int) (w : List α) : Int := F w - F w.dropLast

def mixedDiff (F : List α → Int) (w : List α) : Int :=
  rightDiff F w - rightDiff F w.tail

def suffixSum (G : List α → Int) : List α → Int
  | [] => 0
  | a :: w => G (a :: w) + suffixSum G w

theorem suffix_telescopes (F : List α → Int) (w : List α) :
    suffixSum (mixedDiff F) w = rightDiff F w := by
  induction w with
  | nil => simp [suffixSum, rightDiff]
  | cons a w ih =>
    simp only [suffixSum, mixedDiff, List.tail_cons, ih]
    omega

-- The suffix sum over reversed suffixes is the sum over nonempty prefixes.
def prefixSum (G : List α → Int) (w : List α) : Int :=
  suffixSum (fun v => G v.reverse) w.reverse

theorem prefix_append (G : List α → Int) (w : List α) (a : α) :
    prefixSum G (w ++ [a]) = G (w ++ [a]) + prefixSum G w := by
  simp [prefixSum, suffixSum, List.reverse_append]

theorem prefix_telescopes_reverse (F : List α → Int) (w : List α) :
    prefixSum (rightDiff F) w.reverse = F w.reverse - F [] := by
  induction w with
  | nil => simp [prefixSum, suffixSum]
  | cons a w ih =>
    rw [List.reverse_cons, prefix_append, ih]
    simp [rightDiff] <;> omega

theorem prefix_telescopes (F : List α → Int) (w : List α) :
    prefixSum (rightDiff F) w = F w - F [] := by
  simpa using prefix_telescopes_reverse F w.reverse

theorem all_intervals (F : List α → Int) (w : List α) :
    prefixSum (suffixSum (mixedDiff F)) w = F w - F [] := by
  have h : suffixSum (mixedDiff F) = rightDiff F := funext (suffix_telescopes F)
  rw [h, prefix_telescopes]

theorem suffix_nonnegative (G : List α → Int) (h : ∀ w, 0 ≤ G w) (w : List α) :
    0 ≤ suffixSum G w := by
  induction w with
  | nil => simp [suffixSum]
  | cons a w ih =>
    simp only [suffixSum]
    have := h (a :: w)
    omega

theorem mixed_implies_prefix (F : List α → Int) (h : ∀ w, 0 ≤ mixedDiff F w)
    (w : List α) : 0 ≤ rightDiff F w := by
  rw [← suffix_telescopes]
  exact suffix_nonnegative _ h w

-- Reduced graph costs: nonnegative initial, edge and terminal charges.
theorem reduced_cost (w du dv : Int) (h : dv ≤ du + w) : 0 ≤ w + du - dv := by omega

theorem two_sided_path (start finish total dstart dend : Int)
    (hstart : dstart ≤ 0) (hend : 0 ≤ finish + dend)
    (hpath : 0 ≤ total + dstart - dend) :
    0 ≤ -dstart ∧ 0 ≤ finish+dend ∧ 0 ≤ total+dstart-dend ∧
    start + total + finish = start + (-dstart) + (total+dstart-dend) + (finish+dend) := by
  omega

#print axioms reset_squeeze
#print axioms suffix_telescopes
#print axioms prefix_telescopes
#print axioms all_intervals
#print axioms mixed_implies_prefix
#print axioms reduced_cost
#print axioms two_sided_path

end AnchorPositivity17
