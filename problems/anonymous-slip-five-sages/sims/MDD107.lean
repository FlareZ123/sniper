import Std.Tactic

def tableChild107 {C : Type} [DecidableEq C] (rows : List (List C)) (c : C) : List (List C) :=
  rows.filterMap (fun w => match w with
    | [] => none
    | a :: tail => if a=c then some tail else none)

theorem tableChild_mem {C : Type} [DecidableEq C] (rows : List (List C))
    (c : C) (w : List C) : w ∈ tableChild107 rows c ↔ c :: w ∈ rows := by
  unfold tableChild107
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨x,hx,he⟩
    cases x with
    | nil => simp at he
    | cons a t =>
      by_cases h : a=c
      · subst a
        simp at he
        subst t
        exact hx
      · simp [h] at he
  · intro h
    exact ⟨c::w,h,by simp⟩

def tableAccept107 {C : Type} [DecidableEq C] (rows : List (List C)) : List C → Prop
  | [] => [] ∈ rows
  | c::w => tableAccept107 (tableChild107 rows c) w

theorem tableAccept_exact {C : Type} [DecidableEq C] (rows : List (List C)) (w : List C) :
    tableAccept107 rows w ↔ w ∈ rows := by
  induction w generalizing rows with
  | nil => rfl
  | cons c w ih =>
    rw [tableAccept107, ih, tableChild_mem]

theorem mdd_path_extension {S C : Type} (n : Nat)
    (w : Fin n → C) (p : Fin (n+1) → S)
    (step : Fin n → S → C → Option S) (root terminal : S)
    (hroot : p 0 = root) (hterm : p (Fin.last n) = terminal)
    (hstep : ∀ i, step i (p i.castSucc) (w i) = some (p i.succ)) :
    ∃ (live : Fin (n+1) → S → Prop) (edge : Fin n → S → C → S → Prop),
      live 0 root ∧ live (Fin.last n) terminal ∧
      (∀ j, ∃ s, live j s ∧ ∀ t, live j t → t=s) ∧
      (∀ i s c, live i.castSucc s → c=w i →
        ∃ t, step i s c=some t ∧ live i.succ t) ∧
      (∀ i s c t, edge i s c t ↔ live i.castSucc s ∧ c=w i ∧ step i s c=some t) ∧
      (∀ i s c t, edge i s c t → live i.succ t) ∧
      (∀ i t, live i.succ t → ∃ s c, edge i s c t) := by
  refine ⟨fun i s => s=p i, fun i s c t => s=p i.castSucc ∧ c=w i ∧ step i s c=some t, ?_⟩
  refine ⟨hroot.symm,hterm.symm,?_,?_,?_,?_,?_⟩
  · intro j
    exact ⟨p j,rfl,fun _ h => h⟩
  · intro i s c hs hc
    change s=p i.castSucc at hs
    subst s
    subst c
    exact ⟨p i.succ,hstep i,rfl⟩
  · intros
    rfl
  · intro i s c t h
    rcases h with ⟨hs,hc,he⟩
    subst s
    subst c
    rw [hstep i] at he
    exact (Option.some.inj he).symm
  · intro i t ht
    change t=p i.succ at ht
    subst t
    exact ⟨p i.castSucc,w i,rfl,rfl,hstep i⟩

theorem prefix_one_hot (n chosen : Nat) (hn : 2 ≤ n) (_hc : chosen < n) :
    (0=chosen → chosen ≤ 0) ∧
    (n-1=chosen → ¬ chosen ≤ n-2) ∧
    (∀ i : Nat, i=chosen → chosen ≤ i) ∧
    (∀ i : Nat, chosen ≤ i → chosen ≤ i+1) ∧
    (∀ i : Nat, i+1=chosen → ¬ chosen ≤ i) := by
  constructor
  · omega
  constructor
  · omega
  constructor
  · intro i
    omega
  constructor
  · intro i
    omega
  · intro i
    omega

#print axioms tableChild_mem
#print axioms tableAccept_exact
#print axioms mdd_path_extension
#print axioms prefix_one_hot
