import Std

set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace RegularBurningDirector
abbrev V := Fin 15

def vertices : List V := List.finRange 15

def neighbors (u : V) : List V :=
  match u.val with
  | 0 => [1,5,12,13]
  | 1 => [0,6,11,12]
  | 2 => [3,7,10,14]
  | 3 => [2,4,7,12]
  | 4 => [3,7,8,9]
  | 5 => [0,9,13,14]
  | 6 => [1,8,10,11]
  | 7 => [2,3,4,12]
  | 8 => [4,6,9,11]
  | 9 => [4,5,8,13]
  | 10 => [2,6,11,14]
  | 11 => [1,6,8,10]
  | 12 => [0,1,3,7]
  | 13 => [0,5,9,14]
  | _ => [2,5,10,13]

def Adj (u v : V) : Prop := v ∈ neighbors u
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (v ∈ neighbors u))

-- Literal path of length at most r, including the zero-length path.
inductive Reach : Nat → V → V → Prop where
  | refl (r : Nat) (u : V) : Reach r u u
  | step {r : Nat} {u w v : V} : Adj u w → Reach r w v → Reach (r+1) u v

def reachb : Nat → V → V → Bool
  | 0, u, v => u == v
  | r+1, u, v => (u == v) || (neighbors u).any (fun w => reachb r w v)

