import Std

namespace WeightedAntimagicControl

theorem reserved_edges_fit (t r e : Nat) (h : 2 * t + r <= e) :
    t + (t + r) <= e := by
  omega

theorem reserved_edges_fit_from_cut_degrees (s r t e : Nat)
    (hparts : s + r = t) (hcut : 2 * s + 3 * r <= e) :
    t + s + 2 * r <= e := by
  omega

theorem one_residue_cancels (a b : Fin 3) :
    ∃ c : Fin 3, b + c = a := by
  exact ⟨a - b, by simp⟩

theorem two_complements_sum_surjective (a b c : Fin 3) :
    ∃ x y : Fin 3, x ≠ a ∧ y ≠ b ∧ x + y = c := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem two_nonzero_residues_sum_to_any (a : Fin 3) :
    ∃ x y : Fin 3, x ≠ 0 ∧ y ≠ 0 ∧ x + y = a := by
  fin_cases a
  · exact ⟨(1 : Fin 3), (2 : Fin 3), by decide, by decide, by decide⟩
  · exact ⟨(2 : Fin 3), (2 : Fin 3), by decide, by decide, by decide⟩
  · exact ⟨(1 : Fin 3), (1 : Fin 3), by decide, by decide, by decide⟩

end WeightedAntimagicControl
