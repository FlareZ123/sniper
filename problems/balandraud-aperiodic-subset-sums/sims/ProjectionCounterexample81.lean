import Mathlib

/-!
A finite, kernel-checked counterexample to the invalid implication
"aperiodicity of a subset-sum support in G implies aperiodicity of its
projection to G/P".
-/

abbrev ProjectionCounterexampleGroup := ZMod 7 × ZMod 3

open Finset

def projectionCounterexampleSet : Finset ProjectionCounterexampleGroup :=
  { ((0 : ZMod 7), (1 : ZMod 3)),
    ((1 : ZMod 7), (1 : ZMod 3)),
    ((2 : ZMod 7), (1 : ZMod 3)) }

def subsetSumSupport (T : Finset ProjectionCounterexampleGroup) :
    Finset ProjectionCounterexampleGroup :=
  T.powerset.image (fun U => U.sum id)

def translateSupport (A : Finset ProjectionCounterexampleGroup)
    (g : ProjectionCounterexampleGroup) : Finset ProjectionCounterexampleGroup :=
  A.image (fun x => x + g)

def supportAperiodic (A : Finset ProjectionCounterexampleGroup) : Prop :=
  ∀ g, g ≠ 0 → translateSupport A g ≠ A

def projectToSecond (A : Finset ProjectionCounterexampleGroup) :
    Finset (ZMod 3) :=
  A.image Prod.snd

theorem projectionCounterexample_antisymmetric :
    ∀ x ∈ projectionCounterexampleSet, -x ∉ projectionCounterexampleSet := by
  decide

theorem projectionCounterexample_support_card :
    (subsetSumSupport projectionCounterexampleSet).card = 8 := by
  decide

theorem projectionCounterexample_support_aperiodic :
    supportAperiodic (subsetSumSupport projectionCounterexampleSet) := by
  decide

theorem projectionCounterexample_projected_support_full :
    projectToSecond (subsetSumSupport projectionCounterexampleSet) = univ := by
  decide
