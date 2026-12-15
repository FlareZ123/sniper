import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AnchorlessParent46

/-- Literal substitution of Q=(2,4,1), the directed 3-cycle, by child
out-mask lists (6,4,0), (6,4,0), (24,1,3,6,14). Vertices are ordered by
blocks of sizes 3,3,5. -/
def quotientOutMasks : List Nat := [2, 4, 1]
def child0 : List Nat := [6, 4, 0]
def child1 : List Nat := [6, 4, 0]
def child2 : List Nat := [24, 1, 3, 6, 14]

def childOutMask (b x : Nat) : Nat :=
  if b == 0 then child0.getD x 0
  else if b == 1 then child1.getD x 0
  else child2.getD x 0

def blockOffset (b : Nat) : Nat := if b == 0 then 0 else if b == 1 then 3 else 6
def blockMask (b : Nat) : Nat := if b == 0 then 7 else if b == 1 then 56 else 1984

def crossMask (b : Nat) : Nat :=
  (if Nat.testBit (quotientOutMasks.getD b 0) 0 then blockMask 0 else 0) +
  (if Nat.testBit (quotientOutMasks.getD b 0) 1 then blockMask 1 else 0) +
  (if Nat.testBit (quotientOutMasks.getD b 0) 2 then blockMask 2 else 0)

def blockOf (v : Nat) : Nat := if v < 3 then 0 else if v < 6 then 1 else 2
def localOf (v : Nat) : Nat := if v < 3 then v else if v < 6 then v - 3 else v - 6

def outMaskAt (v : Nat) : Nat :=
  let b := blockOf v
  (childOutMask b (localOf v) * 2^(blockOffset b)) + crossMask b

def outMasks : List Nat := (List.range 11).map outMaskAt

def arc (i j : Nat) : Bool := Nat.testBit (outMasks.getD i 0) j
abbrev State := Nat × Nat × Nat

def mask (s : State) : Nat := 2^s.1 + 2^s.2.1 + 2^s.2.2

def cyclicTriple (s : State) : Bool :=
  let a := s.1; let b := s.2.1; let c := s.2.2
  (arc a b && arc b c && arc c a) || (arc a c && arc c b && arc b a)

def transitiveTriple (s : State) : Bool :=
  let a := s.1; let b := s.2.1; let c := s.2.2
  (arc a b && arc a c && arc b c) ||
  (arc a c && arc a b && arc c b) ||
  (arc b a && arc b c && arc a c) ||
  (arc b c && arc b a && arc c a) ||
  (arc c a && arc c b && arc a b) ||
  (arc c b && arc c a && arc b a)

def candidates : List State := (List.range 11).flatMap (fun i =>
    (List.range (10 - i)).flatMap (fun j =>
      (List.range (9 - i - j)).map (fun k => (i, i+1+j, i+2+j+k))))
def cyclicCandidates : List State := candidates.filter cyclicTriple
def states : List State := candidates.filter (fun s => !cyclicTriple s)
def stateAt (i : Nat) : State := states.getD i (0,0,0)

def slide (s t : State) : Bool :=
  (List.range 11).any (fun x =>
    (List.range 11).any (fun y =>
      Nat.testBit (mask s) x && !(Nat.testBit (mask s) y) && arc x y &&
        (mask t == mask s - 2^x + 2^y)))

