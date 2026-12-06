import Std

namespace Anchor46
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- Literal cophenetic matrices from A35. Rat is used for arithmetic;
-- the companion manuscript proves the same inequalities over R.
def a (i : Fin 4) : Rat := if i = 0 then 6 else if i = 3 then 0 else 1
def b (j : Fin 3) : Rat := if j = 1 then 2 else 1
def M (i j : Fin 4) : Rat := if i = j then a i else if i = 3 ∨ j = 3 then 22 else if i = 2 ∨ j = 2 then 18 else 11
def N (i j : Fin 3) : Rat := if i = j then b i else if i = 1 ∨ j = 1 then 9 else 7

def Feas (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4) : Prop :=
  (∀ i i', N (sigma i) (sigma i') ≤ M i i' + L) ∧
  (∀ j j', M (tau j) (tau j') ≤ N j j' + L) ∧
  (∀ i, M i (tau (sigma i)) ≤ a i + 2*L) ∧
  (∀ j, N j (sigma (tau j)) ≤ b j + 2*L)

def sig0 : Fin 4 → Fin 3 := fun _ => 0
def tau3 : Fin 3 → Fin 4 := fun _ => 3
def tauU : Fin 3 → Fin 4 := fun j => if j = 2 then 2 else 0

-- A finite validity audit checks both matrices directly.
theorem matrix_valid :
  (∀ i : Fin 4, ∀ j : Fin 4, M i j = M j i ∧ a i ≤ M i j ∧ (i ≠ j → a i < M i j)) ∧
  (∀ i j k : Fin 4, M i j ≤ max (M i k) (M k j)) ∧
  (∀ i : Fin 3, ∀ j : Fin 3, N i j = N j i ∧ b i ≤ N i j ∧ (i ≠ j → b i < N i j)) ∧
  (∀ i j k : Fin 3, N i j ≤ max (N i k) (N k j)) ∧
  (∀ i : Fin 4, i ≠ 3 → a 3 < a i) ∧ (∀ j : Fin 3, a 3 < b j) := by decide

theorem feasible_I : Feas (21/2) sig0 tau3 := by unfold Feas sig0 tau3; decide +kernel
theorem feasible_U : Feas 11 sig0 tauU := by unfold Feas sig0 tauU; decide +kernel
theorem feasible_A : Feas (23/2) sig0 tau3 := by unfold Feas sig0 tau3; decide +kernel

theorem N_le_nine : ∀ i j : Fin 3, N i j ≤ 9 := by decide
theorem M_to3 : ∀ i : Fin 4, i ≠ 3 → M i 3 = 22 ∧ M 3 i = 22 := by decide

theorem forced_const (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4)
    (hf : Feas L sigma tau) (hL : L < 13) (j0 : Fin 3) (h0 : tau j0 = 3) : ∀ j, tau j = 3 := by
  intro j
  by_cases hn : tau j = 3
  · exact hn
  · exfalso
    have hm := (M_to3 (tau j) hn).1
    have hb := hf.2.1 j j0
    have hN := N_le_nine j j0
    rw [h0, hm] at hb
    grind

theorem interleaving_lower (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4)
    (hf : Feas L sigma tau) : 21/2 ≤ L := by
  by_cases h : 21/2 ≤ L
  · exact h
  · have hL : L < 13 := by grind
    by_cases hh : tau (sigma 3) = 3
    · have hc := forced_const L sigma tau hf hL (sigma 3) hh
      have hb := hf.2.2.1 1
      rw [hc (sigma 1)] at hb
      have hm : M 1 3 = 22 := by decide
      have ha : a 1 = 1 := by decide
      rw [hm,ha] at hb
      grind
    · have hm := (M_to3 (tau (sigma 3)) hh).2
      have hb := hf.2.2.1 3
      have ha : a 3 = 0 := by decide
      rw [hm,ha] at hb
      grind

inductive Label where
  | x : Fin 4 → Label
  | y : Fin 3 → Label
  deriving DecidableEq, Repr

def repM (tau : Fin 3 → Fin 4) : Label → Fin 4
  | .x i => i
  | .y j => tau j

def repN (sigma : Fin 4 → Fin 3) : Label → Fin 3
  | .x i => sigma i
  | .y j => j

def boundM (t s : Rat) : Label → Rat
  | .x i => a i + 2*t
  | .y j => b j + t + s

def boundN (t s : Rat) : Label → Rat
  | .x i => a i + t + s
  | .y j => b j + 2*s

-- Pairwise incomparability from the two max-path matrix terms.
def Inc (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4) (t s : Rat) (u v : Label) : Prop :=
  (boundM t s u < M (repM tau u) (repM tau v) ∧ boundM t s v < M (repM tau u) (repM tau v)) ∨
  (boundN t s u < N (repN sigma u) (repN sigma v) ∧ boundN t s v < N (repN sigma u) (repN sigma v))

def Cap (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4) : Prop :=
  ∀ t s : Rat, 0 ≤ t → 0 ≤ s → t+s=L → ∀ f : Fin 5 → Label,
    (∀ i j, i ≠ j → Inc sigma tau t s (f i) (f j)) → False


