import Std

namespace Redraw59

inductive Phase where
  | red | blue | parking | other
  deriving DecidableEq, BEq, Repr

abbrev State (V : Type) := V → Phase

def Legal {V : Type} (adj : V → V → Prop) (s : State V) : Prop :=
  ∀ i j, adj i j → ¬ (s i = .blue ∧ s j = .red)

/-- A trace allows arbitrary values at the changed edge. In particular, no
    restriction to three named curves is imposed in the lower bound. -/
inductive Trace {V : Type} (adj : V → V → Prop) : State V → List V → State V → Prop where
  | nil {s} : Legal adj s → Trace adj s [] s
  | cons {s t u i ls} : Legal adj s → (∀ j, j ≠ i → t j = s j) →
      Trace adj t ls u → Trace adj s (i :: ls) u

theorem initial_legal {V : Type} {adj : V → V → Prop} {s t : State V} {ls : List V}
    (h : Trace adj s ls t) : Legal adj s := by
  cases h with
  | nil h => exact h
  | cons h _ _ => exact h

theorem unchanged {V : Type} {adj : V → V → Prop} {s t : State V} {ls : List V}
    (h : Trace adj s ls t) (v : V) (hv : v ∉ ls) : t v = s v := by
  induction h with
  | nil => rfl
  | @cons s t u i ls hleg hstep htail ih =>
    rw [ih (fun h => hv (List.mem_cons_of_mem _ h))]
    apply hstep
    intro eq
    apply hv
    simp [eq]

theorem each_moved {V : Type} {adj : V → V → Prop} {s t : State V} {ls : List V}
    (h : Trace adj s ls t) (hs : ∀ i, s i = .red) (ht : ∀ i, t i = .blue) :
    ∀ i, i ∈ ls := by
  intro i
  apply Classical.byContradiction
  intro hnot
  have he := unchanged h i hnot
  rw [hs, ht] at he
  cases he

/-- Adjacent labels cannot both occur only once when initial colors are red
    and final colors blue, even if intermediate values include `other`. -/
