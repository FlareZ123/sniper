import Std

/-!
Generic kernel audit of the rank-game logic, Agent45, 2026-12-04.

This file does NOT formalize projective planes, their real representation,
minimum-circuit classification, or geometric selector lemmas. Those are the
explicit `Structural` hypotheses below. It formalizes the natural-number
defect induction and the one-step certified-budget strategy from those local
hypotheses. No project-specific axioms, `sorry`, or `native_decide` are used.
-/

namespace RankGameAudit

universe u v w

structure Model where
  State : Type u
  Action : State → Type v
  Reply : (s : State) → Action s → Type w
  next : (s : State) → (a : Action s) → Reply s a → State
  terminal : State → Prop
  card : State → Nat
  rank : State → Nat
  singletonComplete : State → Prop
  minimumCircuit : State → Prop

def defect (M : Model) (s : M.State) : Nat := M.card s - M.rank s
def StrongDrop (M : Model) (s t : M.State) : Prop := M.rank t + 2 ≤ M.rank s
def Tight (M : Model) (s t : M.State) : Prop := M.rank t + 1 = M.rank s

inductive Force (M : Model) : Nat → M.State → Prop
  | done {n : Nat} {s : M.State} (h : M.terminal s) : Force M n s
  | step {n : Nat} {s : M.State} (a : M.Action s)
      (h : ∀ b : M.Reply s a, Force M n (M.next s a b)) : Force M (n + 1) s

theorem force_mono {M : Model} {k l : Nat} {s : M.State}
    (h : Force M k s) (hle : k ≤ l) : Force M l s := by
  induction h generalizing l with
  | done ht => exact Force.done ht
  | @step n s a hs ih =>
      cases l with
      | zero => omega
      | succ l =>
          apply Force.step a
          intro b
          exact ih b (by omega)

/-- Local structural hypotheses supplied analytically by the geometry. -/
structure Structural (M : Model) : Prop where
  rank_le_card : ∀ s, M.rank s ≤ M.card s
  terminal_rank : ∀ s, M.terminal s ↔ M.rank s = 0
  zero_singleton : ∀ s, M.rank s = 0 → M.singletonComplete s
  singleton_defect : ∀ s, M.singletonComplete s → defect M s = 0
  minimum_defect : ∀ s, M.minimumCircuit s → defect M s = 1
  reply_nonempty : ∀ s a, Nonempty (M.Reply s a)
  rank_selector : ∀ s, ¬ M.terminal s →
    ∃ a : M.Action s, ∀ b : M.Reply s a, M.rank (M.next s a b) + 1 ≤ M.rank s
  independent_selector : ∀ s, ¬ M.terminal s → defect M s = 0 →
    ¬ M.singletonComplete s →
    ∃ a : M.Action s, ∀ b : M.Reply s a, StrongDrop M s (M.next s a b)
  defect_one_selector : ∀ s, ¬ M.terminal s → defect M s = 1 →
    ¬ M.minimumCircuit s →
    ∃ a : M.Action s, ∀ b : M.Reply s a,
      StrongDrop M s (M.next s a b) ∨
      (Tight M s (M.next s a b) ∧ defect M (M.next s a b) = 0 ∧
       ¬ M.singletonComplete (M.next s a b))
  higher_selector : ∀ s, ¬ M.terminal s → 2 ≤ defect M s →
    ∃ a : M.Action s, ∀ b : M.Reply s a,
      StrongDrop M s (M.next s a b) ∨
      (Tight M s (M.next s a b) ∧ M.card (M.next s a b) + 2 ≤ M.card s ∧
       ¬ M.singletonComplete (M.next s a b) ∧ ¬ M.minimumCircuit (M.next s a b))

theorem singleton_independent {M : Model} (H : Structural M) (s : M.State)
    (hs : M.singletonComplete s) : M.card s = M.rank s := by
  have h := H.singleton_defect s hs
  have hc := H.rank_le_card s
  unfold defect at h
  omega

theorem minimum_defect_exact {M : Model} (H : Structural M) (s : M.State)
    (hm : M.minimumCircuit s) : M.card s = M.rank s + 1 := by
  have h := H.minimum_defect s hm
  unfold defect at h
  omega

