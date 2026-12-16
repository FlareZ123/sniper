import Std

/-! Finite combinatorial core of the four-port cut proof.
The graph-to-signature implications and path gluing are analytic. -/
namespace FourPort9

def mate (m : Fin 3) (i : Fin 4) : Fin 4 :=
  if m.val = 0 then (if i.val = 0 then 1 else if i.val = 1 then 0 else if i.val = 2 then 3 else 2)
  else if m.val = 1 then (if i.val = 0 then 2 else if i.val = 2 then 0 else if i.val = 1 then 3 else 1)
  else (if i.val = 0 then 3 else if i.val = 3 then 0 else if i.val = 1 then 2 else 1)

abbrev Distinct4 (k i j r : Fin 4) : Prop :=
  k ≠ i ∧ k ≠ j ∧ k ≠ r ∧ i ≠ j ∧ i ≠ r ∧ j ≠ r

theorem mate_involution : ∀ (m : Fin 3) (i : Fin 4), mate m (mate m i) = i := by decide

theorem mate_no_fixed : ∀ (m : Fin 3) (i : Fin 4), mate m i ≠ i := by decide

theorem two_splits : ∀ (m : Fin 3) (k i j : Fin 4), i ≠ j →
    ¬ (mate m k = i ∧ mate m k = j) := by decide

-- A through pairing on A and a full three-run cover on B can coexist
-- without a spanning path only when the B through run is a matched pair.
-- In that case the surviving terminal crossing r is the mate of k.
theorem complementary_mate : ∀ (m : Fin 3) (k i j r : Fin 4),
    Distinct4 k i j r → mate m i = j → mate m k = r := by decide

-- A terminal witness starting at a port cannot use that same port as its
-- final crossing (it would visit the vertex twice).
theorem no_mate_start : ∀ (m : Fin 3) (k i j r l : Fin 4),
    Distinct4 k i j r → mate m i = j → l ≠ r → l ≠ mate m k := by decide

-- The K_{2,2} central-edge obstruction in a six-vertex cubic core:
-- encode its four edges by 0,1,2,3 in row-major order. Disjoint edges
-- differ in both coordinates, so each has exactly one disjoint partner.
abbrev disjointCentral (i j : Fin 4) : Prop :=
  i.val / 2 ≠ j.val / 2 ∧ i.val % 2 ≠ j.val % 2

theorem no_three_pairwise_disjoint : ∀ (i j k : Fin 4),
    disjointCentral i j → disjointCentral i k → ¬ disjointCentral j k := by decide

#print axioms mate_involution
#print axioms mate_no_fixed
#print axioms two_splits
#print axioms complementary_mate
#print axioms no_mate_start
#print axioms no_three_pairwise_disjoint
end FourPort9
