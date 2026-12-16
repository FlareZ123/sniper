import Std

/-!
A global-order theorem for genuine insertion/deletion histories.

Every inserted label is fresh among all earlier inserted labels. Deletions can
remove any sublist, so a literal container pop is covered. No total order is
assumed: the theorem constructs a single duplicate-free list whose restrictions
are every actual container seen in the history. Container-class membership and
pop-width restrictions are intentionally absent; the order theorem holds for
all histories and hence for any restricted machine history.
-/
namespace CMachineGlobalOrder122

open List

/-- `seen` records all labels ever inserted; `cur` is the current container;
`history` is the reverse chronological list of actual containers. -/
inductive EditTrace : List Nat → List Nat → List (List Nat) → Prop
  | start : EditTrace [] [] [[]]
  | push {seen : List Nat} {left right : List Nat} {history : List (List Nat)}
      (run : EditTrace seen (left ++ right) history)
      (x : Nat) (fresh : x ∉ seen) :
      EditTrace (x :: seen) (left ++ x :: right) ((left ++ x :: right) :: history)
  | remove {seen cur : List Nat} {history : List (List Nat)}
      (run : EditTrace seen cur history) (next : List Nat) (deletion : next <+ cur) :
      EditTrace seen next (next :: history)

theorem current_mem_history {seen cur history} (run : EditTrace seen cur history) :
    cur ∈ history := by
  cases run <;> simp

theorem seen_nodup {seen cur history} (run : EditTrace seen cur history) :
    seen.Nodup := by
  induction run with
  | start => simp
  | push run x fresh ih => exact List.nodup_cons.mpr ⟨fresh, ih⟩
  | remove run next deletion ih => exact ih

/-- A new item inserted into a sublist can be inserted into its superlist
without changing the relative order of any item already in that superlist. -/
theorem lift_insertion {left right old : List Nat}
    (h : left ++ right <+ old) (x : Nat) :
    ∃ extended : List Nat,
      old <+ extended ∧ (left ++ x :: right) <+ extended ∧
      extended.Perm (x :: old) := by
  obtain ⟨a, b, rfl, ha, hb⟩ := List.append_sublist_iff.mp h
  refine ⟨a ++ x :: b, ?_, ?_, ?_⟩
  · exact (List.Sublist.refl a).append (List.sublist_cons_self x b)
  · exact ha.append (hb.cons_cons x)
  · exact List.perm_middle

/-- Every actual container in a finite fresh-insertion/deletion trace is a
sublist of one fixed order of exactly the labels that were ever inserted. -/
theorem global_order {seen cur history} (run : EditTrace seen cur history) :
    ∃ order : List Nat, order.Perm seen ∧ ∀ state ∈ history, state <+ order := by
  induction run with
  | start =>
      refine ⟨[], List.Perm.refl [], ?_⟩
      intro state h
      simp only [List.mem_singleton] at h
      subst state
      exact List.Sublist.refl []
  | @push seen left right history run x fresh ih =>
      obtain ⟨old, hperm, hh⟩ := ih
      have hcur : left ++ right <+ old := hh _ (current_mem_history run)
      obtain ⟨extended, hold, hnew, hext⟩ := lift_insertion hcur x
      refine ⟨extended, hext.trans (hperm.cons x), ?_⟩
      intro state hstate
      simp only [List.mem_cons] at hstate
      rcases hstate with hstate | hstate
      · subst state
        exact hnew
      · exact (hh state hstate).trans hold
  | @remove seen cur history run next deletion ih =>
      obtain ⟨order, hperm, hh⟩ := ih
      refine ⟨order, hperm, ?_⟩
      intro state hstate
      simp only [List.mem_cons] at hstate
      rcases hstate with hstate | hstate
      · subst state
        exact deletion.trans (hh cur (current_mem_history run))
      · exact hh state hstate

/-- In a duplicate-free total order, being a sublist is the same as being the
restriction to the sublist's label set. -/
theorem restriction_eq_of_sublist {state order : List Nat}
    (h : state <+ order) (hn : order.Nodup) :
    order.filter (fun x => state.contains x) = state := by
  have hs : state <+ order.filter (fun x => state.contains x) := by
    apply List.sublist_filter_iff.mpr
    refine ⟨state, h, ?_⟩
    symm
    apply List.filter_eq_self.mpr
    intro x hx
    simpa using hx
  have hf : (order.filter (fun x => state.contains x)).Nodup :=
    hn.sublist List.filter_sublist
  have hl : (order.filter (fun x => state.contains x)).length ≤ state.length := by
    apply hf.length_le_of_subset
    intro x hx
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  exact (hs.eq_of_length (Nat.le_antisymm hs.length_le hl)).symm

