import Std
namespace Direct13_49
set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Literal internal graph. Bits 0..2 are the vertices with external stubs.
def edges : List (Nat × Nat) := [(0, 3), (1, 3), (2, 3), (0, 4), (1, 7), (2, 8), (4, 5), (5, 6), (6, 7), (8, 10), (9, 11), (10, 12), (11, 8), (12, 9), (4, 9), (5, 10), (6, 11), (7, 12)]
def parity (m : BitVec 18) (v : Nat) : Bool :=
  edges.zipIdx.foldl (fun b ((a,c),i) => b ^^ (m.getLsbD i && (a==v || c==v))) (v<3)
def cuts : List (Nat × Nat) := [(16, 16456), (8, 7), (14, 49), (8180, 28), (8178, 42), (64, 65920), (1024, 35328), (512, 25600), (128, 131344), (256, 4640), (32, 32960), (2048, 70656), (4096, 141312), (7936, 245792), (5344, 74320), (6848, 22672), (5680, 132744), (2672, 45320), (3424, 3424), (8176, 56)]
def cutMask (c : Nat) : Nat := (edges.zipIdx.foldl (fun s ((a,b),i) => if c.testBit a != c.testBit b then s + 2^i else s) 0)
theorem cutMaskCheck : cuts.all (fun (v,c) => v > 0 && v < 8191 && cutMask v == c) = true := by decide
def hit (e : Nat → Bool) : Bool := cuts.all fun (_,c) => (List.range 18).any fun i => c.testBit i && e i
-- A spanning tree has 12 edges. Its edge bits are determined by the
-- augmented vertex parities and the remaining six chord bits.
theorem tree0 (m : BitVec 18) : m.getLsbD 0 = (parity m 0 ^^ parity m 4 ^^ parity m 5 ^^ parity m 6 ^^ true ^^ m.getLsbD 8 ^^ m.getLsbD 14 ^^ m.getLsbD 15 ^^ m.getLsbD 16) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree1 (m : BitVec 18) : m.getLsbD 1 = (parity m 1 ^^ parity m 7 ^^ true ^^ m.getLsbD 8 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree2 (m : BitVec 18) : m.getLsbD 2 = (parity m 2 ^^ parity m 8 ^^ parity m 9 ^^ parity m 10 ^^ parity m 11 ^^ parity m 12 ^^ true ^^ m.getLsbD 14 ^^ m.getLsbD 15 ^^ m.getLsbD 16 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree3 (m : BitVec 18) : m.getLsbD 3 = (parity m 4 ^^ parity m 5 ^^ parity m 6 ^^ m.getLsbD 8 ^^ m.getLsbD 14 ^^ m.getLsbD 15 ^^ m.getLsbD 16) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree4 (m : BitVec 18) : m.getLsbD 4 = (parity m 7 ^^ m.getLsbD 8 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree5 (m : BitVec 18) : m.getLsbD 5 = (parity m 8 ^^ parity m 9 ^^ parity m 10 ^^ parity m 11 ^^ parity m 12 ^^ m.getLsbD 14 ^^ m.getLsbD 15 ^^ m.getLsbD 16 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree6 (m : BitVec 18) : m.getLsbD 6 = (parity m 5 ^^ parity m 6 ^^ m.getLsbD 8 ^^ m.getLsbD 15 ^^ m.getLsbD 16) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree7 (m : BitVec 18) : m.getLsbD 7 = (parity m 6 ^^ m.getLsbD 8 ^^ m.getLsbD 16) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree9 (m : BitVec 18) : m.getLsbD 9 = (parity m 10 ^^ parity m 12 ^^ m.getLsbD 13 ^^ m.getLsbD 15 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree10 (m : BitVec 18) : m.getLsbD 10 = (parity m 9 ^^ m.getLsbD 13 ^^ m.getLsbD 14) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree11 (m : BitVec 18) : m.getLsbD 11 = (parity m 12 ^^ m.getLsbD 13 ^^ m.getLsbD 17) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
theorem tree12 (m : BitVec 18) : m.getLsbD 12 = (parity m 9 ^^ parity m 11 ^^ m.getLsbD 13 ^^ m.getLsbD 14 ^^ m.getLsbD 16) := by
  simp [parity,edges,List.zipIdx]
  grind (splits := 20)
def decode (j : Fin 13) (b8 b13 b14 b15 b16 b17 : Bool) : Nat → Bool
  | 0 => (j.val == 0) ^^ (j.val == 4) ^^ (j.val == 5) ^^ (j.val == 6) ^^ true ^^ b8 ^^ b14 ^^ b15 ^^ b16
  | 1 => (j.val == 1) ^^ (j.val == 7) ^^ true ^^ b8 ^^ b17
  | 2 => (j.val == 2) ^^ (j.val == 8) ^^ (j.val == 9) ^^ (j.val == 10) ^^ (j.val == 11) ^^ (j.val == 12) ^^ true ^^ b14 ^^ b15 ^^ b16 ^^ b17
  | 3 => (j.val == 4) ^^ (j.val == 5) ^^ (j.val == 6) ^^ b8 ^^ b14 ^^ b15 ^^ b16
  | 4 => (j.val == 7) ^^ b8 ^^ b17
  | 5 => (j.val == 8) ^^ (j.val == 9) ^^ (j.val == 10) ^^ (j.val == 11) ^^ (j.val == 12) ^^ b14 ^^ b15 ^^ b16 ^^ b17
  | 6 => (j.val == 5) ^^ (j.val == 6) ^^ b8 ^^ b15 ^^ b16
  | 7 => (j.val == 6) ^^ b8 ^^ b16
  | 8 => b8
  | 9 => (j.val == 10) ^^ (j.val == 12) ^^ b13 ^^ b15 ^^ b17
  | 10 => (j.val == 9) ^^ b13 ^^ b14
  | 11 => (j.val == 12) ^^ b13 ^^ b17
  | 12 => (j.val == 9) ^^ (j.val == 11) ^^ b13 ^^ b14 ^^ b16
  | 13 => b13
  | 14 => b14
  | 15 => b15
  | 16 => b16
  | 17 => b17
  | _ => false
theorem decodedCheck : ∀ (j : Fin 13) (b8 b13 b14 b15 b16 b17 : Bool), hit (decode j b8 b13 b14 b15 b16 b17) = false := by decide
theorem recover (m : BitVec 18) (j : Fin 13)
    (h : ∀ v : Nat, v < 13 → parity m v = (j.val == v)) (i : Nat) (hi : i < 18) :
    m.getLsbD i = decode j (m.getLsbD 8) (m.getLsbD 13) (m.getLsbD 14) (m.getLsbD 15) (m.getLsbD 16) (m.getLsbD 17) i := by
  have cases : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 := by omega
  rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · simpa only [decode, h 0 (by decide), h 4 (by decide), h 5 (by decide), h 6 (by decide)] using tree0 m
  · simpa only [decode, h 1 (by decide), h 7 (by decide)] using tree1 m
  · simpa only [decode, h 2 (by decide), h 8 (by decide), h 9 (by decide), h 10 (by decide), h 11 (by decide), h 12 (by decide)] using tree2 m
  · simpa only [decode, h 4 (by decide), h 5 (by decide), h 6 (by decide)] using tree3 m
  · simpa only [decode, h 7 (by decide)] using tree4 m
  · simpa only [decode, h 8 (by decide), h 9 (by decide), h 10 (by decide), h 11 (by decide), h 12 (by decide)] using tree5 m
  · simpa only [decode, h 5 (by decide), h 6 (by decide)] using tree6 m
  · simpa only [decode, h 6 (by decide)] using tree7 m
  · rfl
  · simpa only [decode, h 10 (by decide), h 12 (by decide)] using tree9 m
  · simpa only [decode, h 9 (by decide)] using tree10 m
  · simpa only [decode, h 12 (by decide)] using tree11 m
  · simpa only [decode, h 9 (by decide), h 11 (by decide)] using tree12 m
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
-- Exact universal statement: no connected selected subgraph of this block
-- has only one odd-degree vertex after activating all three stubs.
theorem noSingleOdd (m : BitVec 18) (j : Fin 13)
    (h : ∀ v : Nat, v < 13 → parity m v = (j.val == v)) :
    hit m.getLsbD = false := by
  have hc := decodedCheck j (m.getLsbD 8) (m.getLsbD 13) (m.getLsbD 14) (m.getLsbD 15) (m.getLsbD 16) (m.getLsbD 17)
  have heq : hit m.getLsbD = hit (decode j (m.getLsbD 8) (m.getLsbD 13) (m.getLsbD 14) (m.getLsbD 15) (m.getLsbD 16) (m.getLsbD 17)) := by
    apply Bool.eq_iff_iff.mpr
    simp only [hit, List.all_eq_true, List.any_eq_true]
    constructor
    · intro h1 c hmem
      obtain ⟨i,hi,hh⟩ := h1 c hmem
      exact ⟨i,hi,by simpa only [← recover m j h i (List.mem_range.mp hi)] using hh⟩
    · intro h1 c hmem
      obtain ⟨i,hi,hh⟩ := h1 c hmem
      exact ⟨i,hi,by simpa only [recover m j h i (List.mem_range.mp hi)] using hh⟩
  rw [heq,hc]
#print axioms cutMaskCheck
#print axioms decodedCheck
#print axioms recover
#print axioms noSingleOdd
end Direct13_49
