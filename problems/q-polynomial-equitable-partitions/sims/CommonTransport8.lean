import Std

namespace Agent8.CommonTransport

/-- The order-independent scalar step in descending-cut transport. -/
theorem descending_threshold (n : Nat) (cuts levels : Nat → Nat)
    (hinit : cuts 0 ≤ levels 0)
    (hdec : ∀ i, i < n → cuts (i+1) ≤ cuts i)
    (hinv : ∀ i, i < n → (cuts (i+1) ≤ levels i ↔ cuts (i+1) ≤ levels (i+1))) :
    cuts n ≤ levels n := by
  induction n with
  | zero => exact hinit
  | succ n ih =>
    have hp : cuts n ≤ levels n := ih (fun i hi => hdec i (by omega)) (fun i hi => hinv i (by omega))
    exact (hinv n (by omega)).mp (Nat.le_trans (hdec n (by omega)) hp)

/-- Turn on a present coordinate after removing the maximal cuts. -/
theorem anchor_switch (d h : Nat) (hd : 4 ≤ d) (hshift : d ≤ h+1) :
    3 ≤ h ∧ d-1 ≤ h := by omega

inductive State where
  | c1 | m1 | c2 | m2 | c3 | m3 | c4
  deriving DecidableEq, Repr

open State

def labels : State → Nat × Nat
  | c1 => (1,1)
  | m1 => (1,2)
  | c2 => (2,2)
  | m2 => (2,3)
  | c3 => (3,3)
  | m3 => (3,4)
  | c4 => (4,4)

def samePair (a b c d : Nat) : Prop :=
  (a=c ∧ b=d) ∨ (a=d ∧ b=c)

def resMatch (f : Nat → Nat) (u v : State) : Prop :=
  samePair (f (labels u).1) (f (labels u).2) (f (labels v).1) (f (labels v).2)

def y1 (i : Nat) : Nat := if i=1 ∨ i=4 then 0 else 1

def typB (i : Nat) : Nat := if i=3 then 1 else 0

def typE (i : Nat) : Nat := if i=1 ∨ i=3 then 0 else 1

/-- A separated absent sigma=eta prime has partition 14|23. -/
theorem y1_c4_unique (s : State) (h : s ≠ c1) (hm : resMatch y1 c4 s) : s=c4 := by
  cases s <;> simp_all [resMatch,samePair,y1,labels]

theorem y1_cross (s : State) (hm : resMatch y1 m1 s) : s=m1 ∨ s=m3 := by
  cases s <;> simp_all [resMatch,samePair,y1,labels]

theorem y1_middle (s : State) (hm : resMatch y1 m2 s) : s=c2 ∨ s=m2 ∨ s=c3 := by
  cases s <;> simp_all [resMatch,samePair,y1,labels]

/-- A present prime unmarked by p has type B=124|3 or E=13|24. -/
theorem rq_B (s : State) (hm : resMatch typB m2 s) (h4 : s ≠ m3) : s=m2 := by
  cases s <;> simp_all [resMatch,samePair,typB,labels]

theorem rq_E (s : State) (hm : resMatch typE m2 s) (h4 : s ≠ m3) : s=m1 ∨ s=m2 := by
  cases s <;> simp_all [resMatch,samePair,typE,labels]

/-- Matching in both the Y1 middle class and either present type fixes
    the two possible states at pr and prq. -/
theorem middle_lock_B (u v : State) (hu : u=c2 ∨ u=m2)
    (hv : v=c2 ∨ v=m2 ∨ v=c3) (hm : resMatch typB u v) : v=u := by
  cases u <;> cases v <;> simp_all [resMatch,samePair,typB,labels]

theorem middle_lock_E (u v : State) (hu : u=c2 ∨ u=m2)
    (hv : v=c2 ∨ v=m2 ∨ v=c3) (hm : resMatch typE u v) : v=u := by
  cases u <;> cases v <;> simp_all [resMatch,samePair,typE,labels]

/-- The final r-edge cannot land at scalar grade 2, and forces type B. -/
theorem nonsep_r_gate (f : Nat → Nat) (_h12 : f 1=f 2)
    (hnot : ¬(f 3=f 2 ∧ f 4=f 2))
    (s : State) (hs : s=c2 ∨ s=m2) (hm : resMatch f m3 s) :
    s=m2 ∧ f 4=f 2 ∧ f 3≠f 2 := by
  rcases hs with rfl | rfl
  · change (f 3 = f 2 ∧ f 4 = f 2) ∨ (f 3 = f 2 ∧ f 4 = f 2) at hm
    exact False.elim (hnot (hm.elim id id))
  · change (f 3 = f 2 ∧ f 4 = f 3) ∨ (f 3 = f 3 ∧ f 4 = f 2) at hm
    rcases hm with h|h
    · exact False.elim (hnot ⟨h.1, h.2.trans h.1⟩)
    · exact ⟨rfl, h.2, fun he => hnot ⟨he,h.2⟩⟩

/-- Exact support addition on an odd primary coordinate: if a target is
    nonzero and the same two factors cannot make zero, exactly one factor
    uses that coordinate. -/
def possible (a b t : Bool) : Prop :=
  if a && b then True else t = (a || b)

theorem no_cancel_one (a b : Bool) (hn : possible a b true)
    (hz : ¬ possible a b false) : a ≠ b := by
  cases a <;> cases b <;> simp_all [possible]

#print axioms descending_threshold
#print axioms anchor_switch
#print axioms y1_c4_unique
#print axioms y1_cross
#print axioms y1_middle
#print axioms rq_B
#print axioms rq_E
#print axioms middle_lock_B
#print axioms middle_lock_E
#print axioms nonsep_r_gate
#print axioms no_cancel_one

end Agent8.CommonTransport
