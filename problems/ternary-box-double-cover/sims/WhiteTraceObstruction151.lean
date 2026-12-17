import Std

/-! Independent universal certificate for White's primitive-wall proof,
    Section 4.3: proper Boolean subcubes from coordinatewise-distinct
    ternary words cannot partition a cube in two or three traces.
    No dimension bound, arithmetic volume argument, or native_decide. -/
namespace WhiteTrace151

variable {I : Type}

abbrev Constraint (I : Type) := I → Option Bool

def Fits (c : Constraint I) (x : I → Bool) : Prop :=
  ∀ i, c i = none ∨ c i = some (x i)

def Disjoint (c d : Constraint I) : Prop :=
  ∀ x, ¬ (Fits c x ∧ Fits d x)

def Different (c d : Constraint I) : Prop := ∀ i, c i ≠ d i

def Opposed (c d : Constraint I) (i : I) : Prop :=
  ∃ b : Bool, c i = some b ∧ d i = some (!b)

theorem disjoint_has_opposed (c d : Constraint I) (h : Disjoint c d) :
    ∃ i, Opposed c d i := by
  classical
  by_cases hn : ∃ i, Opposed c d i
  · exact hn
  · exfalso
    let x : I → Bool := fun i => (c i).getD ((d i).getD false)
    apply h x
    constructor
    · intro i
      unfold x
      cases hc : c i <;> simp
    · intro i
      unfold x
      cases hc : c i with
      | none => cases hd : d i <;> simp
      | some a =>
        cases hd : d i with
        | none => simp
        | some b =>
          cases a <;> cases b <;> simp_all [Opposed]
          all_goals exact False.elim (hn ⟨i, _, hc, hd⟩)

theorem excludes_of_opposite (c : Constraint I) (x : I → Bool)
    (i : I) (b : Bool) (hc : c i = some b) (hx : x i = !b) : ¬ Fits c x := by
  intro h
  have hi := h i
  cases b <;> simp_all

variable [DecidableEq I]

theorem two_trace_obstruction (c d : Constraint I)
    (large : ∀ i : I, ∃ j : I, j ≠ i)
    (hdiff : Different c d) (hdisj : Disjoint c d) :
    ∃ x : I → Bool, ¬ Fits c x ∧ ¬ Fits d x := by
  obtain ⟨i, b, hc, hd⟩ := disjoint_has_opposed c d hdisj
  obtain ⟨j, hji⟩ := large i
  cases hjc : c j with
  | none =>
    cases hjd : d j with
    | none => exact False.elim (hdiff j (hjc.trans hjd.symm))
    | some a =>
      let x : I → Bool := fun k => if k = i then !b else if k = j then !a else false
      refine ⟨x, excludes_of_opposite c x i b hc ?_, excludes_of_opposite d x j a hjd ?_⟩
      · simp [x]
      · simp [x, hji]
  | some a =>
    let x : I → Bool := fun k => if k = i then b else if k = j then !a else false
    refine ⟨x, excludes_of_opposite c x j a hjc ?_, excludes_of_opposite d x i (!b) hd ?_⟩
    · simp [x, hji]
    · simp [x]

theorem three_trace_obstruction (c d e : Constraint I)
    (hcd : Different c d) (hde : Different d e) (hce : Different c e)
    (Dcd : Disjoint c d) (Dde : Disjoint d e) (Dec : Disjoint e c) :
    ∃ x : I → Bool, ¬ Fits c x ∧ ¬ Fits d x ∧ ¬ Fits e x := by
  obtain ⟨i, a, ci, di⟩ := disjoint_has_opposed c d Dcd
  obtain ⟨j, b, dj, ej⟩ := disjoint_has_opposed d e Dde
  obtain ⟨k, t, ek, ck⟩ := disjoint_has_opposed e c Dec
  have hij : i ≠ j := by
    intro H; subst j
    have H1 := hce i
    cases a <;> cases b <;> simp_all
  have hik : i ≠ k := by
    intro H; subst k
    have H1 := hde i
    cases a <;> cases t <;> simp_all
  have hjk : j ≠ k := by
    intro H; subst k
    have H1 := hcd j
    cases b <;> cases t <;> simp_all
  let x : I → Bool := fun l => if l = i then !a else if l = j then !b else if l = k then !t else false
  refine ⟨x, excludes_of_opposite c x i a ci ?_, excludes_of_opposite d x j b dj ?_, excludes_of_opposite e x k t ek ?_⟩
  · simp [x]
  · simp [x, Ne.symm hij]
  · simp [x, Ne.symm hik, Ne.symm hjk]

omit [DecidableEq I] in
theorem single_trace_cover (c : Constraint I) (h : ∀ x, Fits c x) :
    ∀ i, c i = none := by
  intro i
  cases hi : c i with
  | none => rfl
  | some b => exact False.elim (excludes_of_opposite c (fun _ => !b) i b hi rfl (h _))

#print axioms disjoint_has_opposed
#print axioms two_trace_obstruction
#print axioms three_trace_obstruction
#print axioms single_trace_cover

end WhiteTrace151
