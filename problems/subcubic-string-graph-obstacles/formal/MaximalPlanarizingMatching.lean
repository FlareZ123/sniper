import Lean

universe u
variable {α : Type u} [DecidableEq α]

/-- Independent lists in a conflict graph; for matching problems the
conflict graph is the line graph of the original graph. -/
def Independent (conflict : α → α → Bool) (xs : List α) : Prop :=
  xs.Nodup ∧ ∀ x, x ∈ xs → ∀ y, y ∈ xs → x ≠ y → conflict x y = false

def addIf (conflict : α → α → Bool) (xs : List α) (x : α) : List α :=
  if x ∈ xs then xs
  else if ∀ y ∈ xs, conflict x y = false then x :: xs
  else xs

/-- Greedily extend an independent list through a finite universe. -/
def extend (conflict : α → α → Bool) : List α → List α → List α
  | [], xs => xs
  | x :: rest, xs => extend conflict rest (addIf conflict xs x)

theorem addIf_preserves_independent
    (conflict : α → α → Bool)
    (hsym : ∀ x y, conflict x y = conflict y x)
    {xs : List α} {x : α}
    (hxs : Independent conflict xs) :
    Independent conflict (addIf conflict xs x) := by
  by_cases hmem : x ∈ xs
  · simp only [addIf, ite_eq_left hmem]
    exact hxs
  · by_cases hgood : ∀ y ∈ xs, conflict x y = false
    · simp only [addIf, ite_eq_right hmem, ite_eq_left hgood]
      constructor
      · exact List.nodup_cons.mpr ⟨hmem, hxs.1⟩
      · intro a ha b hb hab
        simp only [List.mem_cons] at ha hb
        rcases ha with rfl | ha
        · rcases hb with rfl | hb
          · exact (hab rfl).elim
          · exact hgood b hb
        · rcases hb with rfl | hb
          · rw [hsym]
            exact hgood a ha
          · exact hxs.2 a ha b hb hab
    · simp only [addIf, ite_eq_right hmem, ite_eq_right hgood]
      exact hxs

theorem xs_sublist_addIf (conflict : α → α → Bool) (xs : List α) (x : α) :
    xs.Sublist (addIf conflict xs x) := by
  by_cases hmem : x ∈ xs
  · simp only [addIf, ite_eq_left hmem]
    exact List.Sublist.refl xs
  · by_cases hgood : ∀ y ∈ xs, conflict x y = false
    · simp only [addIf, ite_eq_right hmem, ite_eq_left hgood]
      exact List.Sublist.cons x (List.Sublist.refl xs)
    · simp only [addIf, ite_eq_right hmem, ite_eq_right hgood]
      exact List.Sublist.refl xs

theorem xs_sublist_extend (conflict : α → α → Bool) :
    ∀ (vs xs : List α), xs.Sublist (extend conflict vs xs) := by
  intro vs
  induction vs with
  | nil => intro xs; exact List.Sublist.refl xs
  | cons v rest ih =>
    intro xs
    exact (xs_sublist_addIf conflict xs v).trans (ih (addIf conflict xs v))

theorem extend_preserves_independent
    (conflict : α → α → Bool)
    (hsym : ∀ x y, conflict x y = conflict y x) :
    ∀ (vs xs : List α), Independent conflict xs → Independent conflict (extend conflict vs xs) := by
  intro vs
  induction vs with
  | nil => intro xs h; exact h
  | cons v rest ih =>
    intro xs h
    apply ih
    exact addIf_preserves_independent conflict hsym h