theorem positive_rank_of_not_singleton {M : Model} (H : Structural M)
    {s : M.State} (hs : ¬ M.singletonComplete s) : 0 < M.rank s := by
  by_cases h : M.rank s = 0
  · exact False.elim (hs (H.zero_singleton s h))
  · omega

/-- Every reply family is nonempty; a zero budget cannot hide a vacuous move. -/
theorem force_from_budget {M : Model} (B : M.State → Nat)
    (hne : ∀ s a, Nonempty (M.Reply s a))
    (hstep : ∀ s, ¬ M.terminal s →
      ∃ a : M.Action s, ∀ b : M.Reply s a, B (M.next s a b) + 1 ≤ B s)
    (s : M.State) : Force M (B s) s := by
  have auxiliary : ∀ k : Nat, ∀ t : M.State, B t = k → Force M k t := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
        intro t ht
        by_cases hd : M.terminal t
        · exact Force.done hd
        obtain ⟨a, ha⟩ := hstep t hd
        cases k with
        | zero =>
            obtain ⟨b⟩ := hne t a
            have hb := ha b
            omega
        | succ k =>
            apply Force.step a
            intro b
            have hb := ha b
            have hsmall : B (M.next t a b) < k + 1 := by omega
            have child := ih (B (M.next t a b)) hsmall (M.next t a b) rfl
            exact force_mono child (by omega)
  exact auxiliary (B s) s rfl

theorem rank_bound {M : Model} (H : Structural M) (s : M.State) :
    Force M (M.rank s) s :=
  force_from_budget M.rank H.reply_nonempty H.rank_selector s

theorem defect_decreases {M : Model} (H : Structural M) {s t : M.State}
    (hc : M.card t + 2 ≤ M.card s) (hr : Tight M s t) :
    defect M t < defect M s := by
  have hs := H.rank_le_card s
  have ht := H.rank_le_card t
  unfold Tight at hr
  unfold defect
  omega

theorem saving_step {M : Model} {s : M.State} (a : M.Action s)
    (hr : 2 ≤ M.rank s)
    (h : ∀ b : M.Reply s a, Force M (M.rank s - 2) (M.next s a b)) :
    Force M (M.rank s - 1) s := by
  have heq : M.rank s - 1 = (M.rank s - 2) + 1 := by omega
  rw [heq]
  exact Force.step a h

/-- The original proof's saving implication, proved by strong induction on defect. -/
theorem saving_by_defect {M : Model} (H : Structural M) (s : M.State)
    (hsc : ¬ M.singletonComplete s) (hmc : ¬ M.minimumCircuit s) :
    Force M (M.rank s - 1) s := by
  have auxiliary : ∀ d : Nat, ∀ t : M.State, defect M t = d →
      ¬ M.singletonComplete t → ¬ M.minimumCircuit t →
      Force M (M.rank t - 1) t := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
        intro t hd hns hnm
        by_cases hdone : M.terminal t
        · exact Force.done hdone
        by_cases hzero : d = 0
        · obtain ⟨a, ha⟩ := H.independent_selector t hdone (by omega) hns
          obtain ⟨b0⟩ := H.reply_nonempty t a
          have hbase := ha b0
          have hr : 2 ≤ M.rank t := by unfold StrongDrop at hbase; omega
          apply saving_step a hr
          intro b
          have hb := ha b
          apply force_mono (rank_bound H (M.next t a b))
          unfold StrongDrop at hb
          omega
        by_cases hone : d = 1
        · obtain ⟨a, ha⟩ := H.defect_one_selector t hdone (by omega) hnm
          obtain ⟨b0⟩ := H.reply_nonempty t a
          have hr : 2 ≤ M.rank t := by
            rcases ha b0 with hdrop | ⟨htight, _, hnsc⟩
            · unfold StrongDrop at hdrop; omega
            · have hp := positive_rank_of_not_singleton H hnsc
              unfold Tight at htight
              omega
          apply saving_step a hr
          intro b
          rcases ha b with hdrop | ⟨htight, hdef, hnsc⟩
          · apply force_mono (rank_bound H (M.next t a b))
            unfold StrongDrop at hdrop
            omega
          · have hnmc : ¬ M.minimumCircuit (M.next t a b) := by
              intro hm
              have hx := H.minimum_defect (M.next t a b) hm
              omega
            have child := ih (defect M (M.next t a b)) (by omega)
              (M.next t a b) rfl hnsc hnmc
            apply force_mono child
            unfold Tight at htight
            omega
        · have hhigh : 2 ≤ defect M t := by omega
          obtain ⟨a, ha⟩ := H.higher_selector t hdone hhigh
          obtain ⟨b0⟩ := H.reply_nonempty t a
          have hr : 2 ≤ M.rank t := by
            rcases ha b0 with hdrop | ⟨htight, _, hnsc, _⟩
            · unfold StrongDrop at hdrop; omega
            · have hp := positive_rank_of_not_singleton H hnsc
              unfold Tight at htight
              omega
          apply saving_step a hr
          intro b
          rcases ha b with hdrop | ⟨htight, hcard, hnsc, hnmc⟩
          · apply force_mono (rank_bound H (M.next t a b))
            unfold StrongDrop at hdrop
            omega
          · have hsmall := defect_decreases H hcard htight
            have child := ih (defect M (M.next t a b)) (by omega)
              (M.next t a b) rfl hnsc hnmc
            apply force_mono child
            unfold Tight at htight
            omega
  exact auxiliary (defect M s) s rfl hsc hmc

