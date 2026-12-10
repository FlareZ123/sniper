import Std
namespace BookC3Arithmetic67

-- Minimum number of row/column symbols needed to hold e cells,
-- for the only range that occurs below the proposed cost threshold.
def lowerRC (e : Nat) : Nat :=
  if e ≤ 6 then 5 else if e ≤ 9 then 6 else if e ≤ 12 then 7
  else if e ≤ 16 then 8 else 9

theorem slice_at_least_six (e r c : Nat)
    (h : r+c+1 ≤ e) (hcap : e ≤ r*c) : 6 ≤ e := by
  by_cases hn : 6 ≤ e
  · exact hn
  · exfalso
    have hr : r < 5 := by omega
    have hc : c < 5 := by omega
    have he : e < 6 := by omega
    have small : ∀ (e : Fin 6) (r c : Fin 5),
      r.val+c.val+1 ≤ e.val → e.val ≤ r.val*c.val → False := by decide
    exact small ⟨e,he⟩ ⟨r,hr⟩ ⟨c,hc⟩ h hcap

theorem lowerRC_le (e r c : Nat) (he : 6 ≤ e) (he' : e ≤ 18)
    (hcap : e ≤ r*c) : lowerRC e ≤ r+c := by
  by_cases h : 9 ≤ r+c
  · have hb : lowerRC e ≤ 9 := by unfold lowerRC; split <;> (try omega); split <;> (try omega); split <;> (try omega); split <;> omega
    omega
  · have hr : r < 9 := by omega
    have hc : c < 9 := by omega
    have he'' : e < 19 := by omega
    have small : ∀ (e : Fin 19) (r c : Fin 9),
        6 ≤ e.val → e.val ≤ r.val*c.val → lowerRC e.val ≤ r.val+c.val := by decide
    exact small ⟨e,he''⟩ ⟨r,hr⟩ ⟨c,hc⟩ he hcap

theorem full_nine (r c : Nat) (h : r+c ≤ 6) (hcap : 9 ≤ r*c) : r = 3 ∧ c = 3 := by
  have hr : r < 7 := by omega
  have hc : c < 7 := by omega
  have small : ∀ r c : Fin 7, r.val+c.val ≤ 6 → 9 ≤ r.val*c.val → r.val=3 ∧ c.val=3 := by decide
  exact small ⟨r,hr⟩ ⟨c,hc⟩ h hcap

def lowerSum (xs : List Nat) := (xs.map lowerRC).sum

def nines (xs : List Nat) := xs.count 9

def maxE (xs : List Nat) := xs.foldl max 0

-- Exhaustive finite arithmetic, not an enumeration of triple configurations.
-- Each argument is the excess above six of a slice size.
def sizes4 (a b c d : Nat) : List Nat := [a+6,b+6,c+6,d+6]
def sizes5 (a b c d f : Nat) : List Nat := [a+6,b+6,c+6,d+6,f+6]

def feasible (xs : List Nat) : Prop := xs.sum ≤ 36 ∧ maxE xs + lowerSum xs < xs.sum
instance (xs : List Nat) : Decidable (feasible xs) := by unfold feasible; infer_instance

def classified4 (xs : List Nat) : Prop :=
  (xs.sum=33 ∧ nines xs=3 ∧ lowerSum xs=23 ∧ maxE xs=9) ∨
  (xs.sum=34 ∧ 2≤nines xs ∧ lowerSum xs=24 ∧ maxE xs=9) ∨
  (xs.sum=35 ∧ nines xs=3 ∧ lowerSum xs=24 ∧ maxE xs=9) ∨
  (xs.sum=36 ∧ nines xs=2 ∧ lowerSum xs=25 ∧ maxE xs=10) ∨
  (xs.sum=36 ∧ nines xs=4 ∧ lowerSum xs=24 ∧ maxE xs=9)
instance (xs : List Nat) : Decidable (classified4 xs) := by unfold classified4; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem four_table : ∀ a b c d : Fin 13,
    feasible (sizes4 a.val b.val c.val d.val) → classified4 (sizes4 a.val b.val c.val d.val) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_table : ∀ a b c d f : Fin 7,
    ¬ feasible (sizes5 a.val b.val c.val d.val f.val) := by decide

#print axioms slice_at_least_six
#print axioms lowerRC_le
#print axioms full_nine
#print axioms four_table
#print axioms five_table
end BookC3Arithmetic67

namespace BookC3Witness67
abbrev Triple := Nat × Nat × Nat

def proper (t : Triple) : Prop := t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2
instance (t : Triple) : Decidable (proper t) := by unfold proper; infer_instance

def witness : List Triple :=
  ([0,1,2] : List Nat).flatMap fun x =>
    ([3,4,5] : List Nat).flatMap fun y =>
      ([0,6,7,8] : List Nat).filterMap fun z =>
        if x = z then none else some (x,y,z)

def projections (P : List Triple) : Nat :=
  (P.map (fun t => (t.2.1,t.2.2))).eraseDups.length +
  (P.map (fun t => (t.1,t.2.2))).eraseDups.length +
  (P.map (fun t => (t.1,t.2.1))).eraseDups.length

def support (P : List Triple) := (P.flatMap (fun t => [t.1,t.2.1,t.2.2])).eraseDups

theorem witness_nodup : witness.Nodup := by decide

theorem witness_proper : ∀ t ∈ witness, proper t := by
  have h : witness.all (fun t => decide (proper t)) = true := by decide
  intro t ht
  exact of_decide_eq_true (List.all_eq_true.mp h t ht)

theorem witness_exact : witness.length=33 ∧ projections witness=32 ∧ (support witness).length=9 := by decide

#print axioms witness_nodup
#print axioms witness_proper
#print axioms witness_exact
end BookC3Witness67