theorem extend_is_maximal
    (conflict : α → α → Bool) :
    ∀ (vs xs : List α) (x : α), x ∈ vs →
      x ∉ extend conflict vs xs →
      ∃ y, y ∈ extend conflict vs xs ∧ conflict x y = true := by
  intro vs
  induction vs with
  | nil =>
      intro xs x hx
      cases hx
  | cons v rest ih =>
      intro xs x hx hnot
      change x ∉ extend conflict rest (addIf conflict xs v) at hnot
      change ∃ y, y ∈ extend conflict rest (addIf conflict xs v) ∧ conflict x y = true
      have hxCases : x = v ∨ x ∈ rest := by simpa using hx
      by_cases hmem : v ∈ xs
      · simp only [addIf, ite_eq_left hmem] at hnot ⊢
        cases hxCases with
        | inl hEq =>
            subst x
            have hv : v ∈ extend conflict rest xs :=
              (xs_sublist_extend conflict rest xs).subset hmem
            exact False.elim (hnot hv)
        | inr hxrest =>
            exact ih xs x hxrest hnot
      · by_cases hgood : ∀ y ∈ xs, conflict v y = false
        · simp only [addIf, ite_eq_right hmem, ite_eq_left hgood] at hnot ⊢
          cases hxCases with
          | inl hEq =>
              subst x
              have hv : v ∈ extend conflict rest (v :: xs) :=
                (xs_sublist_extend conflict rest (v :: xs)).subset (by simp)
              exact False.elim (hnot hv)
          | inr hxrest =>
              exact ih (v :: xs) x hxrest hnot
        · have hblocked : ∃ y ∈ xs, conflict v y = true := by
            by_cases hb : ∃ y ∈ xs, conflict v y = true
            · exact hb
            · have hgood' : ∀ y ∈ xs, conflict v y = false := by
                intro y hy
                cases hxy : conflict v y with
                | false => rfl
                | true => exact False.elim (hb ⟨y, hy, hxy⟩)
              exact False.elim (hgood hgood')
          simp only [addIf, ite_eq_right hmem, ite_eq_right hgood] at hnot ⊢
          cases hxCases with
          | inl hEq =>
              subst x
              rcases hblocked with ⟨y, hy, hxy⟩
              exact ⟨y, (xs_sublist_extend conflict rest xs).subset hy, hxy⟩
          | inr hxrest =>
              exact ih xs x hxrest hnot

theorem addIf_preserves_property
    (conflict : α → α → Bool)
    (P : List α → Prop)
    (hstep : ∀ xs x, P xs → x ∉ xs →
      (∀ y ∈ xs, conflict x y = false) → P (x :: xs))
    (xs : List α) (x : α) (hP : P xs) :
    P (addIf conflict xs x) := by
  by_cases hmem : x ∈ xs
  · simp only [addIf, ite_eq_left hmem]
    exact hP
  · by_cases hgood : ∀ y ∈ xs, conflict x y = false
    · simp only [addIf, ite_eq_right hmem, ite_eq_left hgood]
      exact hstep xs x hP hmem hgood
    · simp only [addIf, ite_eq_right hmem, ite_eq_right hgood]
      exact hP

theorem extend_preserves_property
    (conflict : α → α → Bool)
    (P : List α → Prop)
    (hstep : ∀ xs x, P xs → x ∉ xs →
      (∀ y ∈ xs, conflict x y = false) → P (x :: xs)) :
    ∀ (vs xs : List α), P xs → P (extend conflict vs xs) := by
  intro vs
  induction vs with
  | nil => intro xs hP; exact hP
  | cons x rest ih =>
      intro xs hP
      apply ih
      exact addIf_preserves_property conflict P hstep xs x hP

/-- Any planarizing matching extends to a maximal planarizing matching whenever
the quotient property is preserved by adding a disjoint matching edge. -/
theorem extend_to_maximal_preserving
    (conflict : α → α → Bool)
    (hsym : ∀ x y, conflict x y = conflict y x)
    (P : List α → Prop)
    (hstep : ∀ xs x, P xs → x ∉ xs →
      (∀ y ∈ xs, conflict x y = false) → P (x :: xs))
    (vs xs : List α)
    (hIndependent : Independent conflict xs)
    (hP : P xs) :
    ∃ ys, xs.Sublist ys ∧ Independent conflict ys ∧ P ys ∧
      ∀ x, x ∈ vs → x ∉ ys → ∃ y, y ∈ ys ∧ conflict x y = true := by
  refine ⟨extend conflict vs xs, xs_sublist_extend conflict vs xs, ?_, ?_, ?_⟩
  · exact extend_preserves_independent conflict hsym vs xs hIndependent
  · exact extend_preserves_property conflict P hstep vs xs hP
  · exact extend_is_maximal conflict vs xs

#print axioms extend_to_maximal_preserving