def forwardPaths : List (List Nat) := [[0],
[0, 1],
[0, 2],
[0, 3],
[0, 1, 4],
[0, 1, 5],
[0, 1, 6],
[0, 1, 7],
[0, 1, 8],
[0, 9],
[0, 10],
[0, 11],
[0, 9, 12],
[0, 9, 13],
[0, 9, 14],
[0, 9, 15],
[0, 9, 16],
[0, 9, 17],
[0, 9, 18],
[0, 10, 19],
[0, 30, 51, 64, 85, 100, 110, 20],
[0, 30, 51, 64, 85, 100, 110, 21],
[0, 30, 51, 64, 85, 102, 111, 22],
[0, 30, 51, 64, 85, 102, 111, 23],
[0, 30, 51, 64, 85, 100, 110, 24],
[0, 30, 51, 64, 86, 104, 112, 25],
[0, 30, 51, 64, 86, 104, 113, 26],
[0, 30, 51, 64, 86, 104, 112, 27],
[0, 30, 51, 64, 86, 104, 113, 28],
[0, 30, 51, 64, 85, 102, 111, 29],
[0, 30],
[0, 31],
[0, 32],
[0, 30, 33],
[0, 30, 34],
[0, 30, 35],
[0, 30, 36],
[0, 30, 37],
[0, 30, 38],
[0, 30, 39],
[0, 31, 40],
[0, 30, 51, 64, 85, 100, 110, 41],
[0, 30, 51, 64, 85, 100, 110, 42],
[0, 30, 51, 64, 85, 102, 111, 43],
[0, 30, 51, 64, 85, 102, 111, 44],
[0, 30, 51, 64, 85, 100, 110, 45],
[0, 30, 51, 64, 86, 104, 112, 46],
[0, 30, 51, 64, 86, 104, 113, 47],
[0, 30, 51, 64, 86, 104, 112, 48],
[0, 30, 51, 64, 86, 104, 113, 49],
[0, 30, 51, 64, 85, 102, 111, 50],
[0, 30, 51],
[0, 30, 52],
[0, 31, 53],
[0, 30, 51, 64, 85, 100, 110, 54],
[0, 30, 51, 64, 85, 100, 110, 55],
[0, 30, 51, 64, 85, 102, 111, 56],
[0, 30, 51, 64, 85, 102, 111, 57],
[0, 30, 51, 64, 85, 100, 110, 58],
[0, 30, 51, 64, 86, 104, 112, 59],
[0, 30, 51, 64, 86, 104, 113, 60],
[0, 30, 51, 64, 86, 104, 112, 61],
[0, 30, 51, 64, 86, 104, 113, 62],
[0, 30, 51, 64, 85, 102, 111, 63],
[0, 30, 51, 64],
[0, 30, 51, 64, 65],
[0, 30, 51, 64, 66],
[0, 30, 51, 64, 67],
[0, 30, 51, 64, 68],
[0, 30, 51, 64, 69],
[0, 30, 51, 64, 70],
[0, 30, 51, 64, 71],
[0, 30, 51, 64, 72],
[0, 30, 51, 64, 73],
[0, 30, 51, 64, 74],
[0, 30, 51, 64, 70, 75],
[0, 30, 51, 64, 70, 76],
[0, 30, 51, 64, 70, 77],
[0, 30, 51, 64, 70, 78],
[0, 30, 51, 64, 71, 79],
[0, 30, 51, 64, 71, 80],
[0, 30, 51, 64, 71, 81],
[0, 30, 51, 64, 72, 82],
[0, 30, 51, 64, 72, 83],
[0, 30, 51, 64, 73, 84],
[0, 30, 51, 64, 85],
[0, 30, 51, 64, 86],
[0, 30, 51, 64, 87],
[0, 30, 51, 64, 88],
[0, 30, 51, 64, 89],
[0, 30, 51, 64, 85, 90],
[0, 30, 51, 64, 85, 91],
[0, 30, 51, 64, 85, 92],
[0, 30, 51, 64, 85, 93],
[0, 30, 51, 64, 86, 94],
[0, 30, 51, 64, 86, 95],
[0, 30, 51, 64, 86, 96],
[0, 30, 51, 64, 87, 97],
[0, 30, 51, 64, 87, 98],
[0, 30, 51, 64, 88, 99],
[0, 30, 51, 64, 85, 100],
[0, 30, 51, 64, 85, 101],
[0, 30, 51, 64, 85, 102],
[0, 30, 51, 64, 85, 103],
[0, 30, 51, 64, 86, 104],
[0, 30, 51, 64, 86, 105],
[0, 30, 51, 64, 86, 106],
[0, 30, 51, 64, 87, 107],
[0, 30, 51, 64, 87, 108],
[0, 30, 51, 64, 88, 109],
[0, 30, 51, 64, 85, 100, 110],
[0, 30, 51, 64, 85, 102, 111],
[0, 30, 51, 64, 86, 104, 112],
[0, 30, 51, 64, 86, 104, 113],
[0, 30, 51, 64, 86, 105, 114],
[0, 30, 51, 64, 87, 107, 115]]

