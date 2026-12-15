import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option synthInstance.maxSize 512
set_option synthInstance.maxHeartbeats 0

namespace BajnokInverse120

-- A subset of the additive cyclic group Z/11Z; Fin 11's addition and
-- multiplication are residue operations. No arbitrary sum-set surrogate.
def A : List (Fin 11) := [0,1,2,4,5,7]

def triple (s : Fin 11) : Prop :=
  ∃ x y z : Fin 11, x ∈ A ∧ y ∈ A ∧ z ∈ A ∧
  x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x+y+z = s
instance (s : Fin 11) : Decidable (triple s) := by
  unfold triple A
  infer_instance

def tripleCount : Nat :=
  ((List.finRange 11).filter fun s => decide (triple s)).length

-- An AP of length exactly six, with nonzero step, as a subset.
def ap : Prop :=
  ∃ a d : Fin 11, d ≠ 0 ∧
  ∀ x : Fin 11, x ∈ A ↔ ∃ k : Fin 6, x = a + d * (Fin.ofNat 11 k.val)

instance : Decidable ap := by
  unfold ap A
  infer_instance

theorem set_size : A.Nodup ∧ A.length = 6 := by decide
theorem prime_order : ∀ d : Fin 11, 1 < d.val → 11 % d.val ≠ 0 := by decide
theorem range_hypothesis :
    2 ≤ 3 ∧ 3 ≤ A.length-2 ∧ A.length ≤ 11 ∧
      3 * (A.length-3) + 1 < 11 := by decide
theorem exact_triples : ∀ s : Fin 11, triple s ↔ s ≠ 4 := by decide
theorem cardinality : tripleCount = 3 * (A.length-3)+1 := by decide
theorem not_ap : ¬ ap := by decide
theorem no_exception : 3 ≠ 1 ∧ ¬ (3 = 2 ∧ A.length = 4) := by decide

-- Stronger difference-count certificate: all nonzero shifts intersect
-- the set in exactly three residues, not five as for a six-term AP.
def overlap (d : Fin 11) : Nat :=
  (A.filter fun x => decide (x+d ∈ A)).length
theorem equal_overlaps : ∀ d : Fin 11, d ≠ 0 → overlap d = 3 := by decide

#print axioms set_size
#print axioms prime_order
#print axioms range_hypothesis
#print axioms exact_triples
#print axioms cardinality
#print axioms not_ap
#print axioms no_exception
#print axioms equal_overlaps


-- Second example in a different parameter regime, h < m/2.
def B : List (Fin 17) := [3,5,6,7,10,11,12,14]
def tripleB (s : Fin 17) : Prop :=
  ∃ x y z : Fin 17, x ∈ B ∧ y ∈ B ∧ z ∈ B ∧
  x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x+y+z = s
instance (s : Fin 17) : Decidable (tripleB s) := by
  unfold tripleB B
  infer_instance
def tripleCountB : Nat :=
  ((List.finRange 17).filter fun s => decide (tripleB s)).length
def apB : Prop :=
  ∃ a d : Fin 17, d ≠ 0 ∧
  ∀ x : Fin 17, x ∈ B ↔ ∃ k : Fin 8, x = a + d * (Fin.ofNat 17 k.val)
instance : Decidable apB := by
  unfold apB B
  infer_instance
theorem set_sizeB : B.Nodup ∧ B.length = 8 := by decide
theorem prime_orderB : ∀ d : Fin 17, 1 < d.val → 17 % d.val ≠ 0 := by decide
theorem range_hypothesisB :
    2 ≤ 3 ∧ 3 < B.length-3 ∧ B.length ≤ 17 ∧
      3 * (B.length-3) + 1 < 17 := by decide
theorem exact_triplesB : ∀ s : Fin 17, tripleB s ↔ s ≠ 0 := by decide
theorem cardinalityB : tripleCountB = 3 * (B.length-3)+1 := by decide
theorem not_apB : ¬ apB := by decide

#print axioms set_sizeB
#print axioms prime_orderB
#print axioms range_hypothesisB
#print axioms exact_triplesB
#print axioms cardinalityB
#print axioms not_apB

end BajnokInverse120
