import RowOnce22
namespace RowOnce22
def new11 : List (Edge (Fin 28) (Fin 8)) :=
  [((3,2),(10,7)),((3,7),(5,3)),((5,5),(14,0)),((5,7),(9,0)),((6,2),(16,4)),((10,3),(21,4)),((10,6),(14,1)),((12,0),(19,6)),((12,2),(15,6)),((12,4),(19,0)),((16,5),(21,2))]

def patch23 : List (Edge (Fin 28) (Fin 8)) := [((0,2),(1,3)),((8,0),(13,1)),((22,6),(23,7)),((26,4),(27,5)),((4,6),(11,3)),((11,7),(17,0)),((17,4),(18,1)),((18,5),(4,2)),((9,2),(15,7)),((15,3),(20,4)),((20,0),(6,5)),((6,1),(9,6)),((3,2),(10,7)),((3,7),(5,3)),((5,5),(14,0)),((5,7),(9,0)),((6,2),(16,4)),((10,3),(21,4)),((10,6),(14,1)),((12,0),(19,6)),((12,2),(15,6)),((12,4),(19,0)),((16,5),(21,2))]

theorem patch23_extends : patch23 = patch8.take 12 ++ new11 := by rfl

def crossRow (r : Fin 28) : Bool :=
  let mask := (rowMasks 8)[r.val]!
  (mask &&& 15 != 0) && (mask &&& 240 != 0)

def occ23 (r : Fin 28) (c : Fin 8) : Prop := ([7, 13, 9, 149, 101, 233, 167, 6, 11, 87, 234, 202, 151, 14, 23, 236, 116, 149, 58, 105, 89, 156, 112, 208, 144, 96, 176, 224] : List Nat)[r.val]!.testBit c.val = true
instance (r : Fin 28) (c : Fin 8) : Decidable (occ23 r c) := by unfold occ23; infer_instance

theorem occ23_equiv : ∀ r : Fin 28, ∀ c : Fin 8, occ23 r c ↔ occupied (base 28 8) patch23 r c := by decide

theorem patch23_simple : (ends patch23).Nodup ∧ (∀ p∈ends patch23, ¬ base 28 8 p.1 p.2) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem patch23_mask_legal : ∀ e∈patch23, Legal occ23 e := by decide

theorem patch23_legal : patch23.length=23 ∧ Admissible (base 28 8) patch23 ∧
    Nondegenerate patch23 := by
  refine ⟨by decide, ⟨patch23_simple.1,patch23_simple.2,?_⟩,by decide⟩
  intro e he
  have h := patch23_mask_legal e he
  have hO : occupied (base 28 8) patch23 = occ23 := by
    funext r c; exact propext (occ23_equiv r c).symm
  rwa [hO]


theorem new11_local : new11.length=11 ∧
    (∀ e∈new11, crossRow e.1.1 = true ∧ crossRow e.2.1 = true ∧ e.1.2.val/4 ≠ e.2.2.val/4) := by decide

#print axioms patch23_extends
#print axioms new11_local

#print axioms patch23_legal
end RowOnce22