def backwardPaths : List (List Nat) := [[0],
[1, 4, 0],
[2, 4, 0],
[3, 4, 0],
[4, 0],
[5, 0],
[6, 0],
[7, 0],
[8, 0],
[9, 12, 0],
[10, 12, 0],
[11, 12, 0],
[12, 0],
[13, 0],
[14, 0],
[15, 0],
[16, 0],
[17, 64, 65, 75, 110, 20, 4, 0],
[18, 64, 65, 75, 110, 20, 4, 0],
[19, 64, 65, 75, 110, 20, 4, 0],
[20, 4, 0],
[21, 4, 0],
[22, 4, 0],
[23, 4, 0],
[24, 5, 0],
[25, 5, 0],
[26, 5, 0],
[27, 6, 0],
[28, 6, 0],
[29, 7, 0],
[30, 33, 0],
[31, 33, 0],
[32, 33, 0],
[33, 0],
[34, 0],
[35, 0],
[36, 0],
[37, 0],
[38, 64, 65, 75, 110, 20, 4, 0],
[39, 64, 65, 75, 110, 20, 4, 0],
[40, 64, 65, 75, 110, 20, 4, 0],
[41, 4, 0],
[42, 4, 0],
[43, 4, 0],
[44, 4, 0],
[45, 5, 0],
[46, 5, 0],
[47, 5, 0],
[48, 6, 0],
[49, 6, 0],
[50, 7, 0],
[51, 64, 65, 75, 110, 20, 4, 0],
[52, 64, 65, 75, 110, 20, 4, 0],
[53, 64, 65, 75, 110, 20, 4, 0],
[54, 12, 0],
[55, 12, 0],
[56, 12, 0],
[57, 12, 0],
[58, 13, 0],
[59, 13, 0],
[60, 13, 0],
[61, 14, 0],
[62, 14, 0],
[63, 15, 0],
[64, 65, 75, 110, 20, 4, 0],
[65, 75, 110, 20, 4, 0],
[66, 75, 110, 20, 4, 0],
[67, 76, 110, 20, 4, 0],
[68, 77, 111, 22, 4, 0],
[69, 78, 111, 22, 4, 0],
[70, 75, 110, 20, 4, 0],
[71, 75, 110, 20, 4, 0],
[72, 76, 110, 20, 4, 0],
[73, 77, 111, 22, 4, 0],
[74, 78, 111, 22, 4, 0],
[75, 110, 20, 4, 0],
[76, 110, 20, 4, 0],
[77, 111, 22, 4, 0],
[78, 111, 22, 4, 0],
[79, 110, 20, 4, 0],
[80, 112, 24, 5, 0],
[81, 113, 24, 5, 0],
[82, 112, 24, 5, 0],
[83, 113, 24, 5, 0],
[84, 111, 22, 4, 0],
[85, 90, 110, 20, 4, 0],
[86, 90, 110, 20, 4, 0],
[87, 91, 110, 20, 4, 0],
[88, 92, 111, 22, 4, 0],
[89, 93, 111, 22, 4, 0],
[90, 110, 20, 4, 0],
[91, 110, 20, 4, 0],
[92, 111, 22, 4, 0],
[93, 111, 22, 4, 0],
[94, 110, 20, 4, 0],
[95, 112, 24, 5, 0],
[96, 113, 24, 5, 0],
[97, 112, 24, 5, 0],
[98, 113, 24, 5, 0],
[99, 111, 22, 4, 0],
[100, 110, 20, 4, 0],
[101, 110, 20, 4, 0],
[102, 111, 22, 4, 0],
[103, 111, 22, 4, 0],
[104, 110, 20, 4, 0],
[105, 112, 24, 5, 0],
[106, 113, 24, 5, 0],
[107, 112, 24, 5, 0],
[108, 113, 24, 5, 0],
[109, 111, 22, 4, 0],
[110, 20, 4, 0],
[111, 22, 4, 0],
[112, 24, 5, 0],
[113, 24, 5, 0],
[114, 25, 5, 0],
[115, 27, 6, 0]]

def pathStart : List Nat → Nat
  | [] => 0
  | x :: _ => x

def pathEnd : List Nat → Nat
  | [] => 0
  | [x] => x
  | _ :: xs => pathEnd xs

def inRange (i : Nat) : Bool := decide (i < 116)

def pathOK : List Nat → Bool
  | [] => false
  | [i] => inRange i && !cyclicTriple (stateAt i)
  | i :: j :: xs => inRange i && inRange j &&
      slide (stateAt i) (stateAt j) && pathOK (j :: xs)

theorem literal_outmask_vector : outMasks = [62, 60, 56, 2032, 2016, 1984, 1543, 71, 199, 391, 903] := by decide

