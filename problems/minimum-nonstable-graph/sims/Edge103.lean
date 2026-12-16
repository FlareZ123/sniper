import Std

namespace Edge103

-- A labeled simple graph on Fin 15, with each unordered edge listed once.
def edges : List (Nat × Nat) := [(0,1),(0,3),(0,5),(0,14),(1,2),(1,4),(1,10),(2,3),(2,9),(2,12),(3,4),(3,8),(3,10),(4,6),(4,11),(6,8),(7,8),(7,10),(8,12),(8,14),(10,13)]

theorem graph_valid : edges.Nodup ∧ edges.length = 21 ∧
    ∀ e ∈ edges, e.1 < e.2 ∧ e.2 < 15 := by decide

-- Each 15-bit number represents exactly its set of selected vertices.
def independent (s : Nat) : Bool :=
  edges.all (fun e => !(s.testBit e.1 && s.testBit e.2))

def cardinality (s : Nat) : Nat :=
  (List.range 15).countP (fun i => s.testBit i)

def addMask (v : List Nat) (s : Nat) : List Nat :=
  if independent s then
    let k := cardinality s
    v.set k (v[k]! + 1)
  else v

def block (j : Nat) : List Nat :=
  (List.range 1024).foldl (fun v i => addMask v (1024*j+i)) (List.replicate 16 0)

theorem addMask_length (v : List Nat) (s : Nat) :
    (addMask v s).length = v.length := by
  unfold addMask
  split <;> simp

theorem addMask_get (v : List Nat) (s k : Nat) (hk : k < v.length) :
    (addMask v s)[k]! = v[k]! +
      (if independent s && cardinality s == k then 1 else 0) := by
  unfold addMask
  by_cases hi : independent s = true
  · simp only [hi, ↓reduceIte, Bool.true_and]
    by_cases hc : cardinality s = k
    · simp [hc, getElem!_pos, hk]
    · simp [hc, getElem!_pos, hk]
  · simp [hi]

theorem fold_count (l : List Nat) (v : List Nat) (k : Nat) (hk : k < v.length) :
    (l.foldl addMask v)[k]! = v[k]! +
      l.countP (fun s => independent s && cardinality s == k) := by
  induction l generalizing v with
  | nil => simp
  | cons s l ih =>
    rw [List.foldl_cons, ih (addMask v s) (by rwa [addMask_length]), addMask_get v s k hk,
      List.countP_cons]
    omega

