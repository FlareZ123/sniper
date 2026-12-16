import Std

namespace FrontierExtension52

universe u v w z
variable {Copy : Type u} {Edge : Type v} {Path : Type w} {Comp : Type z}

-- A finite collection of currently live original edge slots, abstracted by
-- its ownership map into open paths (and newly introduced copy edges).
def Bad (edge : Copy → Edge) (own : Copy → Path) : Prop :=
  ∃ x y, x ≠ y ∧ edge x = edge y ∧ own x = own y

def Conflict (edge : Copy → Edge) (own : Copy → Path) (p q : Path) : Prop :=
  p ≠ q ∧ ∃ x y, x ≠ y ∧ edge x = edge y ∧ own x = p ∧ own y = q

-- A merge has no duplicate original edge exactly when it identifies no
-- pair of conflicting old components. This is the lossless state rule.
theorem merge_noDuplicate_iff (edge : Copy → Edge) (own : Copy → Path)
    (merge : Path → Comp) (valid : ¬ Bad edge own) :
    ¬ Bad edge (merge ∘ own) ↔
      ∀ p q, Conflict edge own p q → merge p ≠ merge q := by
  constructor
  · intro h p q hc hm
    rcases hc with ⟨_, x, y, hxy, he, hx, hy⟩
    apply h
    exact ⟨x, y, hxy, he, by simpa [Function.comp_def, hx, hy] using hm⟩
  · intro h hbad
    rcases hbad with ⟨x, y, hxy, he, hm⟩
    have hp : own x ≠ own y := by
      intro hp
      exact valid ⟨x, y, hxy, he, hp⟩
    exact h (own x) (own y) ⟨hp, x, y, hxy, he, rfl, rfl⟩ hm

-- Exact propagation of conflict edges between different resulting components.
theorem merge_conflict_iff (edge : Copy → Edge) (own : Copy → Path)
    (merge : Path → Comp) (a b : Comp) :
    Conflict edge (merge ∘ own) a b ↔
      a ≠ b ∧ ∃ p q, Conflict edge own p q ∧ merge p = a ∧ merge q = b := by
  constructor
  · intro h
    rcases h with ⟨hab, x, y, hxy, he, hx, hy⟩
    have hne : own x ≠ own y := by
      intro hh
      apply hab
      calc
        a = merge (own x) := hx.symm
        _ = merge (own y) := congrArg merge hh
        _ = b := hy
    exact ⟨hab, own x, own y, ⟨hne, x, y, hxy, he, rfl, rfl⟩, hx, hy⟩
  · intro h
    rcases h with ⟨hab, p, q, ⟨_, x, y, hxy, he, hx, hy⟩, ha, hb⟩
    exact ⟨hab, x, y, hxy, he, by simpa [Function.comp_def, hx] using ha,
      by simpa [Function.comp_def, hy] using hb⟩

-- OR propagation of marked old paths, with no identity information needed.
def Marked (tracked : Copy → Prop) (own : Copy → Path) (p : Path) : Prop :=
  ∃ x, tracked x ∧ own x = p

theorem merge_mark_iff (tracked : Copy → Prop) (own : Copy → Path)
    (merge : Path → Comp) (a : Comp) :
    Marked tracked (merge ∘ own) a ↔
      ∃ p, Marked tracked own p ∧ merge p = a := by
  constructor
  · intro ⟨x, ht, hm⟩
    exact ⟨own x, ⟨x, ht, rfl⟩, hm⟩
  · intro ⟨p, ⟨x, ht, hx⟩, hm⟩
    exact ⟨x, ht, by simpa [Function.comp_def, hx] using hm⟩

-- A closed component is isolated under every later merge. Consequently,
-- dropping a conflict involving it cannot hide a new duplicate.
theorem closed_conflict_irrelevant (merge : Path → Comp)
    (closed : Path → Prop) (isolated : ∀ p q, closed p → p ≠ q → merge p ≠ merge q)
    (p q : Path) (hneq : p ≠ q) (hc : closed p ∨ closed q) : merge p ≠ merge q := by
  rcases hc with hc | hc
  · exact isolated p q hc hneq
  · exact Ne.symm (isolated q p hc (Ne.symm hneq))