theorem exact_candidate_count : candidates.length = 165 := by decide

theorem exact_candidate_nodup : candidates.Nodup := by decide

theorem exact_candidate_order :
    candidates.all (fun s => (s.1 < s.2.1) && (s.2.1 < s.2.2)) = true := by decide

theorem exact_candidate_vertex_bounds :
    candidates.all (fun s => s.1 < 11 && s.2.1 < 11 && s.2.2 < 11) = true := by decide

theorem transitive_iff_not_cyclic :
    candidates.all (fun s => (transitiveTriple s == !cyclicTriple s)) = true := by decide

theorem exact_cyclic_count : cyclicCandidates.length = 49 := by decide

theorem exact_state_count : states.length = 116 := by decide

theorem exact_state_nodup : states.Nodup := by decide

theorem exact_forward_path_count : forwardPaths.length = 116 := by decide

theorem exact_backward_path_count : backwardPaths.length = 116 := by decide

theorem literal_tournament_irreflexive :
    (List.range 11).all (fun i => !(arc i i)) = true := by decide

theorem literal_tournament_complete :
    (List.range 11).all (fun i =>
      (List.range 11).all (fun j =>
        if i == j then !(arc i j) else
          (arc i j || arc j i) && !(arc i j && arc j i))) = true := by decide

theorem exact_forward_paths :
    ∀ i, i < 116 →
      pathOK (forwardPaths.getD i []) = true ∧
      pathStart (forwardPaths.getD i []) = 0 ∧
      pathEnd (forwardPaths.getD i []) = i := by decide

theorem exact_backward_paths :
    ∀ i, i < 116 →
      pathOK (backwardPaths.getD i []) = true ∧
      pathStart (backwardPaths.getD i []) = i ∧
      pathEnd (backwardPaths.getD i []) = 0 := by decide

inductive Reach : Nat → Nat → Prop
  | refl (a : Nat) : Reach a a
  | step {a b c : Nat} : slide (stateAt a) (stateAt b) = true → Reach b c → Reach a c

theorem path_reach : ∀ p, pathOK p = true → Reach (pathStart p) (pathEnd p) := by
  intro p
  induction p with
  | nil => simp [pathOK]
  | cons i xs ih =>
    cases xs with
    | nil => intro _; simp [pathStart, pathEnd]; exact Reach.refl i
    | cons j ys =>
      intro h
      have hh : ((inRange i = true ∧ inRange j = true) ∧
        slide (stateAt i) (stateAt j) = true) ∧ pathOK (j :: ys) = true := by
        simpa [pathOK, Bool.and_eq_true] using h
      have ht := ih hh.2
      simpa [pathStart, pathEnd] using (Reach.step hh.1.2 ht)

theorem reach_trans {a b c : Nat} (h1 : Reach a b) (h2 : Reach b c) : Reach a c := by
  induction h1 with
  | refl _ => exact h2
  | step hab hbc ih => exact Reach.step hab (ih h2)

theorem root_reaches_all : ∀ i, i < 116 → Reach 0 i := by
  intro i hi
  have h := exact_forward_paths i hi
  have r := path_reach (forwardPaths.getD i []) h.1
  rw [h.2.1, h.2.2] at r
  exact r

theorem all_reach_root : ∀ i, i < 116 → Reach i 0 := by
  intro i hi
  have h := exact_backward_paths i hi
  have r := path_reach (backwardPaths.getD i []) h.1
  rw [h.2.1, h.2.2] at r
  exact r

theorem parent_graph_strongly_connected :
    ∀ i j, i < 116 → j < 116 → Reach i j := by
  intro i j hi hj
  exact reach_trans (all_reach_root i hi) (root_reaches_all j hj)

#print axioms literal_outmask_vector
#print axioms exact_candidate_count
#print axioms exact_candidate_nodup
#print axioms exact_candidate_order
#print axioms exact_candidate_vertex_bounds
#print axioms transitive_iff_not_cyclic
#print axioms exact_cyclic_count
#print axioms exact_state_count
#print axioms exact_state_nodup
#print axioms exact_forward_path_count
#print axioms exact_backward_path_count
#print axioms literal_tournament_complete
#print axioms exact_forward_paths
#print axioms exact_backward_paths
#print axioms parent_graph_strongly_connected

end AnchorlessParent46
