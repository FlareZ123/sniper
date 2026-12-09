import geometry37
namespace ZL37

def RectangleFree (B : Matrix m n) : Prop :=
  ∀ i p j q, i ≠ p → j ≠ q → ¬(B i j = true ∧ B i q = true ∧ B p j = true ∧ B p q = true)

def endpoints (E : List (Cell m n × Cell m n)) : List (Cell m n) :=
  E.flatMap (fun (x,y) => [x,y])

def occupied (B : Matrix m n) (E : List (Cell m n × Cell m n)) : Matrix m n :=
  fun i j => B i j || (endpoints E).contains (i,j)

def ValidAug (B : Matrix m n) (E : List (Cell m n × Cell m n)) : Prop :=
  RectangleFree B ∧ (endpoints E).Nodup ∧
  ∀ xy ∈ E, B xy.1.1 xy.1.2 = false ∧ B xy.2.1 xy.2.2 = false ∧
    Allowed (occupied B E) xy.1 xy.2

def baseCount (B : Matrix m n) : Nat :=
  ((List.finRange m).map (fun i => ((List.finRange n).filter (B i)).length)).sum

def fromMasks (m n : Nat) (bs : List Nat) : Matrix m n :=
  fun i j => (bs[i.val]?.getD 0).testBit j.val

def B12 : Matrix 12 6 := fromMasks 12 6 [1,3,5,9,14,17,20,24,33,36,40,50]
def E12 : List (Cell 12 6 × Cell 12 6) :=
  [((0,2),(1,4)),((0,3),(1,5)),((2,3),(5,5)),((3,2),(8,4)),
   ((0,1),(6,5)),((2,1),(7,5)),((3,1),(9,4)),((4,0),(10,4)),
   ((5,1),(6,3)),((8,1),(7,2)),((11,0),(9,3))]

def B14 : Matrix 14 6 := fromMasks 14 6 [1,3,5,6,9,10,12,17,18,20,33,34,36,56]
def E14 : List (Cell 14 6 × Cell 14 6) :=
  [((0,2),(1,4)),((0,3),(1,5)),((2,3),(7,5)),((3,3),(8,5)),
   ((4,2),(10,4)),((5,2),(11,4)),((0,1),(6,4)),((2,1),(6,5)),
   ((3,0),(9,5)),((4,1),(12,4)),((7,1),(9,3)),((8,0),(12,3)),((10,1),(13,2))]

instance (B : Matrix m n) : Decidable (RectangleFree B) := by
  unfold RectangleFree; infer_instance
instance (O : Matrix m n) (x y : Cell m n) : Decidable (C2 O x y) := by
  unfold C2; infer_instance
instance (O : Matrix m n) (x y : Cell m n) : Decidable (C3 O x y) := by
  unfold C3; infer_instance
instance (O : Matrix m n) (x y : Cell m n) : Decidable (Allowed O x y) := by
  unfold Allowed; infer_instance
instance (B : Matrix m n) (E : List (Cell m n × Cell m n)) : Decidable (ValidAug B E) := by
  unfold ValidAug; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower12 : ValidAug B12 E12 ∧ baseCount B12 = 25 ∧ E12.length = 11 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower14 : ValidAug B14 E14 ∧ baseCount B14 = 28 ∧ E14.length = 13 := by decide +kernel

#print axioms lower12
#print axioms lower14
end ZL37
