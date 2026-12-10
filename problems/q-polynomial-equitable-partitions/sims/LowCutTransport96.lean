import Std

set_option warningAsError true

namespace LowCutTransport96

def Valid (l h : Nat) : Prop := 1 <= l ∧ (h = l ∨ h = l + 1)

theorem top_cut_rank (l h t : Nat) (hv : Valid l h) (ht : 1 <= t) :
    t <= h ↔ 2 * t - 1 <= l + h := by
  unfold Valid at hv
  omega

theorem min_cut_rank (l h t : Nat) (hv : Valid l h) :
    t <= l ↔ 2 * t <= l + h := by
  unfold Valid at hv
  omega

theorem low_rank (l h : Nat) (hv : Valid l h) (hh : h <= 3)
    (hc : ¬ (l = 3 ∧ h = 3)) : l + h <= 5 := by
  unfold Valid at hv
  omega

inductive LowState where
  | c1 | m1 | c2 | m2 | c3
  deriving DecidableEq, Repr

open LowState

def lo : LowState → Nat
  | c1 | m1 => 1
  | c2 | m2 => 2
  | c3 => 3

def hi : LowState → Nat
  | c1 => 1
  | m1 | c2 => 2
  | m2 | c3 => 3

def Step (s t : LowState) : Prop :=
  lo s <= lo t + 1 ∧ lo t <= lo s + 1 ∧
  hi s <= hi t + 1 ∧ hi t <= hi s + 1

def PairEq {α : Type} (x y : α × α) : Prop :=
  (x.1 = y.1 ∧ x.2 = y.2) ∨ (x.1 = y.2 ∧ x.2 = y.1)

def parity (s : LowState) : Nat × Nat := (lo s % 2, hi s % 2)

def qp {α : Type} (a b c : α) : LowState → α × α
  | c1 => (a,a)
  | m1 => (a,b)
  | c2 => (b,b)
  | m2 => (b,c)
  | c3 => (c,c)

theorem odd_scalar_low (s : LowState) (h : PairEq (parity s) (parity c3)) :
    s = c1 ∨ s = c3 := by
  cases s <;> simp [PairEq, parity, lo, hi] at *

theorem low_scalar_propagation {α : Type} (f1 f2 f3 : α)
    (z u : LowState)
    (hlow : f1 ≠ f2 ∨ f2 ≠ f3)
    (hunit : u ≠ c1)
    (hz : Step c1 z) (hu : Step c3 u)
    (hp : PairEq (parity z) (parity u))
    (hqz : PairEq (qp f1 f2 f3 c1) (qp f1 f2 f3 z))
    (hqu : PairEq (qp f1 f2 f3 c3) (qp f1 f2 f3 u)) :
    z = c1 ∧ u = c3 := by
  cases z <;> cases u <;>
    simp [Step, lo, hi, PairEq, parity, qp] at *
  all_goals exact hlow.elim (fun h => h hqz) (fun h => h hqu.symm)

theorem separated_low_keeps_first (l h : Nat) (hv : Valid l h)
    (hl : ¬ 2 <= l) (hc1 : ¬ (l = 1 ∧ h = 1)) : l = 1 ∧ h = 2 := by
  unfold Valid at hv
  omega

theorem nonseparated_low_keeps_full_two (l h : Nat)
    (_hv : Valid l h) (hh : ¬ 3 <= h) : h <= 2 := by omega

#print axioms top_cut_rank
#print axioms min_cut_rank
#print axioms low_rank
#print axioms odd_scalar_low
#print axioms low_scalar_propagation
#print axioms separated_low_keeps_first
#print axioms nonseparated_low_keeps_full_two

end LowCutTransport96
