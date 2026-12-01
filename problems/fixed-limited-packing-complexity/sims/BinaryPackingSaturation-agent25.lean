import Std

/-
  Core budget lemma for the occurrence-ring reduction of binary packing.
  The graph incidence identity (three incidences per nonzero gate) is a
  separate combinatorial obligation proved in the manuscript. This file
  checks the aggregate arithmetic and the individual saturation claim.
-/
namespace BinaryPacking

structure PairData where
  M : Nat
  p : Nat
  q : Nat
  leftGates : List Nat
  rightGates : List Nat

def PairData.value (d : PairData) : Nat := d.p + d.q
def PairData.incidence (d : PairData) : Nat := d.leftGates.sum + d.rightGates.sum
def PairData.valid (d : PairData) : Prop :=
  d.value + d.leftGates.sum ≤ d.M ∧ d.value + d.rightGates.sum ≤ d.M

def capacity (ds : List PairData) : Nat := (ds.map PairData.M).sum
def value (ds : List PairData) : Nat := (ds.map PairData.value).sum
def incidence (ds : List PairData) : Nat := (ds.map PairData.incidence).sum

theorem pair_bound (d : PairData) (h : d.valid) :
    2*d.value + d.incidence ≤ 2*d.M := by
  rcases h with ⟨hl,hr⟩
  unfold PairData.incidence
  omega

theorem aggregate_bound (ds : List PairData) (h : ∀ d ∈ ds, d.valid) :
    2*value ds + incidence ds ≤ 2*capacity ds := by
  induction ds with
  | nil => simp [value,incidence,capacity]
  | cons d ds ih =>
    have hd := pair_bound d (h d (by simp))
    have ht := ih (fun e he => h e (by simp [he]))
    simp [value,incidence,capacity] at ht ⊢
    omega

theorem value_le_capacity (ds : List PairData) (h : ∀ d ∈ ds, d.valid) :
    value ds ≤ capacity ds := by
  have hh := aggregate_bound ds h
  omega

theorem all_saturated (ds : List PairData) (h : ∀ d ∈ ds, d.valid)
    (hEq : value ds = capacity ds) : ∀ d ∈ ds, d.value = d.M := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hd : d.value ≤ d.M := by
      have hh := pair_bound d (h d (by simp))
      omega
    have ht : ∀ e ∈ ds, e.valid := fun e he => h e (by simp [he])
    have htail := value_le_capacity ds ht
    simp [value,capacity] at hEq htail
    have hdEq : d.value = d.M := by omega
    have htEq : value ds = capacity ds := by
      simp [value,capacity]
      omega
    intro e he
    simp at he
    rcases he with rfl | he
    · exact hdEq
    · exact ih ht htEq e he

theorem gate_zero (ds : List PairData) (h : ∀ d ∈ ds, d.valid)
    (G : Nat) (hInc : 3*G ≤ incidence ds)
    (hThreshold : capacity ds ≤ value ds + G) :
    G=0 ∧ value ds = capacity ds ∧ ∀ d ∈ ds, d.value=d.M := by
  have hb := aggregate_bound ds h
  have hz : G=0 := by omega
  have heq : value ds = capacity ds := by omega
  exact ⟨hz,heq,all_saturated ds h heq⟩

-- A chain of nondecreasing values that returns to the initial value is
-- constant: a simple recursive formulation avoids extra library hypotheses.
def increasingFrom (a : Nat) : List Nat → Nat → Prop
  | [], b => a ≤ b
  | x :: xs, b => a ≤ x ∧ increasingFrom x xs b

theorem chain_bounds (a : Nat) (xs : List Nat) (b : Nat)
    (h : increasingFrom a xs b) : a ≤ b ∧ ∀ x ∈ xs, a ≤ x ∧ x ≤ b := by
  induction xs generalizing a with
  | nil => simp [increasingFrom] at h ⊢; exact h
  | cons x xs ih =>
    rcases h with ⟨hax,hrest⟩
    rcases ih x hrest with ⟨hxb,hinside⟩
    refine ⟨Nat.le_trans hax hxb, ?_⟩
    intro y hy
    simp at hy
    rcases hy with rfl | hy
    · exact ⟨hax,hxb⟩
    · rcases hinside y hy with ⟨hxy,hyb⟩
      exact ⟨Nat.le_trans hax hxy,hyb⟩

theorem ring_constant (a : Nat) (xs : List Nat)
    (h : increasingFrom a xs a) : ∀ x ∈ xs, x=a := by
  have hb := (chain_bounds a xs a h).2
  intro x hx
  rcases hb x hx with ⟨h1,h2⟩
  omega

#print axioms gate_zero
#print axioms ring_constant
end BinaryPacking