theorem reach_correct (r : Nat) (u v : V) : reachb r u v = true ↔ Reach r u v := by
  induction r generalizing u with
  | zero =>
    constructor
    · intro h
      have huv : u = v := by simpa [reachb] using h
      subst v
      exact Reach.refl 0 u
    · intro h
      cases h
      simp [reachb]
  | succ r ih =>
    constructor
    · intro h
      simp only [reachb, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h
      rcases h with huv | ⟨w, hw, hr⟩
      · subst v; exact Reach.refl (r+1) u
      · exact Reach.step hw ((ih w).mp hr)
    · intro h
      cases h with
      | refl => simp [reachb]
      | step huw hwv =>
        simp only [reachb, Bool.or_eq_true, beq_iff_eq, List.any_eq_true]
        exact Or.inr ⟨_, huw, (ih _).mpr hwv⟩

theorem reach_mono {r : Nat} {u v : V} (h : Reach r u v) : Reach (r+1) u v := by
  induction h with
  | refl => exact Reach.refl _ _
  | step huw _ ih => exact Reach.step huw ih

-- All required simple-graph and regularity hypotheses.
theorem simple : (∀ u : V, ¬ Adj u u) ∧ (∀ u v : V, Adj u v ↔ Adj v u) := by decide

theorem degree_four : ∀ u : V, (neighbors u).Nodup ∧ (neighbors u).length = 4 := by decide

theorem vertices_exact : vertices.Nodup ∧ vertices.length = 15 ∧ (∀ u : V, u ∈ vertices) := by decide

-- This actual radius-3 path certificate proves connectivity and a four-round cover.
theorem radius_three : ∀ v : V, reachb 3 0 v = true := by decide

theorem all_pairs_radius_three : ∀ u v : V, reachb 3 u v = true := by decide

theorem connected : ∀ u v : V, Reach 3 u v := by
  intro u v; exact (reach_correct 3 u v).mp (all_pairs_radius_three u v)

def coveredThree (x y z v : V) : Bool := reachb 2 x v || reachb 1 y v || (z == v)

def misses (x y : V) : List V := vertices.filter (fun v => !(reachb 2 x v || reachb 1 y v))

-- Ordinary kernel decision, not native_decide. This is the complete 225-pair certificate.
theorem two_missed : ∀ x y : V, 2 ≤ (misses x y).length := by decide

-- Independent operational test of all ordered ignition triples, in the graph model.
theorem no_three_bool : ∀ x y z : V, ¬ (∀ v : V, coveredThree x y z v = true) := by decide

theorem no_three (x y z : V) : ¬ (∀ v : V, Reach 2 x v ∨ Reach 1 y v ∨ z = v) := by
  intro h
  apply no_three_bool x y z
  intro v
  rcases h v with h2 | h1 | h0
  · simp [coveredThree, (reach_correct _ _ _).mpr h2]
  · simp [coveredThree, (reach_correct _ _ _).mpr h1]
  · subst v; simp [coveredThree]

-- Explicit standard closed-ball cover model, with the three largest radii
-- 2,1,0 and the four-round witness whose first radius is 3.
def Burns3 : Prop := ∃ x y z : V, ∀ v : V, Reach 2 x v ∨ Reach 1 y v ∨ Reach 0 z v

def Burns4 : Prop := ∃ x y z w : V, ∀ v : V, Reach 3 x v ∨ Reach 2 y v ∨ Reach 1 z v ∨ Reach 0 w v

theorem not_burns3 : ¬ Burns3 := by
  rintro ⟨x,y,z,h⟩
  apply no_three x y z
  intro v
  rcases h v with h2 | h1 | h0
  · exact Or.inl h2
  · exact Or.inr (Or.inl h1)
  · cases h0; exact Or.inr (Or.inr rfl)

theorem burns4 : Burns4 := by
  refine ⟨0,0,0,0,?_⟩
  intro v; exact Or.inl (connected 0 v)

-- Standard k-round ball-cover formulation, allowing redundant ignitions.
def Burns (k : Nat) : Prop :=
  ∃ ignite : Fin k → V, ∀ v : V, ∃ i : Fin k, Reach (k-1-i.val) (ignite i) v

theorem reach_le {r s : Nat} {u v : V} (h : Reach r u v) (hrs : r ≤ s) : Reach s u v := by
  induction s with
  | zero =>
    have hr : r = 0 := by omega
    subst r
    exact h
  | succ s ih =>
    by_cases hEq : r = s+1
    · subst r; exact h
    · exact reach_mono (ih (by omega))

theorem burns_mono {k l : Nat} (hkl : k ≤ l) : Burns k → Burns l := by
  rintro ⟨c,hc⟩
  refine ⟨fun i => if hi : i.val < k then c ⟨i.val,hi⟩ else 0, ?_⟩
  intro v
  obtain ⟨i,hi⟩ := hc v
  refine ⟨⟨i.val, Nat.lt_of_lt_of_le i.isLt hkl⟩, ?_⟩
  simp only [dite_eq_left i.isLt]
  exact reach_le hi (by omega)

theorem not_burns_three : ¬ Burns 3 := by
  rintro ⟨c,hc⟩
  apply not_burns3
  refine ⟨c 0,c 1,c 2,?_⟩
  intro v
  obtain ⟨i,hi⟩ := hc v
  have hcase : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases hcase with h0 | h1 | h2
  · have hEq : i = 0 := Fin.ext h0
    subst i; exact Or.inl hi
  · have hEq : i = 1 := Fin.ext h1
    subst i; exact Or.inr (Or.inl hi)
  · have hEq : i = 2 := Fin.ext h2
    subst i; exact Or.inr (Or.inr hi)

theorem burns_four : Burns 4 := by
  refine ⟨fun _ => 0, ?_⟩
  intro v
  exact ⟨0, connected 0 v⟩

theorem exact_burning : Burns 4 ∧ ∀ k : Nat, Burns k → 4 ≤ k := by
  refine ⟨burns_four, ?_⟩
  intro k hk
  by_cases hn : 4 ≤ k
  · exact hn
  · exact False.elim (not_burns_three (burns_mono (by omega) hk))

-- Full numerical Slater definition for this 4-regular graph:
-- sum of the k largest (degree+1) terms is 5*k for k<=15.
def slaterFeasible (k : Nat) : Prop := k ≤ vertices.length ∧ vertices.length ≤ 5*k

theorem slater_three : slaterFeasible 3 ∧ ∀ k : Nat, slaterFeasible k → 3 ≤ k := by
  constructor
  · unfold slaterFeasible; decide
  · intro k h
    have hl : vertices.length = 15 := vertices_exact.2.1
    have hn := h.2
    rw [hl] at hn
    omega

-- Exact source hypotheses: nontrivial connected simple regular finite graph;
-- exact original inequality 2*b-4<=Slater fails at b=4, Slater=3.
theorem original_counterexample :
    vertices.Nodup ∧ vertices.length = 15 ∧
    (∀ v : V, v ∈ vertices) ∧
    (∀ u : V, ¬ Adj u u) ∧ (∀ u v : V, Adj u v ↔ Adj v u) ∧
    (∀ u : V, (neighbors u).Nodup ∧ (neighbors u).length = 4) ∧
    (∀ u v : V, Reach 3 u v) ∧ Burns 4 ∧ (∀ k : Nat, Burns k → 4 ≤ k) ∧
    slaterFeasible 3 ∧ (∀ k : Nat, slaterFeasible k → 3 ≤ k) ∧
    ¬ (2*4-4 ≤ (3 : Nat)) := by
  exact ⟨vertices_exact.1, vertices_exact.2.1, vertices_exact.2.2, simple.1, simple.2,
    degree_four, connected, exact_burning.1, exact_burning.2, slater_three.1, slater_three.2, by decide⟩

#print axioms reach_correct
#print axioms reach_mono
#print axioms simple
#print axioms degree_four
#print axioms vertices_exact
#print axioms radius_three
#print axioms all_pairs_radius_three
#print axioms connected
#print axioms two_missed
#print axioms no_three_bool
#print axioms no_three
#print axioms not_burns3
#print axioms burns4
#print axioms burns_mono
#print axioms exact_burning
#print axioms slater_three
#print axioms original_counterexample
end RegularBurningDirector