theorem dependent_saving {M : Model} (H : Structural M) (s : M.State)
    (hd : 0 < defect M s) (hm : ¬ M.minimumCircuit s) :
    Force M (M.rank s - 1) s := by
  have hs : ¬ M.singletonComplete s := by
    intro hsc
    have hzero := H.singleton_defect s hsc
    omega
  exact saving_by_defect H s hs hm

noncomputable def certifiedBound (M : Model) (s : M.State) : Nat := by
  classical
  exact if M.singletonComplete s ∨ M.minimumCircuit s then M.rank s else M.rank s - 1

theorem bound_le_rank (M : Model) (s : M.State) : certifiedBound M s ≤ M.rank s := by
  classical
  unfold certifiedBound
  split <;> omega

theorem bound_of_good {M : Model} {s : M.State}
    (hs : ¬ M.singletonComplete s) (hm : ¬ M.minimumCircuit s) :
    certifiedBound M s = M.rank s - 1 := by
  classical
  simp [certifiedBound, hs, hm]

theorem bound_of_terminal {M : Model} (H : Structural M) {s : M.State}
    (ht : M.terminal s) : certifiedBound M s = 0 := by
  have hr := (H.terminal_rank s).mp ht
  have hb := bound_le_rank M s
  omega

theorem empty_state {M : Model} (H : Structural M) (s : M.State)
    (hc : M.card s = 0) : certifiedBound M s = 0 ∧ Force M 0 s := by
  have hle := H.rank_le_card s
  have hr : M.rank s = 0 := by omega
  have ht := (H.terminal_rank s).mpr hr
  exact ⟨bound_of_terminal H ht, Force.done ht⟩

theorem certified_force_by_defect {M : Model} (H : Structural M) (s : M.State) :
    Force M (certifiedBound M s) s := by
  classical
  by_cases h : M.singletonComplete s ∨ M.minimumCircuit s
  · simpa [certifiedBound, h] using rank_bound H s
  · have hs : ¬ M.singletonComplete s := fun hs => h (Or.inl hs)
    have hm : ¬ M.minimumCircuit s := fun hm => h (Or.inr hm)
    simpa [certifiedBound, h] using saving_by_defect H s hs hm

theorem bound_step_of_drop {M : Model} {s t : M.State}
    (hs : ¬ M.singletonComplete s) (hm : ¬ M.minimumCircuit s)
    (hd : StrongDrop M s t) : certifiedBound M t + 1 ≤ certifiedBound M s := by
  rw [bound_of_good hs hm]
  have hb := bound_le_rank M t
  unfold StrongDrop at hd
  omega

theorem bound_step_of_tight {M : Model} (H : Structural M) {s t : M.State}
    (hs : ¬ M.singletonComplete s) (hm : ¬ M.minimumCircuit s)
    (hts : ¬ M.singletonComplete t) (htm : ¬ M.minimumCircuit t)
    (ht : Tight M s t) : certifiedBound M t + 1 ≤ certifiedBound M s := by
  rw [bound_of_good hs hm, bound_of_good hts htm]
  have hp := positive_rank_of_not_singleton H hts
  unfold Tight at ht
  omega