def bad (i : Fin 5) : Label := if i=0 then .x 1 else if i=1 then .x 2 else if i=2 then .y 0 else if i=3 then .y 1 else .y 2

theorem bad_pairs (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4) (hc : ∀ j, tau j = 3)
    (t s : Rat) (ht : t < 17/2) (hs : s < 3) (hL : t+s < 23/2)
    (i j : Fin 5) (hne : i ≠ j) : Inc sigma tau t s (bad i) (bad j) := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with h|h|h|h|h <;> subst i <;> rcases hj with h|h|h|h|h <;> subst j
  all_goals first | contradiction | skip
  all_goals simp (config := {decide := true}) [bad, Inc, repM, repN, boundM, boundN, M, N, a, b, hc]
  all_goals grind


theorem bad_capacity (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4)
    (hc : ∀ j, tau j = 3) (hl : 21/2 ≤ L) (hu : L < 23/2) : ¬ Cap L sigma tau := by
  intro hcap
  let t : Rat := (L+11/2)/2
  let s : Rat := L-t
  have ht : 0 ≤ t := by dsimp [t]; grind
  have hs : 0 ≤ s := by dsimp [s,t]; grind
  have hsum : t+s=L := by dsimp [s]; grind
  have ht' : t<17/2 := by dsimp [t]; grind
  have hs' : s<3 := by dsimp [s,t]; grind
  exact hcap t s ht hs hsum bad (fun i j hne => bad_pairs sigma tau hc t s ht' hs' (by grind) i j hne)

theorem anchored_lower (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4)
    (hf : Feas L sigma tau) (hc : Cap L sigma tau) (ha : tau (sigma 3) = 3) : 23/2 ≤ L := by
  by_cases h : 23/2 ≤ L
  · exact h
  · exfalso
    exact bad_capacity L sigma tau (forced_const L sigma tau hf (by grind) (sigma 3) ha)
      (interleaving_lower L sigma tau hf) (by grind) hc

theorem capacity_lower (L : Rat) (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4)
    (hf : Feas L sigma tau) (hc : Cap L sigma tau) : 11 ≤ L := by
  by_cases h : 11 ≤ L
  · exact h
  · by_cases ha : tau (sigma 3) = 3
    · have h' := anchored_lower L sigma tau hf hc ha
      grind
    · have hb := hf.2.2.1 3
      have hm := (M_to3 (tau (sigma 3)) ha).2
      have ha0 : a 3 = 0 := by decide
      rw [hm,ha0] at hb
      grind

-- A cover of the seven labels by four chains excludes a five-antichain.
theorem no_injection {n m : Nat} (f : Fin n → Fin m) (h : ∀ i j, f i = f j → i = j) : n ≤ m := by
  have hd : (List.ofFn f).Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    rw [List.getElem_ofFn, List.getElem_ofFn] at he
    exact congrArg Fin.val (h _ _ he)
  have hs : List.ofFn f ⊆ List.finRange m := by
    intro x hx
    exact List.mem_finRange x
  have hl := hd.length_le_of_subset hs
  simpa using hl

theorem chain_certificate (sigma : Fin 4 → Fin 3) (tau : Fin 3 → Fin 4) (t s : Rat)
    (col : Label → Fin 4)
    (hcol : ∀ u v, col u = col v → ¬ Inc sigma tau t s u v)
    (f : Fin 5 → Label) (hf : ∀ i j, i ≠ j → Inc sigma tau t s (f i) (f j)) : False := by
  have hinj : ∀ i j, col (f i) = col (f j) → i = j := by
    intro i j he
    by_cases hn : i=j
    · exact hn
    · exact False.elim (hcol (f i) (f j) he (hf i j hn))
  have h := no_injection (fun i => col (f i)) hinj
  omega

-- Early/late covers for the unrestricted L=11 witness, and three
-- covers for the anchored L=23/2 witness. These are all labels,
-- not merely a sampled list of the currently minimal labels.
def cu0 : Label → Fin 4
  | .x i => if i=0 then 0 else if i=1 then 1 else if i=2 then 2 else 3
  | .y j => if j=2 then 2 else 0
def cu1 : Label → Fin 4
  | .x i => if i=0 ∨ i=1 then 0 else if i=2 then 2 else 3
  | .y j => if j=0 then 0 else if j=1 then 1 else 2
def ca0 : Label → Fin 4
  | .x i => i
  | .y _ => 3
def ca1 : Label → Fin 4
  | .x i => if i=0 ∨ i=1 then 0 else if i=2 then 1 else 2
  | .y j => if j=1 then 3 else 2
def ca2 : Label → Fin 4
  | .x i => if i=3 then 1 else 0
  | .y j => if j=0 then 1 else if j=1 then 2 else 3