-- The block histogram counts precisely masks, with no pruning or approximation.
theorem block_count (j k : Nat) (hk : k < 16) :
    (block j)[k]! = (List.range 1024).countP
      (fun i => independent (1024*j+i) && cardinality (1024*j+i) == k) := by
  unfold block
  rw [← List.foldl_map]
  rw [fold_count _ _ _ (by simpa using hk), List.countP_map]
  have hz : (List.replicate 16 (0 : Nat))[k]! = 0 := by
    rw [getElem!_pos]
    · exact List.getElem_replicate _
    · simpa using hk
  rw [hz, Nat.zero_add]
  rfl

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem block_0 : block 0 = [1, 10, 33, 46, 27, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_1 : block 1 = [0, 1, 7, 17, 16, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_2 : block 2 = [0, 1, 9, 27, 34, 19, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_3 : block 3 = [0, 0, 1, 6, 12, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_4 : block 4 = [0, 1, 8, 22, 28, 18, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_5 : block 5 = [0, 0, 1, 5, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_6 : block 6 = [0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_7 : block 7 = [0, 0, 0, 1, 4, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_8 : block 8 = [0, 1, 10, 33, 46, 27, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_9 : block 9 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_10 : block 10 = [0, 0, 1, 9, 27, 34, 19, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_11 : block 11 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_12 : block 12 = [0, 0, 1, 8, 22, 28, 18, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_13 : block 13 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_14 : block 14 = [0, 0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0] := by decide
theorem block_15 : block 15 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_16 : block 16 = [0, 1, 8, 22, 28, 18, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_17 : block 17 = [0, 0, 1, 5, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_18 : block 18 = [0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_19 : block 19 = [0, 0, 0, 1, 4, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_20 : block 20 = [0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_21 : block 21 = [0, 0, 0, 1, 4, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_22 : block 22 = [0, 0, 0, 1, 6, 15, 20, 15, 6, 1, 0, 0, 0, 0, 0, 0] := by decide
theorem block_23 : block 23 = [0, 0, 0, 0, 1, 3, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_24 : block 24 = [0, 0, 1, 8, 22, 28, 18, 6, 1, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_25 : block 25 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_26 : block 26 = [0, 0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0] := by decide
theorem block_27 : block 27 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_28 : block 28 = [0, 0, 0, 1, 7, 18, 23, 16, 6, 1, 0, 0, 0, 0, 0, 0] := by decide
theorem block_29 : block 29 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide
theorem block_30 : block 30 = [0, 0, 0, 0, 1, 6, 15, 20, 15, 6, 1, 0, 0, 0, 0, 0] := by decide
theorem block_31 : block 31 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide

def blocks : List (List Nat) := (List.range 32).map block

def coeffs : List Nat := blocks.foldl (List.zipWith (· + ·)) (List.replicate 16 0)

-- Every mask is in a unique checked block.
theorem mask_partition (s : Nat) (hs : s < 32768) :
    ∃ j i : Nat, j < 32 ∧ i < 1024 ∧ s = 1024*j+i ∧
      ∀ j' i' : Nat, j' < 32 → i' < 1024 → s = 1024*j'+i' → j'=j ∧ i'=i := by
  refine ⟨s / 1024, s % 1024, ?_, ?_, ?_, ?_⟩ <;> omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem coeffs_checked : coeffs = [1,15,84,236,373,360,241,124,45,10,1,0,0,0,0,0] := by
  unfold coeffs blocks
  simp only [List.range_succ, List.range_zero, List.map_append, List.map_nil, List.map_cons,
block_0, block_1, block_2, block_3, block_4, block_5, block_6, block_7, block_8, block_9, block_10, block_11, block_12, block_13, block_14, block_15, block_16, block_17, block_18, block_19, block_20, block_21, block_22, block_23, block_24, block_25, block_26, block_27, block_28, block_29, block_30, block_31]
  decide

-- Ascending coefficient vectors. Multiplication by a+b*z.
def linMul (p : List Int) (a b : Int) : List Int :=
  List.zipWith (· + ·) ((p.map (a * ·)) ++ [0]) (0 :: p.map (b * ·))

def cayley (p : List Int) : List Int :=
  let d := p.length-1
  (List.range p.length).foldl (fun acc i =>
    let t := (List.range i).foldl (fun v _ => linMul v (-1) 1) [p[i]!]
    let t' := (List.range (d-i)).foldl (fun v _ => linMul v 1 1) t
    List.zipWith (· + ·) acc t') (List.replicate p.length 0)

def p : List Int := [1,15,84,236,373,360,241,124,45,10,1]

theorem p_matches_graph : p = (coeffs.take 11).map Int.ofNat ∧ coeffs.drop 11 = [0,0,0,0,0] := by
  rw [coeffs_checked]
  decide

def q0 : List Int := [0,10,-30,-88,232,492,-548,-1400,-120,986,1490]

theorem cayley_checked : cayley p = q0 := by decide

def schur (q : List Int) : List Int :=
  let a := q.getLastD 0
  let b := q.headD 0
  List.zipWith (fun x y => a*x-b*y) q.tail q.reverse.tail

def scale (g : Int) (q : List Int) : List Int := q.map (g * ·)

def strictStep (q q' : List Int) (g : Int) : Prop :=
  q.length = q'.length+1 ∧ 0 < g ∧ (q.headD 0).natAbs < (q.getLastD 0).natAbs ∧
    schur q = scale g q'

def q1 : List Int := [5, -15, -44, 116, 246, -274, -700, -60, 493, 745]

theorem step_1 : strictStep q0 q1 2980 := by unfold strictStep; decide

def q2 : List Int := [-341, -812, 2248, 4616, -5134, -13052, -1112, 9184, 13875]

theorem step_2 : strictStep q1 q2 40 := by unfold strictStep; decide

def q3 : List Int := [-2033689, 7702952, 14899067, -18246236, -44880611, -3665608, 31787777, 48099836]

theorem step_3 : strictStep q2 q3 4 := by unfold strictStep; decide

def q4 : List Int := [156813398319, 255563233364, -349158257341, -791299891216, -52618045035, 556631448380, 832237236857]

theorem step_4 : strictStep q3 q4 2775 := by unfold strictStep; decide

def q5 : List Int := [651779613892037, -1467423344543413, -2777882704006582, 56975227919886, 2199454897508801, 3472092797359127]

theorem step_5 : strictStep q4 q5 192399344 := by unfold strictStep; decide

def q6 : List Int := [-980578253412560673, -1454243061916796516, 301655361265756826, 1290669857721674868, 1746889470530011335]

theorem step_6 : strictStep q5 q6 6657897894856 := by unfold strictStep; decide

def q7 : List Int := [-15298159400751387077, 9873431165112382346, 9944272218701360469, 25082004249866206902]

theorem step_7 : strictStep q6 q7 83330227136619048 := by unfold strictStep; decide

def q8 : List Int := [686548022724599550969, 687738306178054856224, 678474390288085118615]

theorem step_8 : strictStep q7 q8 582296490176670445 := by unfold strictStep; decide

-- A strict reversal is incompatible even with all roots in the CLOSED disk.
theorem terminal_violation : (q8.getLastD 0).natAbs < (q8.headD 0).natAbs := by decide

-- The analytic bridge is explicit: closed-disk root products and the
-- closed-disk Schur reduction lemma are hypotheses, not hidden axioms.
theorem conditional_witness (closedDisk : List Int → Prop)
    (productBound : ∀ q, 1 < q.length → closedDisk q →
      (q.headD 0).natAbs ≤ (q.getLastD 0).natAbs)
    (stepSound : ∀ q q' g, strictStep q q' g → closedDisk q → closedDisk q') :
    ¬ closedDisk (cayley p) := by
  rw [cayley_checked]
  intro h
  have h1 := stepSound _ _ _ step_1 h
  have h2 := stepSound _ _ _ step_2 h1
  have h3 := stepSound _ _ _ step_3 h2
  have h4 := stepSound _ _ _ step_4 h3
  have h5 := stepSound _ _ _ step_5 h4
  have h6 := stepSound _ _ _ step_6 h5
  have h7 := stepSound _ _ _ step_7 h6
  have h8 := stepSound _ _ _ step_8 h7
  exact Nat.not_lt_of_ge (productBound q8 (by decide) h8) terminal_violation

-- Independent arithmetic partition of every connected graph case with m <= 20.
-- Here k is cycle rank and r is the independence number.
theorem lower_partition (n m r k : Nat) (hn : 13 ≤ n) (hm : m ≤ 20)
    (hc : n ≤ m+1) (_hr : r ≤ n) (hk : k+n=m+1) :
    r ≤ 8 ∨ n ≤ r+5 ∨
    (15 ≤ n ∧ n ≤ 21 ∧ 9 ≤ r ∧ r+6 ≤ n ∧
      (k ≤ 2 ∨
       (m ≤ 19 ∧ ((n=15 ∧ (k=3 ∨ k=4 ∨ k=5)) ∨
                   (n=16 ∧ (k=3 ∨ k=4)) ∨ (n=17 ∧ k=3))) ∨
       (m=20 ∧ ((n=15 ∧ k=6 ∧ r=9) ∨ (n=16 ∧ k=5 ∧ (r=9 ∨ r=10)) ∨
                (n=17 ∧ k=4 ∧ (r=9 ∨ r=10 ∨ r=11)) ∨
                (n=18 ∧ k=3 ∧ 9 ≤ r ∧ r ≤ 12))))) := by
  omega

#print axioms graph_valid
#print axioms block_count
#print axioms mask_partition
#print axioms coeffs_checked
#print axioms p_matches_graph
#print axioms cayley_checked
#print axioms conditional_witness
#print axioms terminal_violation
#print axioms lower_partition
#print axioms step_1
#print axioms step_2
#print axioms step_3
#print axioms step_4
#print axioms step_5
#print axioms step_6
#print axioms step_7
#print axioms step_8

end Edge103
