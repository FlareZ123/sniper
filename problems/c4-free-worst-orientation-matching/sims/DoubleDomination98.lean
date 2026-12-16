import Std

namespace DoubleDomination98

-- The directed graph is the orientation of a graph with no 4-cycle.
-- Here the hypothesis is stated as the implied absence of two distinct
-- common incoming neighbours on four distinct vertices.
def NoCommonInFour {V : Type} (arc : V -> V -> Prop) : Prop :=
  forall u v a b : V, u ≠ v -> a ≠ b -> a ≠ u -> a ≠ v -> b ≠ u -> b ≠ v ->
    arc a u -> arc a v -> arc b u -> arc b v -> False

def LocatingDominating {V : Type} (arc : V -> V -> Prop) (S : V -> Prop) : Prop :=
  (forall v, ¬ S v -> exists a, S a /\ arc a v) /\
  (forall u v, u ≠ v -> ¬ S u -> ¬ S v ->
    exists a, S a /\ ¬ (arc a u ↔ arc a v))

theorem union_two_domination_layers {V : Type} (arc : V -> V -> Prop)
    (S T : V -> Prop) (hno : NoCommonInFour arc)
    (hS : forall v, ¬ S v -> exists a, S a /\ arc a v)
    (hT : forall v, ¬ S v -> ¬ T v -> exists b, T b /\ ¬ S b /\ arc b v) :
    LocatingDominating arc (fun v => S v ∨ T v) := by
  classical
  constructor
  · intro v hv
    obtain ⟨a, ha, huv⟩ := hS v (fun hvS => hv (Or.inl hvS))
    exact ⟨a, Or.inl ha, huv⟩
  · intro u v huv hu hv
    have huS : ¬ S u := fun h => hu (Or.inl h)
    have hvS : ¬ S v := fun h => hv (Or.inl h)
    have huT : ¬ T u := fun h => hu (Or.inr h)
    have hvT : ¬ T v := fun h => hv (Or.inr h)
    obtain ⟨a, ha, hau⟩ := hS u huS
    obtain ⟨b, hb, hbS, hbu⟩ := hT u huS huT
    apply Classical.byContradiction
    intro hbad
    have hav : arc a v := by
      by_cases h : arc a v
      · exact h
      · exact False.elim (hbad ⟨a, Or.inl ha, fun he => h (he.mp hau)⟩)
    have hbv : arc b v := by
      by_cases h : arc b v
      · exact h
      · exact False.elim (hbad ⟨b, Or.inr hb, fun he => h (he.mp hbu)⟩)
    exact hno u v a b huv (fun h => hbS (h ▸ ha))
      (fun h => huS (h ▸ ha)) (fun h => hvS (h ▸ ha))
      (fun h => huT (h ▸ hb)) (fun h => hvT (h ▸ hb)) hau hav hbu hbv

-- The q=49 polarity graph has n=2451. Its closed-outneighbourhood
-- deletion bound is ceil((t-258)/86) for current order t>344.
def rawStep (t : Nat) : Nat := t - ((t - 258 + 85) / 86)

def step (t : Nat) : Nat := max 344 (rawStep t)

theorem rawStep_mono (a b : Nat) (hab : a ≤ b) : rawStep a ≤ rawStep b := by
  unfold rawStep
  omega

theorem step_mono (a b : Nat) (hab : a ≤ b) : step a ≤ step b := by
  unfold step
  have h := rawStep_mono a b hab
  omega

def iterate (k t : Nat) : Nat :=
  match k with
  | 0 => t
  | k+1 => step (iterate k t)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem exact_greedy_bound : iterate 243 2451 = 344 := by decide

theorem greedy_comparison (f : Nat -> Nat) (h0 : f 0 ≤ 2451)
    (hf : forall k, f (k+1) ≤ step (f k)) (k : Nat) : f k ≤ iterate k 2451 := by
  induction k with
  | zero => exact h0
  | succ k ih => exact Nat.le_trans (hf k) (step_mono _ _ ih)

theorem remainder_bound (f : Nat -> Nat) (h0 : f 0 ≤ 2451)
    (hf : forall k, f (k+1) ≤ step (f k)) : f 243 ≤ 344 := by
  have h := greedy_comparison f h0 hf 243
  rw [exact_greedy_bound] at h
  exact h

theorem arithmetic_strict_witness : 2 * (243 + 344) < (2451 + 1) / 2 := by decide

end DoubleDomination98

#print axioms DoubleDomination98.union_two_domination_layers
#print axioms DoubleDomination98.rawStep_mono
#print axioms DoubleDomination98.step_mono
#print axioms DoubleDomination98.exact_greedy_bound
#print axioms DoubleDomination98.greedy_comparison
#print axioms DoubleDomination98.remainder_bound
#print axioms DoubleDomination98.arithmetic_strict_witness