theorem adjacent_repeated {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (symm : ∀ i j, adj i j → adj j i)
    {s t : State V} {ls : List V} (h : Trace adj s ls t)
    (i j : V) (hij : adj i j) (hneq : i ≠ j)
    (si : s i = .red) (sj : s j = .red) (ti : t i = .blue) (tj : t j = .blue) :
    2 ≤ ls.count i ∨ 2 ≤ ls.count j := by
  induction h with
  | nil => simp_all
  | @cons s mid t a ls hleg hstep htail ih =>
    by_cases hai : a = i
    · subst a
      by_cases hi : i ∈ ls
      · left
        rw [List.count_cons_self]
        have := List.count_pos_iff.mpr hi
        omega
      · have hmi : mid i = .blue := (unchanged htail i hi).symm.trans ti
        have hmj : mid j = .red := (hstep j (Ne.symm hneq)).trans sj
        exact False.elim ((initial_legal htail) i j hij ⟨hmi, hmj⟩)
    · by_cases haj : a = j
      · subst a
        by_cases hj : j ∈ ls
        · right
          rw [List.count_cons_self]
          have := List.count_pos_iff.mpr hj
          omega
        · have hmj : mid j = .blue := (unchanged htail j hj).symm.trans tj
          have hmi : mid i = .red := (hstep i hneq).trans si
          exact False.elim ((initial_legal htail) j i (symm i j hij) ⟨hmj, hmi⟩)
      · rw [List.count_cons_of_ne hai, List.count_cons_of_ne haj]
        exact ih ((hstep i (Ne.symm hai)).trans si) ((hstep j (Ne.symm haj)).trans sj) ti tj

/-- The sum of occurrence counts over a duplicate-free list of labels is
    at most the length of the move sequence. -/
theorem sum_counts_le {V : Type} [DecidableEq V] (vs ls : List V)
    (hn : vs.Nodup) : (vs.map (fun v => ls.count v)).sum ≤ ls.length := by
  induction ls with
  | nil =>
    simp only [List.count_nil, List.length_nil, Nat.le_zero]
    induction vs with
    | nil => rfl
    | cons a vs ih => simp [ih (List.nodup_cons.mp hn).2]
  | cons a ls ih =>
    have hb : (vs.map (fun v => (a :: ls).count v)).sum ≤
        (vs.map (fun v => ls.count v)).sum + 1 := by
      induction vs with
      | nil => simp
      | cons v vs ihv =>
        simp only [List.nodup_cons] at hn
        by_cases hav : a = v
        · subst a
          have he : vs.map (fun w => (v :: ls).count w) = vs.map (fun w => ls.count w) := by
            apply List.map_congr_left
            intro w hw
            apply List.count_cons_of_ne
            intro he
            subst w
            exact hn.1 hw
          simp [he]
          omega
        · simp only [List.map_cons, List.sum_cons, List.count_cons_of_ne hav]
          have hh := ihv hn.2
          have hsmall : (vs.map (fun v => ls.count v)).sum ≤ ls.length := by
            simp only [List.map_cons, List.sum_cons] at ih
            omega
          have := hh hsmall
          omega
    simp only [List.length_cons]
    omega

/-- Count a baseline move for every label and one extra for each repeated
    label. -/
theorem count_baseline {V : Type} [DecidableEq V] (vs ls : List V)
    (hpos : ∀ v ∈ vs, v ∈ ls) :
    vs.length + (vs.filter (fun v => decide (2 ≤ ls.count v))).length ≤
      (vs.map (fun v => ls.count v)).sum := by
  induction vs with
  | nil => simp
  | cons a vs ih =>
    have h1 : 0 < ls.count a := List.count_pos_iff.mpr (hpos a (by simp))
    have h2 := ih (fun v hv => hpos v (List.mem_cons_of_mem _ hv))
    by_cases h : 2 ≤ ls.count a
    · simp [h]
      omega
    · simp [h]
      omega

def Repeated {V : Type} [DecidableEq V] (vs ls : List V) : List V :=
  vs.filter (fun v => decide (2 ≤ ls.count v))

/-- Full lower-bound core: any legal trace produces a duplicate-free vertex
    cover of size at most length(trace)-number of labels. -/
theorem lower_bound {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (symm : ∀ i j, adj i j → adj j i) (loopless : ∀ i, ¬ adj i i)
    (vs : List V) (hn : vs.Nodup) (all : ∀ i, i ∈ vs)
    {s t : State V} {ls : List V} (h : Trace adj s ls t)
    (hs : ∀ i, s i = .red) (ht : ∀ i, t i = .blue) :
    (Repeated vs ls).Nodup ∧
    (∀ i j, adj i j → i ∈ Repeated vs ls ∨ j ∈ Repeated vs ls) ∧
    vs.length + (Repeated vs ls).length ≤ ls.length := by
  refine ⟨hn.filter _, ?_, ?_⟩
  · intro i j hij
    have hne : i ≠ j := by
      intro he
      subst j
      exact loopless i hij
    have hrep := adjacent_repeated symm h i j hij hne (hs i) (hs j) (ht i) (ht j)
    simpa [Repeated, all] using hrep
  · exact Nat.le_trans (count_baseline vs ls (fun i _ => each_moved h hs ht i))
      (sum_counts_le vs ls hn)

/-- Concatenation of legal traces. -/
theorem Trace.append {V : Type} {adj : V → V → Prop} {s t u : State V} {ls ms : List V}
    (h : Trace adj s ls t) (h' : Trace adj t ms u) : Trace adj s (ls ++ ms) u := by
  induction h with
  | nil => exact h'
  | cons hleg hstep _ ih => exact Trace.cons hleg hstep (ih h')

def paint {V : Type} [DecidableEq V] (xs : List V) (p : Phase) (s : State V) : State V :=
  fun v => if v ∈ xs then p else s v

@[simp] theorem paint_nil {V : Type} [DecidableEq V] (p : Phase) (s : State V) :
    paint [] p s = s := by
  funext v
  simp [paint]

theorem paint_cons {V : Type} [DecidableEq V] (a : V) (xs : List V) (p : Phase) (s : State V) :
    paint (a :: xs) p s = paint xs p (paint [a] p s) := by
  funext v
  by_cases hv : v ∈ xs <;> by_cases he : v = a <;> simp [paint, hv, he]

theorem paint_trace {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (xs : List V) (p : Phase) (s : State V)
    (h : ∀ ys : List V, (∀ v ∈ ys, v ∈ xs) → Legal adj (paint ys p s)) :
    Trace adj s xs (paint xs p s) := by
  induction xs generalizing s with
  | nil =>
    rw [paint_nil]
    exact Trace.nil (by simpa using h [] (by simp))
  | cons a xs ih =>
    rw [paint_cons]
    apply Trace.cons (t := paint [a] p s) (by simpa using h [] (by simp))
    · intro v hv
      simp [paint, hv]
    · apply ih
      intro ys hys
      rw [← paint_cons]
      apply h
      intro v hv
      simp only [List.mem_cons] at hv ⊢
      exact hv.elim Or.inl (fun h => Or.inr (hys v h))

abbrev Red {V : Type} : State V := fun _ => .red
abbrev Blue {V : Type} : State V := fun _ => .blue

/-- For any Boolean vertex cover, explicit parking, independent-set, and
    finishing phases give a legal trace of exactly n+|cover| moves. -/
theorem upper_bound {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (vs : List V) (all : ∀ i, i ∈ vs) (C : V → Bool)
    (cover : ∀ i j, adj i j → C i = true ∨ C j = true) :
    ∃ ls : List V, Trace adj (Red : State V) ls Blue ∧
      ls.length = vs.length + (vs.filter C).length := by
  let cs := vs.filter C
  let ws := vs.filter (fun v => ! C v)
  let s1 := paint cs .parking (Red : State V)
  let s2 := paint ws .blue s1
  have h1 : Trace adj (Red : State V) cs s1 := by
    apply paint_trace
    intro ys _ i j _ h
    unfold paint at h
    split at h <;> simp_all [Red]
  have hs1 (v : V) : s1 v = if C v then .parking else .red := by
    simp [s1, paint, cs, all, Red]
  have h2 : Trace adj s1 ws s2 := by
    apply paint_trace
    intro ys hy i j hij h
    have hci : C i = false := by
      by_cases hi : i ∈ ys
      · have := hy i hi
        simpa [ws, all] using this
      · have hb := h.1
        rw [paint] at hb
        simp [hi, hs1] at hb
        split at hb <;> contradiction
    have hcj : C j = false := by
      have hr := h.2
      by_cases hj : j ∈ ys
      · simp [paint, hj] at hr
      · simp [paint, hj, hs1] at hr
        by_cases hc : C j = true <;> simp_all
    cases cover i j hij with
    | inl h => simp_all
    | inr h => simp_all
  have hs2 (v : V) : s2 v = if C v then .parking else .blue := by
    by_cases h : C v = true <;> simp [s2, paint, ws, all, h, hs1]
  have h3 : Trace adj s2 cs (paint cs .blue s2) := by
    apply paint_trace
    intro ys _ i j _ h
    have hr := h.2
    by_cases hj : j ∈ ys
    · simp [paint, hj] at hr
    · simp [paint, hj, hs2] at hr
      split at hr <;> contradiction
  have hf : paint cs .blue s2 = Blue := by
    funext v
    by_cases h : C v = true <;> simp [paint, cs, all, hs2, h, Blue]
  rw [hf] at h3
  refine ⟨cs ++ ws ++ cs, (h1.append h2).append h3, ?_⟩
  have hlen : vs.length = cs.length + ws.length := by
    simpa [cs, ws, List.countP_eq_length_filter] using (List.length_eq_countP_add_countP C (l := vs))
  simp only [List.length_append]
  change cs.length + ws.length + cs.length = vs.length + cs.length
  omega

#print axioms adjacent_repeated
#print axioms sum_counts_le
#print axioms lower_bound
#print axioms upper_bound

end Redraw59
