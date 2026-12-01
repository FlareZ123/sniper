import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace IrrelevantCounterexamples

abbrev Mask (n : Nat) := Fin (2 ^ n)
abbrev Adj (n : Nat) := Fin n -> Fin n -> Bool

def member (F : Mask n) (v : Fin n) : Bool := F.val.testBit v.val

def subset (F H : Mask n) : Prop :=
  forall v : Fin n, member F v = true -> member H v = true

instance (F H : Mask n) : Decidable (subset F H) := by
  unfold subset
  infer_instance

def degreeIn (G : Adj n) (v : Fin n) (F : Mask n) : Nat :=
  ((List.finRange n).filter (fun w => G v w && member F w)).length

def fort (G : Adj n) (F : Mask n) : Prop :=
  F.val != 0 /\ forall v : Fin n, member F v = false -> degreeIn G v F != 1

instance (G : Adj n) (F : Mask n) : Decidable (fort G F) := by
  unfold fort
  infer_instance

def minFort (G : Adj n) (F : Mask n) : Prop :=
  fort G F /\ forall H : Mask n, subset H F -> fort G H -> H = F

instance (G : Adj n) (F : Mask n) : Decidable (minFort G F) := by
  unfold minFort
  infer_instance

def irrelevant (G : Adj n) (v : Fin n) : Prop :=
  forall F : Mask n, minFort G F -> member F v = false

instance (G : Adj n) (v : Fin n) : Decidable (irrelevant G v) := by
  unfold irrelevant
  infer_instance

def starCenter (G : Adj n) (R : Mask n) (v : Fin n) : Prop :=
  member R v = true /\
  2 <= ((List.finRange n).filter (fun w => G v w && member R w && decide (degreeIn G w R = 1))).length

instance (G : Adj n) (R : Mask n) (v : Fin n) : Decidable (starCenter G R v) := by
  unfold starCenter
  infer_instance

def adjacency (rows : List Nat) (v w : Fin n) : Bool :=
  (rows[v.val]?.getD 0).testBit w.val

def G5 : Adj 5 := adjacency [14,5,3,17,8]
def G6 : Adj 6 := adjacency [54,13,3,2,1,1]
-- A={0,1}, B={2,3}, C={4,5}, x=6.
def G7 : Adj 7 := adjacency [12,12,51,51,76,76,48]

def simple (G : Adj n) : Prop :=
  (forall v : Fin n, G v v = false) /\ (forall v w : Fin n, G v w = G w v)

instance (G : Adj n) : Decidable (simple G) := by
  unfold simple
  infer_instance

theorem simple5 : simple G5 := by decide
theorem simple6 : simple G6 := by decide
theorem simple7 : simple G7 := by decide

theorem five_no_first_star : forall v : Fin 5, Not (starCenter G5 31 v) := by decide
theorem five_irrelevant : irrelevant G5 3 := by decide
theorem five_minimal_forts : forall F : Mask 5,
    minFort G5 F <-> (F.val = 6 \/ F.val = 19 \/ F.val = 21) := by decide

theorem six_first_star : forall v : Fin 6, starCenter G6 63 v <-> v.val = 0 := by decide
theorem six_first_star_leaves : forall v : Fin 6,
    (G6 0 v = true /\ degreeIn G6 v 63 = 1) <-> (v.val = 4 \/ v.val = 5) := by decide
theorem six_second_star : forall v : Fin 6, starCenter G6 14 v <-> v.val = 1 := by decide
theorem six_relevant_second_star : minFort G6 (14 : Mask 6) /\ member (14 : Mask 6) (1 : Fin 6) = true := by decide
theorem six_minimal_forts : forall F : Mask 6,
    minFort G6 F <-> (F.val = 14 \/ F.val = 28 \/ F.val = 44 \/ F.val = 48) := by decide

theorem seven_no_first_star : forall v : Fin 7, Not (starCenter G7 127 v) := by decide
theorem seven_minimal_forts : forall F : Mask 7,
    minFort G7 F <-> (F.val = 3 \/ F.val = 12 \/ F.val = 48) := by decide
theorem seven_irrelevant : irrelevant G7 6 := by decide

#print axioms five_irrelevant
#print axioms six_relevant_second_star
#print axioms seven_irrelevant

end IrrelevantCounterexamples
