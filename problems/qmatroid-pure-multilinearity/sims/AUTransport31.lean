import Std
open Lean.Grind

namespace AUTransport31
attribute [local instance] Semiring.natCast

-- Finite differences of a sequence, not requiring any polynomial model.
def diff {K : Type} [CommRing K] (g : Nat -> K) (j : Nat) : K := g (j+1) - g j

def iterDiff {K : Type} [CommRing K] (g : Nat -> K) : Nat -> Nat -> K
  | 0 => g
  | d+1 => diff (iterDiff g d)

theorem diff_const {K : Type} [CommRing K] (g : Nat -> K)
    (h : forall j, diff g j = 0) : forall j, g j = g 0 := by
  intro j
  induction j with
  | zero => rfl
  | succ j ih => have hj := h j; unfold diff at hj; grind

theorem iter_quasiperiod {K : Type} [CommRing K] (g : Nat -> K) (l : Nat) (lam : K)
    (h : forall j, g (j+l) = lam*g j) :
    forall d j, iterDiff g d (j+l) = lam*iterDiff g d j := by
  intro d
  induction d with
  | zero => exact h
  | succ d ih =>
    intro j
    simp only [iterDiff, diff]
    have he : j+l+1 = j+1+l := by omega
    rw [he, ih (j+1), ih j]
    grind

theorem zero_if_nontrivial_return {K : Type} [Field K] (g : Nat -> K)
    (l : Nat) (lam : K) (hn : lam ≠ 1)
    (h : forall j, g (j+l) = lam*g j) (d : Nat)
    (hz : forall j, iterDiff g d j = 0) : forall j, g j = 0 := by
  induction d with
  | zero => exact hz
  | succ d ih =>
    apply ih
    have hc : forall j, iterDiff g d j = iterDiff g d 0 :=
      diff_const (iterDiff g d) hz
    have hp := iter_quasiperiod g l lam h d 0
    rw [Nat.zero_add, hc l] at hp
    have h0 : iterDiff g d 0 = 0 := by grind
    intro j
    rw [hc j, h0]

-- A constant first difference telescopes over every positive integer.
theorem telescoping_const {K : Type} [CommRing K] (g : Nat -> K) (c : K)
    (h : forall j, diff g j = c) : forall j, g j = g 0 + (j : K)*c := by
  intro j
  induction j with
  | zero => rw [Semiring.natCast_zero]; grind
  | succ j ih =>
    have hj := h j
    unfold diff at hj
    rw [Semiring.natCast_succ]
    grind

-- A periodic sequence with a nilpotent finite difference is constant
-- if the period is nonzero as an element of the field.
theorem periodic_nilpotent_constant {K : Type} [Field K] (g : Nat -> K)
    (l : Nat) (hl : (l : K) ≠ 0) (hp : forall j, g (j+l) = g j)
    (d : Nat) (hz : forall j, iterDiff g d j = 0) : forall j, g j = g 0 := by
  induction d with
  | zero => intro j; exact (hz j).trans (hz 0).symm
  | succ d ih =>
    cases d with
    | zero => exact diff_const g hz
    | succ d =>
      apply ih
      have hc : forall j, iterDiff g (d+1) j = iterDiff g (d+1) 0 :=
        diff_const (iterDiff g (d+1)) hz
      have hh : forall j, diff (iterDiff g d) j = iterDiff g (d+1) 0 := hc
      have ht := telescoping_const (iterDiff g d) (iterDiff g (d+1) 0) hh l
      have hp1 : forall j, g (j+l) = (1:K)*g j := by intro j; have h := hp j; grind
      have he := iter_quasiperiod g l (1:K) hp1 d 0
      rw [Nat.zero_add] at he
      have h0 : iterDiff g (d+1) 0 = 0 := by grind
      intro j
      rw [hc j,h0]

theorem projective_nilpotent_constant {K : Type} [Field K] (g : Nat -> K)
    (l : Nat) (lam : K) (hl : (l : K) ≠ 0) (h0 : g 0 ≠ 0)
    (hp : forall j, g (j+l) = lam*g j)
    (d : Nat) (hz : forall j, iterDiff g d j = 0) : lam = 1 /\ forall j, g j = g 0 := by
  have he : lam = 1 := by
    by_cases hn : lam = 1
    · exact hn
    · exact False.elim (h0 (zero_if_nontrivial_return g l lam hn hp d hz 0))
  refine ⟨he, periodic_nilpotent_constant g l hl ?_ d hz⟩
  intro j
  have hj := hp j
  rw [he] at hj
  grind

#print axioms iter_quasiperiod
#print axioms zero_if_nontrivial_return
#print axioms telescoping_const
#print axioms periodic_nilpotent_constant
#print axioms projective_nilpotent_constant
end AUTransport31