macro "label_cases " u:Lean.Parser.Tactic.elimTarget : tactic => `(tactic| (
  cases $u <;> rename_i z <;>
    (have hz : z=0 ∨ z=1 ∨ z=2 ∨ z=3 := by omega
     rcases hz with hz|hz|hz|hz <;> subst z)))

theorem cu0_sound (t s : Rat) (ht : 0≤t) (hs : 0≤s) (hl : t+s=11) (he : t≤5/2)
    (u v : Label) (h : cu0 u = cu0 v) : ¬ Inc sig0 tauU t s u v := by
  revert h
  label_cases u <;> label_cases v <;> intro h
  all_goals simp (config := {decide := true}) [cu0] at h
  all_goals simp (config := {decide := true}) [Inc,repM,repN,boundM,boundN,sig0,tauU,M,N,a,b]
  all_goals grind

theorem cu1_sound (t s : Rat) (ht : 0≤t) (hs : 0≤s) (hl : t+s=11) (he : 5/2≤t)
    (u v : Label) (h : cu1 u = cu1 v) : ¬ Inc sig0 tauU t s u v := by
  revert h
  label_cases u <;> label_cases v <;> intro h
  all_goals simp (config := {decide := true}) [cu1] at h
  all_goals simp (config := {decide := true}) [Inc,repM,repN,boundM,boundN,sig0,tauU,M,N,a,b]
  all_goals grind

theorem ca0_sound (t s : Rat) (ht : 0≤t) (hs : 0≤s) (hl : t+s=23/2) (he : t≤5/2)
    (u v : Label) (h : ca0 u = ca0 v) : ¬ Inc sig0 tau3 t s u v := by
  revert h
  label_cases u <;> label_cases v <;> intro h
  all_goals simp (config := {decide := true}) [ca0] at h
  all_goals simp (config := {decide := true}) [Inc,repM,repN,boundM,boundN,sig0,tau3,M,N,a,b]
  all_goals grind

theorem ca1_sound (t s : Rat) (ht : 0≤t) (hs : 0≤s) (hl : t+s=23/2) (he : 5/2≤t) (he' : t≤17/2)
    (u v : Label) (h : ca1 u = ca1 v) : ¬ Inc sig0 tau3 t s u v := by
  revert h
  label_cases u <;> label_cases v <;> intro h
  all_goals simp (config := {decide := true}) [ca1] at h
  all_goals simp (config := {decide := true}) [Inc,repM,repN,boundM,boundN,sig0,tau3,M,N,a,b]
  all_goals grind

theorem ca2_sound (t s : Rat) (ht : 0≤t) (hs : 0≤s) (hl : t+s=23/2) (he : 17/2≤t)
    (u v : Label) (h : ca2 u = ca2 v) : ¬ Inc sig0 tau3 t s u v := by
  revert h
  label_cases u <;> label_cases v <;> intro h
  all_goals simp (config := {decide := true}) [ca2] at h
  all_goals simp (config := {decide := true}) [Inc,repM,repN,boundM,boundN,sig0,tau3,M,N,a,b]
  all_goals grind

theorem capacity_U : Cap 11 sig0 tauU := by
  intro t s ht hs hl f hf
  by_cases h : t≤5/2
  · exact chain_certificate sig0 tauU t s cu0 (cu0_sound t s ht hs hl h) f hf
  · exact chain_certificate sig0 tauU t s cu1 (cu1_sound t s ht hs hl (by grind)) f hf

theorem capacity_A : Cap (23/2) sig0 tau3 := by
  intro t s ht hs hl f hf
  by_cases h : t≤5/2
  · exact chain_certificate sig0 tau3 t s ca0 (ca0_sound t s ht hs hl h) f hf
  · by_cases h' : t≤17/2
    · exact chain_certificate sig0 tau3 t s ca1 (ca1_sound t s ht hs hl (by grind) h') f hf
    · exact chain_certificate sig0 tau3 t s ca2 (ca2_sound t s ht hs hl (by grind)) f hf

-- The three exact minimum statements, with quantifiers over arbitrary
-- leaf-map functions and all rational path parameters/times.
theorem exact_optima :
    (Feas (21/2) sig0 tau3 ∧ ∀ L sigma tau, Feas L sigma tau → 21/2 ≤ L) ∧
    ((Feas 11 sig0 tauU ∧ Cap 11 sig0 tauU) ∧ ∀ L sigma tau, Feas L sigma tau → Cap L sigma tau → 11 ≤ L) ∧
    ((Feas (23/2) sig0 tau3 ∧ Cap (23/2) sig0 tau3 ∧ tau3 (sig0 3) = 3) ∧
      ∀ L sigma tau, Feas L sigma tau → Cap L sigma tau → tau (sigma 3) = 3 → 23/2 ≤ L) :=
  ⟨⟨feasible_I, interleaving_lower⟩, ⟨⟨feasible_U, capacity_U⟩,capacity_lower⟩,
    ⟨⟨feasible_A,capacity_A,rfl⟩,anchored_lower⟩⟩

#print axioms matrix_valid
#print axioms forced_const
#print axioms interleaving_lower
#print axioms bad_pairs
#print axioms bad_capacity
#print axioms anchored_lower
#print axioms capacity_lower
#print axioms chain_certificate
#print axioms capacity_U
#print axioms capacity_A
#print axioms exact_optima

end Anchor46
