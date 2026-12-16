import Std

namespace CyclicPoset114
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A Boolean mask represents a subset of six ordered coordinates.
def up (z : Nat) : Bool :=
  (([0,1,2].filter z.testBit).length >= 2) &&
  (([3,4,5].filter z.testBit).length >= 2) &&
  (z.testBit 0 || z.testBit 3)

def sub (x z : Nat) : Bool := (x &&& z) == x

def predCore (z : Nat) : List Nat :=
  if up z then (List.range 64).filter fun x =>
    sub x z && (List.range 6).all fun i =>
      !z.testBit i || x.testBit i || !(up (z ^^^ (1 <<< i)))
  else []

def predOrd (a z : Nat) : List Nat :=
  (List.range 64).filter fun x => (a ||| x) == z

-- A rectangular description of the bipartite graph. Each common upper
-- bound z contributes L(z) x R(z). Assign each rectangle to one side.
def listL (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool) : List Nat :=
  (((List.range n).filter fun z => pick z && !(R z).isEmpty).flatMap L)

def listR (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool) : List Nat :=
  (((List.range n).filter fun z => !pick z && !(L z).isEmpty).flatMap R)

def bits (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| (1 <<< i)) 0

theorem fold_bits_mem (xs : List Nat) (m x : Nat) (h : x ∈ xs ∨ m.testBit x = true) :
    (xs.foldl (fun m i => m ||| (1 <<< i)) m).testBit x = true := by
  induction xs generalizing m with
  | nil => simpa using h
  | cons i t ih =>
    simp only [List.foldl_cons]
    apply ih
    rcases h with h | h
    · rcases List.mem_cons.mp h with h | h
      · subst i
        right
        simp [Nat.testBit_shiftLeft]
      · exact Or.inl h
    · right
      simp [h]

theorem bits_mem (xs : List Nat) (x : Nat) (h : x ∈ xs) : (bits xs).testBit x = true :=
  fold_bits_mem xs 0 x (Or.inl h)

def coverL (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool) : Nat := bits (listL n L R pick)
def coverR (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool) : Nat := bits (listR n L R pick)

def card (n m : Nat) : Nat := ((List.range n).filter m.testBit).length

def cost (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool) : Nat :=
  card n (coverL n L R pick) + card n (coverR n L R pick)

theorem rectangle_cover (n : Nat) (L R : Nat → List Nat) (pick : Nat → Bool)
    (x y z : Nat) (hz : z < n) (hx : x ∈ L z) (hy : y ∈ R z) :
    (coverL n L R pick).testBit x = true ∨ (coverR n L R pick).testBit y = true := by
  have hl : (L z).isEmpty = false := by cases h : L z <;> simp_all
  have hr : (R z).isEmpty = false := by cases h : R z <;> simp_all
  cases hp : pick z
  · right
    apply bits_mem
    simp only [listR, List.mem_flatMap, List.mem_filter, List.mem_range]
    exact ⟨z, ⟨hz, by simp [hp,hl]⟩, hy⟩
  · left
    apply bits_mem
    simp only [listL, List.mem_flatMap, List.mem_filter, List.mem_range]
    exact ⟨z, ⟨hz, by simp [hp,hr]⟩, hx⟩


def project (cs : List Nat) (x : Nat) : Nat :=
  (cs.zipIdx.foldl (fun s (i,j) => if x.testBit i then s ||| (1 <<< j) else s) 0)

def embed (cs : List Nat) (x : Nat) : Nat :=
  (cs.zipIdx.foldl (fun s (i,j) => if x.testBit j then s ||| (1 <<< i) else s) 0)

def predTable : Array (List Nat) := #[[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[0,1,2,3,8,9,10,11,16,17,18,19,24,25,26,27],[],[0,1,4,5,8,9,12,13,16,17,20,21,24,25,28,29],[0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30],[7,15,23,31],[],[],[],[],[],[],[],[],[],[],[],[0,1,2,3,8,9,10,11,32,33,34,35,40,41,42,43],[],[0,1,4,5,8,9,12,13,32,33,36,37,40,41,44,45],[0,2,4,6,8,10,12,14,32,34,36,38,40,42,44,46],[7,15,39,47],[],[],[],[0,1,2,3,16,17,18,19,32,33,34,35,48,49,50,51],[],[0,1,4,5,16,17,20,21,32,33,36,37,48,49,52,53],[],[6,7,22,23,38,39,54,55],[],[],[],[56,57,58,59],[],[56,57,60,61],[48,50,52,54,56,58,60,62],[63]]

def fastPred (z : Nat) : List Nat := predTable[z]?.getD []

theorem pred_table_check : (List.range 64).all (fun z => fastPred z == predCore z) = true := by decide

def pop6 (a : Nat) : Nat := ((List.range 6).filter a.testBit).length

