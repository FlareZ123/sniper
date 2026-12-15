import Std

namespace Agent70

universe u
variable {α : Type u}

inductive Steps (r : α → α → Prop) : α → α → Prop where
  | refl (a : α) : Steps r a a
  | cons {a b c : α} : r a b → Steps r b c → Steps r a c

theorem steps_trans {r : α → α → Prop} {a b c : α}
    (hab : Steps r a b) (hbc : Steps r b c) : Steps r a c := by
  induction hab with
  | refl _ => exact hbc
  | cons h _ ih => exact Steps.cons h (ih hbc)

def Normal (r : α → α → Prop) (a : α) : Prop := ∀ b, ¬r a b

theorem normal_steps_eq {r : α → α → Prop} {a b : α}
    (hn : Normal r a) (h : Steps r a b) : a = b := by
  cases h with
  | refl _ => rfl
  | cons h _ => exact False.elim (hn _ h)

theorem terminal_exists (r : α → α → Prop) (μ : α → Nat)
    (dec : ∀ {a b}, r a b → μ b < μ a) (a : α) :
    ∃ b, Steps r a b ∧ Normal r b := by
  classical
  by_cases hn : Normal r a
  · exact ⟨a, Steps.refl a, hn⟩
  · have hex : ∃ b, r a b := by
      by_cases he : ∃ b, r a b
      · exact he
      · exact False.elim (hn (fun b hb => he ⟨b,hb⟩))
    obtain ⟨b,hab⟩ := hex
    obtain ⟨c,hbc,hc⟩ := terminal_exists r μ dec b
    exact ⟨c,Steps.cons hab hbc,hc⟩
termination_by μ a
decreasing_by exact dec hab

/-- Strong confluence of terminal forms from local joinability and a decreasing
    natural-number measure.  Instantiate states with isomorphism classes of
    graph reductions decorated by subsets of the original vertices. -/
theorem terminal_unique (r : α → α → Prop) (μ : α → Nat)
    (dec : ∀ {a b}, r a b → μ b < μ a)
    (join : ∀ {a b c}, r a b → r a c → ∃ d, Steps r b d ∧ Steps r c d)
    (a x y : α) (hax : Steps r a x) (hay : Steps r a y)
    (nx : Normal r x) (ny : Normal r y) : x = y := by
  cases hax with
  | refl _ => exact normal_steps_eq nx hay
  | cons hab hbx =>
    cases hay with
    | refl _ => exact (normal_steps_eq ny (Steps.cons hab hbx)).symm
    | cons hac hcy =>
      obtain ⟨d,hbd,hcd⟩ := join hab hac
      obtain ⟨t,hdt,nt⟩ := terminal_exists r μ dec d
      have hxt := terminal_unique r μ dec join _ x t hbx (steps_trans hbd hdt) nx nt
      have hyt := terminal_unique r μ dec join _ y t hcy (steps_trans hcd hdt) ny nt
      exact hxt.trans hyt.symm
termination_by μ a
decreasing_by
  · exact dec hab
  · exact dec hac

#print axioms terminal_exists
#print axioms terminal_unique
end Agent70