/-- Exact, nonvacuous global-order normal form for all finite edit traces. -/
theorem global_order_restrictions {seen cur history} (run : EditTrace seen cur history) :
    ∃ order : List Nat, order.Nodup ∧ order.Perm seen ∧
      ∀ state ∈ history, order.filter (fun x => state.contains x) = state := by
  obtain ⟨order, hp, hall⟩ := global_order run
  have hn : order.Nodup := hp.nodup_iff.mpr (seen_nodup run)
  refine ⟨order, hn, hp, ?_⟩
  intro state hs
  exact restriction_eq_of_sublist (hall state hs) hn

/-- Actual machine container histories, with increasing input labels. The
`Allowed` predicate may encode any container class. Output values are omitted
because the order theorem concerns only container snapshots, but the push,
pop-position, and bypass transitions are literal. -/
inductive MachineTrace (Allowed : List Nat → Prop) (s : Nat) :
    Nat → List Nat → List Nat → List (List Nat) → Prop
  | start : MachineTrace Allowed s 1 [] [] [[]]
  | push {next : Nat} {seen cur : List Nat} {history : List (List Nat)}
      (run : MachineTrace Allowed s next seen cur history)
      (i : Nat) (position : i ≤ cur.length)
      (legal : Allowed (cur.take i ++ next :: cur.drop i)) :
      MachineTrace Allowed s (next + 1) (next :: seen)
        (cur.take i ++ next :: cur.drop i)
        ((cur.take i ++ next :: cur.drop i) :: history)
  | pop {next : Nat} {seen cur : List Nat} {history : List (List Nat)}
      (run : MachineTrace Allowed s next seen cur history)
      (i : Nat) (present : i < cur.length) (accessible : i < s) :
      MachineTrace Allowed s next seen (cur.eraseIdx i) ((cur.eraseIdx i) :: history)
  | bypass {next : Nat} {seen cur : List Nat} {history : List (List Nat)}
      (run : MachineTrace Allowed s next seen cur history) :
      MachineTrace Allowed s (next + 1) seen cur (cur :: history)

theorem read_labels_are_smaller {Allowed s next seen cur history}
    (run : MachineTrace Allowed s next seen cur history) :
    ∀ x ∈ seen, x < next := by
  induction run with
  | start => simp
  | @push next seen cur history run i position legal ih =>
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · omega
      · exact Nat.lt_trans (ih x hx) (Nat.lt_succ_self next)
  | pop run i present accessible ih => exact ih
  | @bypass next seen cur history run ih =>
      intro x hx
      exact Nat.lt_trans (ih x hx) (Nat.lt_succ_self next)

theorem actual_history_is_edit_trace {Allowed s next seen cur history}
    (run : MachineTrace Allowed s next seen cur history) :
    EditTrace seen cur history := by
  induction run with
  | start => exact EditTrace.start
  | @push next seen cur history run i position legal ih =>
      have hf : next ∉ seen := by
        intro h
        have hn := read_labels_are_smaller run next h
        omega
      have hr : EditTrace seen (cur.take i ++ cur.drop i) history := by
        simpa using ih
      exact EditTrace.push hr next hf
  | pop run i present accessible ih =>
      exact EditTrace.remove ih _ (List.eraseIdx_sublist _ _)
  | bypass run ih =>
      exact EditTrace.remove ih _ (List.Sublist.refl _)

/-- The actual increasing-input machine has one static total order of all
pushed labels realizing every one of its container snapshots exactly. -/
theorem machine_global_order {Allowed s next seen cur history}
    (run : MachineTrace Allowed s next seen cur history) :
    ∃ order : List Nat, order.Nodup ∧ order.Perm seen ∧
      ∀ state ∈ history, order.filter (fun x => state.contains x) = state := by
  exact global_order_restrictions (actual_history_is_edit_trace run)

#print axioms current_mem_history
#print axioms seen_nodup
#print axioms lift_insertion
#print axioms global_order
#print axioms restriction_eq_of_sublist
#print axioms global_order_restrictions
#print axioms read_labels_are_smaller
#print axioms actual_history_is_edit_trace
#print axioms machine_global_order

end CMachineGlobalOrder122
