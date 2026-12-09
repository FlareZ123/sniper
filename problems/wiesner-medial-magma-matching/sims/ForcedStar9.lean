import Std

namespace ForcedStar9

/-- The deletion of a common color reduces the two-histogram overlap by one. -/
theorem commonDeletion (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    min (a - 1) (b - 1) + 1 = min a b := by
  omega

/-- In a mixed column, every occurrence of the star forces a star-positive row. -/
theorem forcedFilterCard {α : Type} (rows : List α) (starCell starCount : α → Bool)
    (h : ∀ x ∈ rows, starCell x = true → starCount x = true) :
    (rows.filter starCell).length ≤ (rows.filter starCount).length := by
  induction rows with
  | nil => simp
  | cons x xs ih =>
    have ht : ∀ y ∈ xs, starCell y = true → starCount y = true := by
      intro y hy hc
      exact h y (List.mem_cons_of_mem x hy) hc
    have hl := ih ht
    have hx : starCell x = true → starCount x = true := h x (List.mem_cons_self ..)
    cases hc : starCell x <;> cases hs : starCount x <;> simp [hc, hs] at * <;> omega

/-- The selected vertices of a clique have different colors in a proper coloring. -/
theorem coloredCliqueLe {α : Type} {c : Nat} (adj : α → α → Prop)
    (col : α → Fin c) (xs : List α) (hp : xs.Pairwise adj)
    (proper : ∀ x ∈ xs, ∀ y ∈ xs, adj x y → col x ≠ col y) :
    xs.length ≤ c := by
  have hp' : xs.Pairwise (fun x y => col x ≠ col y) :=
    hp.imp_of_mem (by intro x y hx hy he; exact proper x hx y hy he)
  have hn : (xs.map col).Nodup :=
    List.nodup_iff_pairwise_ne.mpr (List.pairwise_map.mpr hp')
  have hsub : xs.map col ⊆ List.finRange c := by
    intro x _
    exact List.mem_finRange x
  simpa using hn.length_le_of_subset hsub

/-- Excluding a clique in a union excludes it in each individual domain. -/
def HasClique {α : Type} (adj : α → α → Prop) (P : α → Prop) (k : Nat) : Prop :=
  ∃ xs : List α, xs.length = k ∧ xs.Pairwise adj ∧ ∀ x ∈ xs, P x

theorem batchExclusion {α : Type} (adj : α → α → Prop) (P U : α → Prop) (k : Nat)
    (hsub : ∀ x, P x → U x) (hno : ¬ HasClique adj U k) :
    ¬ HasClique adj P k := by
  intro h
  obtain ⟨xs, hl, hp, hx⟩ := h
  exact hno ⟨xs, hl, hp, fun x hm => hsub x (hx x hm)⟩

/-- An ordered clique either omits the first candidate or contains it and
    leaves a smaller clique in its neighbors. This is the branch recurrence. -/
def OrderedClique {α : Type} (adj : α → α → Prop) (P : List α) (k : Nat) : Prop :=
  ∃ xs : List α, xs.Sublist P ∧ xs.Pairwise adj ∧ xs.length = k

theorem branchComplete {α : Type} (adj : α → α → Prop) [DecidableRel adj]
    (v : α) (P : List α) (k : Nat)
    (h : OrderedClique adj (v :: P) (k+1)) :
    OrderedClique adj P (k+1) ∨ OrderedClique adj (P.filter (fun x => decide (adj v x))) k := by
  obtain ⟨xs, hs, hp, hl⟩ := h
  rcases List.sublist_cons_iff.mp hs with ho | ⟨ys, he, ht⟩
  · exact Or.inl ⟨xs, ho, hp, hl⟩
  · subst xs
    have ha := List.pairwise_cons.mp hp
    have hfilter : ys.filter (fun x => decide (adj v x)) = ys :=
      List.filter_eq_self.mpr (by intro x hx; exact decide_eq_true (ha.1 x hx))
    have hsub := ht.filter (fun x => decide (adj v x))
    rw [hfilter] at hsub
    exact Or.inr ⟨ys, hsub, ha.2, by simpa using hl⟩

/-- The triangle cost dominates twice its argument minus one. -/
def tri : Nat → Nat
  | 0 => 0
  | k+1 => tri k + k+1

theorem triLinear (k : Nat) : 2*k ≤ tri k+1 := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    cases k with
    | zero => decide
    | succ j => simp only [tri] at *; omega

theorem sumTriLinear (xs : List Nat) :
    2*xs.sum ≤ (xs.map tri).sum + xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := triLinear x
    simp only [List.sum_cons, List.map_cons, List.length_cons]
    omega

theorem layerCap (xs : List Nat) (hl : xs.length = 12)
    (hc : (xs.map tri).sum ≤ 30) : xs.sum ≤ 21 := by
  have h := sumTriLinear xs
  omega

/-- Explicit recursive rank enumeration, without opaque mergeSort. -/
def ranks : Nat → List Nat
  | 0 => []
  | k+1 => k :: ranks k

def pairWeights : List Nat → List Nat
  | [] => []
  | i :: is => is.map (fun j => i+j) ++ pairWeights is

def countWeight (w : Nat) : List Nat → Nat
  | [] => 0
  | i :: is => (if i = w then 1 else 0) + countWeight w is

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem pairBuckets17 :
    ([0,1,2,3,4,5,6].map (fun w => countWeight w (pairWeights (ranks 11)))) =
    [0,1,1,2,2,3,3] := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem pairBucketsDeleted :
    ([0,1,2,3,4,5].map (fun w => countWeight w (pairWeights (ranks 10)))) =
    [0,1,1,2,2,3] := by decide

theorem split17 : 6*0+5*1=5 ∧ 6*1+6*2+12*3+12*4+18*5+1*6=198 := by decide

theorem splitDeleted : 6*0+4*1=4 ∧ 6*1+6*2+12*3+12*4+9*5=147 := by decide

theorem splitCap17 (M I : Nat) (h1 : M+5+198 ≤ I) (h2 : I ≤ 8*55) : M ≤ 237 := by omega

theorem splitCapDeleted (M I p : Nat) (_hp : p ≤ 3) (h1 : M+4+147 ≤ I)
    (h2 : I ≤ 315 + p*(19-p)/2) : M ≤ 164 + p*(19-p)/2 := by omega

#print axioms commonDeletion
#print axioms forcedFilterCard
#print axioms coloredCliqueLe
#print axioms batchExclusion
#print axioms branchComplete
#print axioms triLinear
#print axioms sumTriLinear
#print axioms layerCap
#print axioms pairBuckets17
#print axioms pairBucketsDeleted
#print axioms split17
#print axioms splitDeleted
#print axioms splitCap17
#print axioms splitCapDeleted

end ForcedStar9
