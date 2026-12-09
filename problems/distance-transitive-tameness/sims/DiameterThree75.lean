import Std

namespace DiameterThree75

-- A rectangle with at most one forbidden entry per row and per column:
-- every subset containing two distinct row labels sees every column.
theorem two_rows_see_all {L R K : Type} (f : L → K) (g : R → K)
    (hf : Function.Injective f) {u v : L} (hne : u ≠ v) :
    ∀ w : R, f u ≠ g w ∨ f v ≠ g w := by
  intro w
  by_cases hu : f u = g w
  · right
    intro hv
    exact hne (hf (hu.trans hv.symm))
  · exact Or.inl hu

-- A singleton sees at least one of any two distinct columns.
theorem row_sees_one {L R K : Type} (f : L → K) (g : R → K)
    (hg : Function.Injective g) {v w : R} (hne : v ≠ w) :
    ∀ u : L, f u ≠ g v ∨ f u ≠ g w := by
  intro u
  by_cases hv : f u = g v
  · right
    intro hw
    exact hne (hg (hv.symm.trans hw))
  · exact Or.inl hv

-- The exact F_13 middle-witness rectangle at determinant t=8.
def Mid8 (s : Fin 13) : Prop := s ≠ 0 ∧ s ≠ 5 ∧ s ≠ 8
def Edge8 (s w : Fin 13) : Prop := Mid8 s ∧ Mid8 w ∧ (s*w=9 ∨ s*w=6)
def S (s : Fin 13) : Prop := s=4 ∨ s=6 ∨ s=7 ∨ s=9
def T (w : Fin 13) : Prop := w=1 ∨ w=12

instance (s : Fin 13) : Decidable (Mid8 s) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))
instance (s w : Fin 13) : Decidable (Edge8 s w) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))
instance (s : Fin 13) : Decidable (S s) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))
instance (w : Fin 13) : Decidable (T w) := inferInstanceAs (Decidable (_ ∨ _))

theorem hall_rows_active : ∀ s : Fin 13, S s → ∃ w : Fin 13, T w ∧ Edge8 s w := by decide

theorem hall_exact_neighbors : ∀ s w : Fin 13, S s → Edge8 s w → T w := by decide

theorem hall_columns_active : ∀ w : Fin 13, T w → ∃ s : Fin 13, S s ∧ Edge8 s w := by decide

-- A supported perfect matching would in particular match all four S rows.
theorem hall_no_injection : ¬ ∃ m : Fin 13 → Fin 13,
    Function.Injective m ∧ ∀ s, S s → Edge8 s (m s) := by
  rintro ⟨m,hm,he⟩
  have h4 := hall_exact_neighbors 4 (m 4) (by decide) (he 4 (by decide))
  have h6 := hall_exact_neighbors 6 (m 6) (by decide) (he 6 (by decide))
  have h7 := hall_exact_neighbors 7 (m 7) (by decide) (he 7 (by decide))
  rcases h4 with h4|h4 <;> rcases h6 with h6|h6 <;> rcases h7 with h7|h7
  all_goals first
    | exact (by decide : (4 : Fin 13) ≠ 6) (hm (h4.trans h6.symm))
    | exact (by decide : (4 : Fin 13) ≠ 7) (hm (h4.trans h7.symm))
    | exact (by decide : (6 : Fin 13) ≠ 7) (hm (h6.trans h7.symm))

-- At t=2, the middle rectangles have a full matching by s*w=-1.
def MidL2 (s : Fin 13) : Prop := s≠0 ∧ s≠6 ∧ s≠7
def MidR2 (w : Fin 13) : Prop := w≠0 ∧ w≠2 ∧ w≠11
instance (s : Fin 13) : Decidable (MidL2 s) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))
instance (w : Fin 13) : Decidable (MidR2 w) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem full_matching_t2_rows : ∀ s : Fin 13, MidL2 s →
    ∃ w : Fin 13, MidR2 w ∧ s*w=12 := by decide

theorem full_matching_t2_cols : ∀ w : Fin 13, MidR2 w →
    ∃ s : Fin 13, MidL2 s ∧ s*w=12 := by decide

theorem full_matching_t2_unique : ∀ s w w' : Fin 13,
    s*w=12 → s*w'=12 → w=w' := by decide

theorem full_matching_t2_inverse_unique : ∀ s s' w : Fin 13,
    s*w=12 → s'*w=12 → s=s' := by decide

-- In the low-idleness edge transport reduction, all partial matchings
-- satisfy this linear lower bound in the ordinary (chi=0) regime.
theorem ordinary_extra_bound (p z n c : Int)
    (hz : z≤p) (hn : n≤p) (hc : 0≤c) (hb : n-z≤c) :
    n-p+(p-z)≤c := by omega

-- Exceptional residual single antipodal pair: full size costs >=2 extra,
-- while any smaller integer cardinality has nonnegative extra cost.
theorem exceptional_extra_bound (p n c : Int)
    (hn : n≤p) (hc : 0≤c) (hf : n=p → 2≤c) :
    2*(n-p+1)≤c := by omega

#print axioms two_rows_see_all
#print axioms row_sees_one
#print axioms hall_rows_active
#print axioms hall_exact_neighbors
#print axioms hall_columns_active
#print axioms hall_no_injection
#print axioms full_matching_t2_rows
#print axioms full_matching_t2_cols
#print axioms full_matching_t2_unique
#print axioms full_matching_t2_inverse_unique
#print axioms ordinary_extra_bound
#print axioms exceptional_extra_bound

end DiameterThree75
