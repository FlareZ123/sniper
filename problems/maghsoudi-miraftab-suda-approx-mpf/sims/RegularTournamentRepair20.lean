import Std

namespace RegularTournamentRepair20

variable {V : Type} [Fintype V] [DecidableEq V]
variable (R : V → V → Prop)

def out (v : V) : Finset V := Finset.univ.filter (R v)

theorem two_step_path_of_degree_gap
    (hirr : ∀ x, ¬ R x x)
    (htour : ∀ {x y}, x ≠ y → (R x y ↔ ¬ R y x))
    (u v : V)
    (hvu : R v u)
    (hdeg : (out R u).card > (out R v).card) :
    ∃ w, R u w ∧ R w v := by
  have hne : u ≠ v := by
    intro h
    subst v
    exact hirr u hvu
  have hnotuv : ¬ R u v := by
    intro huv
    exact (htour hne).mp huv hvu
  by_contra h
  have hsub : out R u ⊆ out R v := by
    intro w hw
    have huw : R u w := (Finset.mem_filter.mp hw).2
    have hneq : w ≠ v := by
      intro heq
      subst w
      exact hnotuv huw
    have hwv : ¬ R w v := by
      intro hwv
      exact h ⟨w, huw, hwv⟩
    have hvw : R v w := (htour (Ne.symm hneq)).2 hwv
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hvw⟩
  have huv : u ∈ out R v := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hvu⟩
  have hnu : u ∉ out R u := by
    simp [out, hirr]
  have hsub' : insert u (out R u) ⊆ out R v := Finset.insert_subset.mpr ⟨huv, hsub⟩
  have hcard : (out R u).card + 1 ≤ (out R v).card := by
    calc
      (out R u).card + 1 = (insert u (out R u)).card := by simp [hnu]
      _ ≤ (out R v).card := Finset.card_le_card hsub'
  omega

#print axioms two_step_path_of_degree_gap

end RegularTournamentRepair20