def mixedPick (a z : Nat) : Bool := 2^pop6 a < (fastPred z).length

def mixedCost (a : Nat) : Nat :=
  let zs := (List.range 64).filter (sub a)
  ((zs.filter (mixedPick a)).length * 2^pop6 a) +
  card 64 (bits ((zs.filter (fun z => !mixedPick a z)).flatMap fastPred))

def predAt (cs : List Nat) (z : Nat) : List Nat :=
  let localZ := project cs z
  let outside := z ^^^ embed cs localZ
  (fastPred localZ).map fun x => outside ||| embed cs x

def baseCoords : List Nat := [0,1,2,3,4,5]

def p1 : List Nat := [2,6,1,0,7,8]
def p2 : List Nat := [1,5,6,2,7,8]
def p3 : List Nat := [6,7,5,1,8,4]
def p4 : List Nat := [5,6,7,8,9,10]
def p5 : List Nat := [6,4,7,5,3,8]
def p6 : List Nat := [6,7,4,8,0,9]

def z2 : List Nat := [191,223,253,255,319,351,381,383,443,447,475,479,507,509,511]
def z3 : List Nat := [127,191,223,255,367,379,381,383,431,443,447,477,479,495,509,511]

def pairCost (n : Nat) (cs : List Nat) (pick : Nat → Bool) : Nat :=
  cost n (predAt baseCoords) (predAt cs) pick


theorem mixed_check0 : (List.range 8).all (fun a => mixedCost (a+0) <= 31) = true := by decide
theorem mixed_check1 : (List.range 8).all (fun a => mixedCost (a+8) <= 31) = true := by decide
theorem mixed_check2 : (List.range 8).all (fun a => mixedCost (a+16) <= 31) = true := by decide
theorem mixed_check3 : (List.range 8).all (fun a => mixedCost (a+24) <= 31) = true := by decide
theorem mixed_check4 : (List.range 8).all (fun a => mixedCost (a+32) <= 31) = true := by decide
theorem mixed_check5 : (List.range 8).all (fun a => mixedCost (a+40) <= 31) = true := by decide
theorem mixed_check6 : (List.range 8).all (fun a => mixedCost (a+48) <= 31) = true := by decide
theorem mixed_check7 : (List.range 8).all (fun a => mixedCost (a+56) <= 31) = true := by decide

theorem shift1 : pairCost 512 p1 (fun _ => true) = 248 := by decide
 theorem shift2 : pairCost 512 p2 (fun z => z2.contains z) = 248 := by decide
 theorem shift3 : pairCost 512 p3 (fun z => z3.contains z) = 250 := by decide
 theorem shift4 : pairCost 2048 p4 (fun _ => false) = 676 := by decide
 theorem shift5 : pairCost 512 p5 (fun _ => true) = 228 := by decide
 theorem shift6 : pairCost 1024 p6 (fun _ => true) = 455 := by decide

-- Every mask occurs in exactly six translated blocks and the intersections
-- of distinct supports have size at most three.
def seed : List Nat := [1,3,2,0,8,5]
def block (i : Nat) : List Nat := seed.map (fun x => (x+i)%13)

def incidence (e : Nat) : Nat := ((List.range 13).filter fun i => (block i).contains e).length

theorem incidence_check : (List.range 13).all (fun e => incidence e == 6) = true := by decide

theorem intersection_check : (List.range 12).all (fun k =>
  (seed.filter (fun x => (block (k+1)).contains x)).length <= 3) = true := by decide

def smallMinimal (z : Nat) : Bool := up z && (List.range 6).all fun i =>
    !z.testBit i || !(up (z ^^^ (1 <<< i)))

theorem minimal_witnesses : (List.range 6).all (fun i => (List.range 64).any fun z =>
  smallMinimal z && z.testBit i && ((List.range 6).filter z.testBit).length == 4) = true := by decide

theorem final_bounds :
    4096 + 6 = 4102 ∧ 4096 + 6 - 1 = 4101 ∧
    31*128+26 < 4101 ∧ 248*16+26 < 4101 ∧
    250*16+26 < 4101 ∧ 676*4+26 < 4101 ∧
    228*16+26 < 4101 ∧ 455*8+26 < 4101 ∧
    (2^13+13-1)/2 = 4102 := by decide


#print axioms rectangle_cover
#print axioms pred_table_check
#print axioms mixed_check0
#print axioms mixed_check1
#print axioms mixed_check2
#print axioms mixed_check3
#print axioms mixed_check4
#print axioms mixed_check5
#print axioms mixed_check6
#print axioms mixed_check7
#print axioms shift1
#print axioms shift2
#print axioms shift3
#print axioms shift4
#print axioms shift5
#print axioms shift6
#print axioms incidence_check
#print axioms intersection_check
#print axioms minimal_witnesses
#print axioms final_bounds
end CyclicPoset114