-- The stable-set part of the ordinal deletion criterion. A positive reach
-- relation represents a nonempty finite directed path through surviving
-- states; the analytic argument provides the actual path concatenation.
theorem stable_accepting_chain {S : Type u} (live accept : S → Prop)
    (reach : S → S → Prop)
    (stable : ∀ s, live s → ∃ t, live t ∧ accept t ∧ reach s t)
    (s : S) (hs : live s) :
    ∃ f : Nat → S, f 0 = s ∧ (∀ n, live (f n)) ∧
      (∀ n, accept (f (n+1)) ∧ reach (f n) (f (n+1))) := by
  classical
  let next : {x : S // live x} → {x : S // live x} := fun x =>
    ⟨Classical.choose (stable x.val x.property),
      (Classical.choose_spec (stable x.val x.property)).1⟩
  let seq : Nat → {x : S // live x} := Nat.rec ⟨s, hs⟩ (fun _ x => next x)
  refine ⟨fun n => (seq n).val, rfl, fun n => (seq n).property, ?_⟩
  intro n
  exact (Classical.choose_spec (stable (seq n).val (seq n).property)).2

-- An independent exact language analysis of the three-state nested-square
-- frontier automaton (state = number of marked paths). The finite transition
-- table itself is computed from original half-edge pairings in Python.
abbrev Letter := Bool × Bool -- selected, reflecting
abbrev Q := Fin 3

def good (a : Letter) : Bool := !a.1 || a.2

def allowed (q : Q) (a : Letter) (t : Q) : Prop :=
  if !a.1 then
    if q = 1 then t = 0 ∨ t = 1
    else if a.2 then t = 0 ∨ t = 1 else t = 0 ∨ t = 2
  else if a.2 then
    if q = 1 then t = 0 ∨ t = 1 else t = 1
  else
    if q = 1 then t = 1 else t = 2

def policy (q : Q) (a : Letter) : Q :=
  if !a.1 then 0
  else if a.2 then if q = 1 then 0 else 1
  else if q = 1 then 1 else 2

instance (q : Q) (a : Letter) (t : Q) : Decidable (allowed q a t) := by
  unfold allowed
  infer_instance

theorem policy_allowed : ∀ q : Q, ∀ a : Letter, allowed q a (policy q a) := by
  intro q a
  rcases a with ⟨s, r⟩
  cases s <;> cases r <;> revert q <;> decide

theorem bad_never_accepts : ∀ q t : Q, ∀ a : Letter,
    allowed q a t → t = 0 → good a = true := by
  intro q t a
  rcases a with ⟨s, r⟩
  cases s <;> cases r <;> revert q t <;> decide

theorem policy_good_progress : ∀ q : Q, ∀ a : Letter,
    good a = true → policy q a = 0 ∨ policy q a = 1 := by
  intro q a
  rcases a with ⟨s, r⟩
  cases s <;> cases r <;> revert q <;> decide

theorem policy_one_persists : ∀ a : Letter, policy 1 a = 0 ∨ policy 1 a = 1 := by
  intro a
  rcases a with ⟨s, r⟩
  cases s <;> cases r <;> decide

theorem policy_one_good : ∀ a : Letter, good a = true → policy 1 a = 0 := by
  intro a
  rcases a with ⟨s, r⟩
  cases s <;> cases r <;> decide

def InfOften (p : Nat → Prop) : Prop := ∀ n, ∃ m, n ≤ m ∧ p m

def runPolicy (word : Nat → Letter) : Nat → Q :=
  Nat.rec 0 (fun n q => policy q (word n))

theorem runPolicy_step (word : Nat → Letter) (n : Nat) :
    runPolicy word (n+1) = policy (runPolicy word n) (word n) := rfl

theorem no_accept_keeps_one (word : Nat → Letter) (m : Nat)
    (h1 : runPolicy word m = 1) (hn : ∀ k, m ≤ k → runPolicy word k ≠ 0) :
    ∀ d, runPolicy word (m+d) = 1 := by
  intro d
  induction d with
  | zero => simpa using h1
  | succ d ih =>
    rw [show m + (d+1) = (m+d)+1 by omega, runPolicy_step, ih]
    rcases policy_one_persists (word (m+d)) with h0 | h1
    · exfalso
      apply hn (m+d+1) (by omega)
      rw [runPolicy_step, ih, h0]
    · exact h1

theorem square_policy_accepts (word : Nat → Letter)
    (h : InfOften (fun n => good (word n) = true)) :
    InfOften (fun n => runPolicy word n = 0) := by
  intro n
  classical
  by_cases hn : ∃ m, n ≤ m ∧ runPolicy word m = 0
  · exact hn
  · exfalso
    have hn' : ∀ k, n ≤ k → runPolicy word k ≠ 0 := by
      intro k hk he
      exact hn ⟨k, hk, he⟩
    obtain ⟨m, hm, hg⟩ := h n
    have h1 : runPolicy word (m+1) = 1 := by
      rw [runPolicy_step]
      rcases policy_good_progress (runPolicy word m) (word m) hg with h0 | h1
      · exfalso
        apply hn' (m+1) (by omega)
        rw [runPolicy_step, h0]
      · exact h1
    obtain ⟨j, hj, hjg⟩ := h (m+1)
    have hj1 : runPolicy word j = 1 := by
      have hh := no_accept_keeps_one word (m+1) h1
        (fun k hk => hn' k (by omega)) (j-(m+1))
      simpa [Nat.add_sub_of_le hj] using hh
    apply hn' (j+1) (by omega)
    rw [runPolicy_step, hj1, policy_one_good (word j) hjg]

theorem square_accepting_iff (word : Nat → Letter) :
    (∃ f : Nat → Q, f 0 = 0 ∧
      (∀ n, allowed (f n) (word n) (f (n+1))) ∧ InfOften (fun n => f n = 0))
    ↔ InfOften (fun n => good (word n) = true) := by
  constructor
  · intro ⟨f, _, hr, ha⟩ n
    obtain ⟨m, hm, h0⟩ := ha (n+1)
    have hsucc : m-1+1 = m := by omega
    have hgood := bad_never_accepts (f (m-1)) (f (m-1+1)) (word (m-1))
      (hr (m-1)) (by simpa [hsucc] using h0)
    exact ⟨m-1, by omega, hgood⟩
  · intro h
    refine ⟨runPolicy word, rfl, ?_, square_policy_accepts word h⟩
    intro n
    rw [runPolicy_step]
    exact policy_allowed (runPolicy word n) (word n)

#print axioms merge_noDuplicate_iff
#print axioms merge_conflict_iff
#print axioms merge_mark_iff
#print axioms closed_conflict_irrelevant
#print axioms stable_accepting_chain
#print axioms square_accepting_iff

end FrontierExtension52
