import Std

/-!
The support graph has the four P-cells as vertices. Its six Boolean edge flags
are the actual six unordered pairs 01, 02, 03, 12, 13, 23. In the analytic
order-60 argument an edge means that the corresponding Q-cell has at least
three internal edges. This file proves the finite support-graph counting lemma
and its precise arithmetic transport. It does not formalize the no-isolates
lemma, the P-cell edge estimate, or the complete original graph theorem.
-/
namespace DenseOrder60Budget120
set_option maxHeartbeats 0

def bit (b : Bool) : Nat := if b then 1 else 0

def degree0 (e01 e02 e03 : Bool) : Nat := bit e01 + bit e02 + bit e03

def degree1 (e01 e12 e13 : Bool) : Nat := bit e01 + bit e12 + bit e13

def degree2 (e02 e12 e23 : Bool) : Nat := bit e02 + bit e12 + bit e23

def degree3 (e03 e13 e23 : Bool) : Nat := bit e03 + bit e13 + bit e23

def heavyEdgeCount (e01 e02 e03 e12 e13 e23 : Bool) : Nat :=
  bit e01 + bit e02 + bit e03 + bit e12 + bit e13 + bit e23

/-- The number of the four actual vertices whose support degree is at most 1. -/
def lowDegreeCount (e01 e02 e03 e12 e13 e23 : Bool) : Nat :=
  (if degree0 e01 e02 e03 ≤ 1 then 1 else 0) +
  (if degree1 e01 e12 e13 ≤ 1 then 1 else 0) +
  (if degree2 e02 e12 e23 ≤ 1 then 1 else 0) +
  (if degree3 e03 e13 e23 ≤ 1 then 1 else 0)

/-- Each selected unordered edge contributes to its two endpoint degrees. -/
theorem support_handshake (e01 e02 e03 e12 e13 e23 : Bool) :
    degree0 e01 e02 e03 + degree1 e01 e12 e13 +
      degree2 e02 e12 e23 + degree3 e03 e13 e23 =
    2 * heavyEdgeCount e01 e02 e03 e12 e13 e23 := by
  cases e01 <;> cases e02 <;> cases e03 <;>
    cases e12 <;> cases e13 <;> cases e23 <;> decide

/-- Exact enumeration of all 64 simple support graphs on these four vertices. -/
theorem support_budget (e01 e02 e03 e12 e13 e23 : Bool) :
    4 ≤ heavyEdgeCount e01 e02 e03 e12 e13 e23 +
      lowDegreeCount e01 e02 e03 e12 e13 e23 := by
  cases e01 <;> cases e02 <;> cases e03 <;>
    cases e12 <;> cases e13 <;> cases e23 <;> decide

/-- T is the total number of Q-edges above the twelve-edge baseline. The
hypotheses are exactly the two analytic graph estimates needed for transport. -/
theorem order60_edge_lower_bound (e01 e02 e03 e12 e13 e23 : Bool)
    (T E : Nat)
    (hheavy : heavyEdgeCount e01 e02 e03 e12 e13 e23 ≤ T)
    (hedges : 222 + T + lowDegreeCount e01 e02 e03 e12 e13 e23 ≤ E) :
    226 ≤ E := by
  have hbudget := support_budget e01 e02 e03 e12 e13 e23
  omega

#print axioms support_handshake
#print axioms support_budget
#print axioms order60_edge_lower_bound
end DenseOrder60Budget120
