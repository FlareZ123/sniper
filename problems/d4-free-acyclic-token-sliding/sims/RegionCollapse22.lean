import GatewayCriterion22

/-! Strengthen the gateway characterization to local strong connectivity.
For the lifted tournament, entry-to-low implies high-to-low because the two
canonical starting tuples have identical initial donor, hence identical
terminal fixed point; if entry equals low then high equals low. -/
namespace Gateway22.Model
universe u v
variable {V : Type u} {I : Type v} (M : Model V I)

theorem localStrong_good (i : I) (hg : M.gate i)
    (hl : M.loc (M.hi i) (M.lo i)) : M.Good i := by
  have hx := M.from_lo (M.exit i)
  rw [M.reg_exit] at hx
  have he := M.to_hi (M.entry i)
  rw [M.reg_entry] at he
  exact ⟨hg, M.local_trans hl hx, M.local_trans he hl⟩

/-- With multiple regions, gates must be open and each region locally strong.
The collapse premise needs to hold only when every gate is open. -/
theorem strong_iff_local_strong
    (orbit : ∀ i j, ∃ n, iterate M.pred n i = j)
    (other : ∀ i : I, ∃ j : I, j ≠ i)
    (collapse : (∀ i, M.gate i) → ∀ i,
      M.loc (M.entry i) (M.lo i) → M.loc (M.hi i) (M.lo i)) :
    M.Strong ↔ (∀ i, M.gate i) ∧ (∀ i, M.loc (M.hi i) (M.lo i)) := by
  rw [M.strong_iff_linear orbit other]
  constructor
  · intro h
    have g : ∀ i, M.gate i := fun i => (h i).1
    exact ⟨g, fun i => collapse g i (h i).2.2⟩
  · intro h i
    exact M.localStrong_good i (h.1 i) (h.2 i)

/-- One region: a crossing cannot improve the strong-connectivity verdict. -/
theorem strong_iff_single_local (i : I) (one : ∀ j : I, j = i)
    (collapse : M.gate i → M.loc (M.entry i) (M.lo i) → M.loc (M.hi i) (M.lo i)) :
    M.Strong ↔ M.loc (M.hi i) (M.lo i) := by
  rw [M.strong_iff_single i one]
  constructor
  · intro h
    rcases h with h | h
    · exact h
    · exact collapse h.1 h.2.2
  · exact Or.inl

#print axioms strong_iff_local_strong
#print axioms strong_iff_single_local
end Gateway22.Model
