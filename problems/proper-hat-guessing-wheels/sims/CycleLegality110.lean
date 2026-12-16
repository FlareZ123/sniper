import CyclePathBridge110

namespace CycleLegality110
open CycleInvariant110 CyclePathBridge110

def fallback (x z : V) : V := if x ≠ 0 ∧ z ≠ 0 then 0 else if x ≠ 1 ∧ z ≠ 1 then 1 else 2

theorem fallback_legal : legal fallback := by
  intro x z
  rcases cases5 x with rfl|rfl|rfl|rfl|rfl <;> rcases cases5 z with rfl|rfl|rfl|rfl|rfl <;> decide

def complete (f : Rule) : Rule := fun x z => if f x z ≠ x ∧ f x z ≠ z then f x z else fallback x z

theorem complete_legal (f : Rule) : legal (complete f) := by
  intro x z
  by_cases h : f x z ≠ x ∧ f x z ≠ z
  · simp [complete,h]
  · simpa [complete,h] using fallback_legal x z

theorem complete_keeps (f : Rule) (x y z : V) (hxy : x ≠ y) (hyz : y ≠ z)
    (hit : f x z = y) : complete f x z = y := by
  simp [complete,hit,hxy.symm,hyz]

theorem chain_uncomplete {fs : List Rule} {x y u v : V} (h : Chain x y (fs.map complete) u v) : Chain x y fs u v := by
  induction fs generalizing x y with
  | nil => exact h
  | cons f fs ih =>
    cases h with
    | @cons _ _ z _ _ _ _ ne miss tail =>
      exact .cons ne (fun hit => miss (complete_keeps f x y z ne (chain_start tail) hit)) (ih tail)

theorem cycle_completion (fs : List Rule) (hm : 2 ≤ fs.length) (h : cycleWins fs) : cycleWins (fs.map complete) := by
  apply (cycle_closed_equiv _ (by simpa using hm)).mpr
  intro x y miss
  exact (cycle_closed_equiv fs hm).mp h x y (chain_uncomplete miss)

-- Rotation of the rule word is a genuine symmetry of the literal game.
theorem cycle_rotate (l r : List Rule) (hm : 2 ≤ (l++r).length) :
    cycleWins (l++r) ↔ cycleWins (r++l) := by
  have hn : 2 ≤ (r++l).length := by simp only [List.length_append] at hm ⊢; omega
  rw [cycle_closed_equiv _ hm,cycle_closed_equiv _ hn]
  constructor
  · intro win x y H
    obtain ⟨u,v,h,k⟩ := chain_split H
    exact win u v (chain_append k h)
  · intro win x y H
    obtain ⟨u,v,h,k⟩ := chain_split H
    exact win u v (chain_append k h)

-- Reflection of the entire literal cycle (with rule argument reversal).
theorem cycle_reflect (fs : List Rule) (hm : 2 ≤ fs.length) :
    cycleWins fs ↔ cycleWins (fs.reverse.map flipRule) := by
  have hn : 2 ≤ (fs.reverse.map flipRule).length := by simpa using hm
  rw [cycle_closed_equiv _ hm,cycle_closed_equiv _ hn]
  constructor
  · intro win x y H
    apply win y x
    simpa [List.map_reverse,List.map_map,Function.comp_def] using chain_reverse H
  · intro win x y H
    exact win y x (chain_reverse H)

#print axioms cycle_rotate
#print axioms cycle_reflect
#print axioms complete_legal
#print axioms complete_keeps
#print axioms chain_uncomplete
#print axioms cycle_completion
end CycleLegality110
