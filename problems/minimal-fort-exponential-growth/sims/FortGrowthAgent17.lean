import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace FortGrowth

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

def partialFort (G : Adj n) (r : Fin n) (F : Mask n) : Prop :=
  F.val != 0 /\ member F r = false /\
  forall v : Fin n, v != r -> member F v = false -> degreeIn G v F != 1

instance (G : Adj n) (r : Fin n) (F : Mask n) : Decidable (partialFort G r F) := by
  unfold partialFort
  infer_instance

def clean (G : Adj n) (r : Fin n) (F : Mask n) : Prop :=
  minFort G F /\ member F r = true /\
    forall H : Mask n, subset H F -> Not (partialFort G r H)

instance (G : Adj n) (r : Fin n) (F : Mask n) : Decidable (clean G r F) := by
  unfold clean
  infer_instance

def adjacency (rows : List Nat) (v w : Fin n) : Bool :=
  (rows[v.val]?.getD 0).testBit w.val

def G5 : Adj 6 := adjacency [62, 57, 49, 51, 15, 15]
def G6 : Adj 7 := adjacency [126, 121, 113, 115, 79, 15, 31]
def P : Adj 3 := adjacency [2,5,2]

theorem clean5_0 : clean G5 0 (7 : Mask 6) := by decide
theorem clean5_1 : clean G5 0 (13 : Mask 6) := by decide
theorem clean5_2 : clean G5 0 (19 : Mask 6) := by decide
theorem clean5_3 : clean G5 0 (21 : Mask 6) := by decide
theorem clean5_4 : clean G5 0 (25 : Mask 6) := by decide
theorem clean5_5 : clean G5 0 (35 : Mask 6) := by decide
theorem clean5_6 : clean G5 0 (37 : Mask 6) := by decide
theorem clean5_7 : clean G5 0 (41 : Mask 6) := by decide
theorem avoid5_0 : minFort G5 (10 : Mask 6) := by decide
theorem avoid5_1 : minFort G5 (22 : Mask 6) := by decide
theorem avoid5_2 : minFort G5 (28 : Mask 6) := by decide
theorem avoid5_3 : minFort G5 (38 : Mask 6) := by decide
theorem avoid5_4 : minFort G5 (44 : Mask 6) := by decide
theorem avoid5_5 : minFort G5 (48 : Mask 6) := by decide
theorem clean6_0 : clean G6 0 (7 : Mask 7) := by decide
theorem clean6_1 : clean G6 0 (13 : Mask 7) := by decide
theorem clean6_2 : clean G6 0 (19 : Mask 7) := by decide
theorem clean6_3 : clean G6 0 (21 : Mask 7) := by decide
theorem clean6_4 : clean G6 0 (25 : Mask 7) := by decide
theorem clean6_5 : clean G6 0 (35 : Mask 7) := by decide
theorem clean6_6 : clean G6 0 (37 : Mask 7) := by decide
theorem clean6_7 : clean G6 0 (41 : Mask 7) := by decide
theorem clean6_8 : clean G6 0 (49 : Mask 7) := by decide
theorem clean6_9 : clean G6 0 (67 : Mask 7) := by decide
theorem clean6_10 : clean G6 0 (69 : Mask 7) := by decide
theorem clean6_11 : clean G6 0 (73 : Mask 7) := by decide
theorem clean6_12 : clean G6 0 (97 : Mask 7) := by decide
theorem avoid6_0 : minFort G6 (10 : Mask 7) := by decide
theorem avoid6_1 : minFort G6 (22 : Mask 7) := by decide
theorem avoid6_2 : minFort G6 (28 : Mask 7) := by decide
theorem avoid6_3 : minFort G6 (38 : Mask 7) := by decide
theorem avoid6_4 : minFort G6 (44 : Mask 7) := by decide
theorem avoid6_5 : minFort G6 (50 : Mask 7) := by decide
theorem avoid6_6 : minFort G6 (52 : Mask 7) := by decide
theorem avoid6_7 : minFort G6 (56 : Mask 7) := by decide
theorem avoid6_8 : minFort G6 (70 : Mask 7) := by decide
theorem avoid6_9 : minFort G6 (76 : Mask 7) := by decide
theorem avoid6_10 : minFort G6 (80 : Mask 7) := by decide
theorem avoid6_11 : minFort G6 (98 : Mask 7) := by decide
theorem avoid6_12 : minFort G6 (100 : Mask 7) := by decide
theorem avoid6_13 : minFort G6 (104 : Mask 7) := by decide
theorem path_clean : clean P 0 (5 : Mask 3) := by decide
#print axioms clean5_0
#print axioms clean6_0
end FortGrowth