/-- Constructive one-step Bellman super-solution; no minimum over an infinite type. -/
theorem certified_selector {M : Model} (H : Structural M) (s : M.State)
    (ht : ¬ M.terminal s) :
    ∃ a : M.Action s, ∀ b : M.Reply s a,
      certifiedBound M (M.next s a b) + 1 ≤ certifiedBound M s := by
  classical
  by_cases hbad : M.singletonComplete s ∨ M.minimumCircuit s
  · obtain ⟨a, ha⟩ := H.rank_selector s ht
    refine ⟨a, ?_⟩
    intro b
    have hb := bound_le_rank M (M.next s a b)
    have hr := ha b
    have hcurrent : certifiedBound M s = M.rank s := by simp [certifiedBound, hbad]
    rw [hcurrent]
    omega
  have hs : ¬ M.singletonComplete s := fun h => hbad (Or.inl h)
  have hm : ¬ M.minimumCircuit s := fun h => hbad (Or.inr h)
  by_cases hzero : defect M s = 0
  · obtain ⟨a, ha⟩ := H.independent_selector s ht hzero hs
    exact ⟨a, fun b => bound_step_of_drop hs hm (ha b)⟩
  by_cases hone : defect M s = 1
  · obtain ⟨a, ha⟩ := H.defect_one_selector s ht hone hm
    refine ⟨a, ?_⟩
    intro b
    rcases ha b with hd | ⟨htight, hdef, hnsc⟩
    · exact bound_step_of_drop hs hm hd
    · have hnmc : ¬ M.minimumCircuit (M.next s a b) := by
        intro hc
        have hx := H.minimum_defect (M.next s a b) hc
        omega
      exact bound_step_of_tight H hs hm hnsc hnmc htight
  · have hh : 2 ≤ defect M s := by omega
    obtain ⟨a, ha⟩ := H.higher_selector s ht hh
    refine ⟨a, ?_⟩
    intro b
    rcases ha b with hd | ⟨htight, _, hnsc, hnmc⟩
    · exact bound_step_of_drop hs hm hd
    · exact bound_step_of_tight H hs hm hnsc hnmc htight

/-- Independent budget-induction derivation from the one-step selector. -/
theorem certified_force_by_budget {M : Model} (H : Structural M) (s : M.State) :
    Force M (certifiedBound M s) s :=
  force_from_budget (certifiedBound M) H.reply_nonempty (certified_selector H) s

theorem initial_saving {M : Model} (H : Structural M) (s : M.State) (v : Nat)
    (hr : M.rank s = v + 1) (hs : ¬ M.singletonComplete s)
    (hm : ¬ M.minimumCircuit s) : Force M v s := by
  have h := saving_by_defect H s hs hm
  simpa [hr] using h

/-- The full-plane numerical input: card=2v and rank=v+1 imply a v-move budget. -/
theorem full_state_bound {M : Model} (H : Structural M) (s : M.State) (v : Nat)
    (hv : 3 ≤ v) (hc : M.card s = 2 * v) (hr : M.rank s = v + 1) :
    Force M v s := by
  have hdef : 2 ≤ defect M s := by unfold defect; omega
  have hs : ¬ M.singletonComplete s := by
    intro hsc
    have hzero := H.singleton_defect s hsc
    omega
  have hm : ¬ M.minimumCircuit s := by
    intro hmc
    have hone := H.minimum_defect s hmc
    omega
  exact initial_saving H s v hr hs hm

#print axioms force_mono
#print axioms force_from_budget
#print axioms rank_bound
#print axioms defect_decreases
#print axioms saving_by_defect
#print axioms dependent_saving
#print axioms empty_state
#print axioms certified_selector
#print axioms certified_force_by_defect
#print axioms certified_force_by_budget
#print axioms initial_saving
#print axioms full_state_bound

#check saving_by_defect
#check dependent_saving
#check certified_selector
#check certified_force_by_budget
#check full_state_bound

end RankGameAudit
