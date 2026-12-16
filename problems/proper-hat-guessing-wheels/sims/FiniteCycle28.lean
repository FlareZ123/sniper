import Std

namespace FiniteCycle28
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The nine maximum independent sets of a 9-cycle, labelled by their start. -/
def independentMask (s : Nat) : Nat :=
  (1 <<< s) ||| (1 <<< ((s+2)%9)) ||| (1 <<< ((s+4)%9)) ||| (1 <<< ((s+6)%9))

def palette : List Nat := List.range 9

def choices (z : Nat) (used : List Nat) : List Nat :=
  palette.filter (fun s => !used.contains s && (independentMask s).testBit z)

def enumerate (z : Nat) (used : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (choices z used).flatMap (fun s => (enumerate (z+1) (s::used) n).map (fun l => s::l))

def count9 (m : Nat) : Nat :=
  (if m.testBit 0 then 1 else 0) + (if m.testBit 1 then 1 else 0) +
  (if m.testBit 2 then 1 else 0) + (if m.testBit 3 then 1 else 0) +
  (if m.testBit 4 then 1 else 0) + (if m.testBit 5 then 1 else 0) +
  (if m.testBit 6 then 1 else 0) + (if m.testBit 7 then 1 else 0) +
  (if m.testBit 8 then 1 else 0)

def rowMask (p : List Nat) (x : Nat) : Nat :=
  palette.foldl (fun m z => if x != z && (independentMask (p[z]?.getD 0)).testBit x
                           then m ||| (1 <<< z) else m) 0

def triples : List Nat :=
  [7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 67, 69, 70, 73, 74, 76, 81, 82, 84, 88, 97, 98, 100, 104, 112, 131, 133, 134, 137, 138, 140, 145, 146, 148, 152, 161, 162, 164, 168, 176, 193, 194, 196, 200, 208, 224, 259, 261, 262, 265, 266, 268, 273, 274, 276, 280, 289, 290, 292, 296, 304, 321, 322, 324, 328, 336, 352, 385, 386, 388, 392, 400, 416, 448]

theorem triples_eq : triples = (List.range 512).filter (fun m => count9 m == 3) := by decide +kernel

def exactTransversals (p : List Nat) : List Nat :=
  let rows := palette.map (rowMask p)
  triples.filter (fun m => rows.all (fun r => count9 (r &&& m) == 1))

def covered (ts : List Nat) : Bool :=
  palette.all (fun z => ts.any (fun m => m.testBit z))

def isolated (ts : List Nat) : Bool :=
  ts.any (fun m => ts.all (fun n => n == m || (m &&& n) == 0))

def obstruction (p : List Nat) : Bool :=
  let ts := exactTransversals p
  !covered ts || isolated ts

/-- Every diagonal-containing assignment of distinct cyclic maximum independent
    sets occurs in the explicit finite enumeration. -/
theorem enumerate_complete (z : Nat) (used l : List Nat)
    (hn : l.Nodup)
    (hu : ∀ s ∈ l, s ∉ used)
    (hp : ∀ i (hi : i < l.length), l[i] < 9 ∧ (independentMask l[i]).testBit (z+i) = true) :
    l ∈ enumerate z used l.length := by
  induction l generalizing z used with
  | nil => simp [enumerate]
  | cons s l ih =>
    have h0 := hp 0 (by simp)
    simp only [List.getElem_cons_zero, Nat.add_zero] at h0
    have hsu : s ∉ used := hu s (by simp)
    have hchoice : s ∈ choices z used := by
      simp [choices, palette, hsu, h0.1, h0.2]
    have hnd := List.nodup_cons.mp hn
    have ht : ∀ a ∈ l, a ∉ s::used := by
      intro a ha
      simp only [List.mem_cons, not_or]
      constructor
      · intro he; subst a; exact hnd.1 ha
      · exact hu a (by simp [ha])
    have hh : ∀ i (hi : i < l.length), l[i] < 9 ∧ (independentMask l[i]).testBit (z+1+i) = true := by
      intro i hi
      have he := hp (i+1) (by simp; omega)
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using he
    have hm := ih (z+1) (s::used) hnd.2 ht hh
    simp only [List.length_cons, enumerate, List.mem_flatMap, List.mem_map]
    exact ⟨s,hchoice,l,hm,rfl⟩


def branch (z : Nat) (used pre : List Nat) (n : Nat) : Bool :=
  (enumerate z used n).all (fun l => obstruction (pre++l))

theorem branch_succ (z : Nat) (used pre : List Nat) (n : Nat) :
  branch z used pre (n+1) = (choices z used).all (fun s => branch (z+1) (s::used) (pre++[s]) n) := by
  simp [branch, enumerate, List.all_flatMap, List.all_map, Function.comp_def, List.append_assoc]
theorem branch_0_1_2_3 : branch 4 [3, 2, 1, 0] [0, 1, 2, 3] 5 = true := by decide +kernel

theorem branch_0_1_2_6 : branch 4 [6, 2, 1, 0] [0, 1, 2, 6] 5 = true := by decide +kernel

theorem branch_0_1_2_8 : branch 4 [8, 2, 1, 0] [0, 1, 2, 8] 5 = true := by decide +kernel

theorem branch_0_1_2 : branch 3 [2, 1, 0] [0, 1, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 2, 1, 0] [0, 1, 2, 3] 5 && (branch 4 [6, 2, 1, 0] [0, 1, 2, 6] 5 && (branch 4 [8, 2, 1, 0] [0, 1, 2, 8] 5 && true))) = true
  simp only [branch_0_1_2_3, branch_0_1_2_6, branch_0_1_2_8, Bool.true_and]

theorem branch_0_1_5_3 : branch 4 [3, 5, 1, 0] [0, 1, 5, 3] 5 = true := by decide +kernel

theorem branch_0_1_5_6 : branch 4 [6, 5, 1, 0] [0, 1, 5, 6] 5 = true := by decide +kernel

theorem branch_0_1_5_8 : branch 4 [8, 5, 1, 0] [0, 1, 5, 8] 5 = true := by decide +kernel

theorem branch_0_1_5 : branch 3 [5, 1, 0] [0, 1, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 5, 1, 0] [0, 1, 5, 3] 5 && (branch 4 [6, 5, 1, 0] [0, 1, 5, 6] 5 && (branch 4 [8, 5, 1, 0] [0, 1, 5, 8] 5 && true))) = true
  simp only [branch_0_1_5_3, branch_0_1_5_6, branch_0_1_5_8, Bool.true_and]

theorem branch_0_1_7_3 : branch 4 [3, 7, 1, 0] [0, 1, 7, 3] 5 = true := by decide +kernel

theorem branch_0_1_7_6 : branch 4 [6, 7, 1, 0] [0, 1, 7, 6] 5 = true := by decide +kernel

theorem branch_0_1_7_8 : branch 4 [8, 7, 1, 0] [0, 1, 7, 8] 5 = true := by decide +kernel

theorem branch_0_1_7 : branch 3 [7, 1, 0] [0, 1, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 7, 1, 0] [0, 1, 7, 3] 5 && (branch 4 [6, 7, 1, 0] [0, 1, 7, 6] 5 && (branch 4 [8, 7, 1, 0] [0, 1, 7, 8] 5 && true))) = true
  simp only [branch_0_1_7_3, branch_0_1_7_6, branch_0_1_7_8, Bool.true_and]

theorem branch_0_1 : branch 2 [1, 0] [0, 1] 7 = true := by
  rw [branch_succ]
  change (branch 3 [2, 1, 0] [0, 1, 2] 6 && (branch 3 [5, 1, 0] [0, 1, 5] 6 && (branch 3 [7, 1, 0] [0, 1, 7] 6 && true))) = true
  simp only [branch_0_1_2, branch_0_1_5, branch_0_1_7, Bool.true_and]

theorem branch_0_4_2_1 : branch 4 [1, 2, 4, 0] [0, 4, 2, 1] 5 = true := by decide +kernel

theorem branch_0_4_2_3 : branch 4 [3, 2, 4, 0] [0, 4, 2, 3] 5 = true := by decide +kernel

theorem branch_0_4_2_6 : branch 4 [6, 2, 4, 0] [0, 4, 2, 6] 5 = true := by decide +kernel

theorem branch_0_4_2_8 : branch 4 [8, 2, 4, 0] [0, 4, 2, 8] 5 = true := by decide +kernel

theorem branch_0_4_2 : branch 3 [2, 4, 0] [0, 4, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 4, 0] [0, 4, 2, 1] 5 && (branch 4 [3, 2, 4, 0] [0, 4, 2, 3] 5 && (branch 4 [6, 2, 4, 0] [0, 4, 2, 6] 5 && (branch 4 [8, 2, 4, 0] [0, 4, 2, 8] 5 && true)))) = true
  simp only [branch_0_4_2_1, branch_0_4_2_3, branch_0_4_2_6, branch_0_4_2_8, Bool.true_and]

theorem branch_0_4_5_1 : branch 4 [1, 5, 4, 0] [0, 4, 5, 1] 5 = true := by decide +kernel

theorem branch_0_4_5_3 : branch 4 [3, 5, 4, 0] [0, 4, 5, 3] 5 = true := by decide +kernel

theorem branch_0_4_5_6 : branch 4 [6, 5, 4, 0] [0, 4, 5, 6] 5 = true := by decide +kernel

theorem branch_0_4_5_8 : branch 4 [8, 5, 4, 0] [0, 4, 5, 8] 5 = true := by decide +kernel

theorem branch_0_4_5 : branch 3 [5, 4, 0] [0, 4, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 4, 0] [0, 4, 5, 1] 5 && (branch 4 [3, 5, 4, 0] [0, 4, 5, 3] 5 && (branch 4 [6, 5, 4, 0] [0, 4, 5, 6] 5 && (branch 4 [8, 5, 4, 0] [0, 4, 5, 8] 5 && true)))) = true
  simp only [branch_0_4_5_1, branch_0_4_5_3, branch_0_4_5_6, branch_0_4_5_8, Bool.true_and]

theorem branch_0_4_7_1 : branch 4 [1, 7, 4, 0] [0, 4, 7, 1] 5 = true := by decide +kernel

theorem branch_0_4_7_3 : branch 4 [3, 7, 4, 0] [0, 4, 7, 3] 5 = true := by decide +kernel

theorem branch_0_4_7_6 : branch 4 [6, 7, 4, 0] [0, 4, 7, 6] 5 = true := by decide +kernel

theorem branch_0_4_7_8 : branch 4 [8, 7, 4, 0] [0, 4, 7, 8] 5 = true := by decide +kernel

theorem branch_0_4_7 : branch 3 [7, 4, 0] [0, 4, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 4, 0] [0, 4, 7, 1] 5 && (branch 4 [3, 7, 4, 0] [0, 4, 7, 3] 5 && (branch 4 [6, 7, 4, 0] [0, 4, 7, 6] 5 && (branch 4 [8, 7, 4, 0] [0, 4, 7, 8] 5 && true)))) = true
  simp only [branch_0_4_7_1, branch_0_4_7_3, branch_0_4_7_6, branch_0_4_7_8, Bool.true_and]

theorem branch_0_4 : branch 2 [4, 0] [0, 4] 7 = true := by
  rw [branch_succ]
  change (branch 3 [2, 4, 0] [0, 4, 2] 6 && (branch 3 [5, 4, 0] [0, 4, 5] 6 && (branch 3 [7, 4, 0] [0, 4, 7] 6 && true))) = true
  simp only [branch_0_4_2, branch_0_4_5, branch_0_4_7, Bool.true_and]

theorem branch_0_6_2_1 : branch 4 [1, 2, 6, 0] [0, 6, 2, 1] 5 = true := by decide +kernel

theorem branch_0_6_2_3 : branch 4 [3, 2, 6, 0] [0, 6, 2, 3] 5 = true := by decide +kernel

theorem branch_0_6_2_8 : branch 4 [8, 2, 6, 0] [0, 6, 2, 8] 5 = true := by decide +kernel

theorem branch_0_6_2 : branch 3 [2, 6, 0] [0, 6, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 6, 0] [0, 6, 2, 1] 5 && (branch 4 [3, 2, 6, 0] [0, 6, 2, 3] 5 && (branch 4 [8, 2, 6, 0] [0, 6, 2, 8] 5 && true))) = true
  simp only [branch_0_6_2_1, branch_0_6_2_3, branch_0_6_2_8, Bool.true_and]

theorem branch_0_6_5_1 : branch 4 [1, 5, 6, 0] [0, 6, 5, 1] 5 = true := by decide +kernel

theorem branch_0_6_5_3 : branch 4 [3, 5, 6, 0] [0, 6, 5, 3] 5 = true := by decide +kernel

theorem branch_0_6_5_8 : branch 4 [8, 5, 6, 0] [0, 6, 5, 8] 5 = true := by decide +kernel

theorem branch_0_6_5 : branch 3 [5, 6, 0] [0, 6, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 6, 0] [0, 6, 5, 1] 5 && (branch 4 [3, 5, 6, 0] [0, 6, 5, 3] 5 && (branch 4 [8, 5, 6, 0] [0, 6, 5, 8] 5 && true))) = true
  simp only [branch_0_6_5_1, branch_0_6_5_3, branch_0_6_5_8, Bool.true_and]

theorem branch_0_6_7_1 : branch 4 [1, 7, 6, 0] [0, 6, 7, 1] 5 = true := by decide +kernel

theorem branch_0_6_7_3 : branch 4 [3, 7, 6, 0] [0, 6, 7, 3] 5 = true := by decide +kernel

theorem branch_0_6_7_8 : branch 4 [8, 7, 6, 0] [0, 6, 7, 8] 5 = true := by decide +kernel

theorem branch_0_6_7 : branch 3 [7, 6, 0] [0, 6, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 6, 0] [0, 6, 7, 1] 5 && (branch 4 [3, 7, 6, 0] [0, 6, 7, 3] 5 && (branch 4 [8, 7, 6, 0] [0, 6, 7, 8] 5 && true))) = true
  simp only [branch_0_6_7_1, branch_0_6_7_3, branch_0_6_7_8, Bool.true_and]

theorem branch_0_6 : branch 2 [6, 0] [0, 6] 7 = true := by
  rw [branch_succ]
  change (branch 3 [2, 6, 0] [0, 6, 2] 6 && (branch 3 [5, 6, 0] [0, 6, 5] 6 && (branch 3 [7, 6, 0] [0, 6, 7] 6 && true))) = true
  simp only [branch_0_6_2, branch_0_6_5, branch_0_6_7, Bool.true_and]

theorem branch_0_8_2_1 : branch 4 [1, 2, 8, 0] [0, 8, 2, 1] 5 = true := by decide +kernel

theorem branch_0_8_2_3 : branch 4 [3, 2, 8, 0] [0, 8, 2, 3] 5 = true := by decide +kernel

theorem branch_0_8_2_6 : branch 4 [6, 2, 8, 0] [0, 8, 2, 6] 5 = true := by decide +kernel

theorem branch_0_8_2 : branch 3 [2, 8, 0] [0, 8, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 8, 0] [0, 8, 2, 1] 5 && (branch 4 [3, 2, 8, 0] [0, 8, 2, 3] 5 && (branch 4 [6, 2, 8, 0] [0, 8, 2, 6] 5 && true))) = true
  simp only [branch_0_8_2_1, branch_0_8_2_3, branch_0_8_2_6, Bool.true_and]

theorem branch_0_8_5_1 : branch 4 [1, 5, 8, 0] [0, 8, 5, 1] 5 = true := by decide +kernel

theorem branch_0_8_5_3 : branch 4 [3, 5, 8, 0] [0, 8, 5, 3] 5 = true := by decide +kernel

theorem branch_0_8_5_6 : branch 4 [6, 5, 8, 0] [0, 8, 5, 6] 5 = true := by decide +kernel

theorem branch_0_8_5 : branch 3 [5, 8, 0] [0, 8, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 8, 0] [0, 8, 5, 1] 5 && (branch 4 [3, 5, 8, 0] [0, 8, 5, 3] 5 && (branch 4 [6, 5, 8, 0] [0, 8, 5, 6] 5 && true))) = true
  simp only [branch_0_8_5_1, branch_0_8_5_3, branch_0_8_5_6, Bool.true_and]

theorem branch_0_8_7_1 : branch 4 [1, 7, 8, 0] [0, 8, 7, 1] 5 = true := by decide +kernel

theorem branch_0_8_7_3 : branch 4 [3, 7, 8, 0] [0, 8, 7, 3] 5 = true := by decide +kernel

theorem branch_0_8_7_6 : branch 4 [6, 7, 8, 0] [0, 8, 7, 6] 5 = true := by decide +kernel

theorem branch_0_8_7 : branch 3 [7, 8, 0] [0, 8, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 8, 0] [0, 8, 7, 1] 5 && (branch 4 [3, 7, 8, 0] [0, 8, 7, 3] 5 && (branch 4 [6, 7, 8, 0] [0, 8, 7, 6] 5 && true))) = true
  simp only [branch_0_8_7_1, branch_0_8_7_3, branch_0_8_7_6, Bool.true_and]

theorem branch_0_8 : branch 2 [8, 0] [0, 8] 7 = true := by
  rw [branch_succ]
  change (branch 3 [2, 8, 0] [0, 8, 2] 6 && (branch 3 [5, 8, 0] [0, 8, 5] 6 && (branch 3 [7, 8, 0] [0, 8, 7] 6 && true))) = true
  simp only [branch_0_8_2, branch_0_8_5, branch_0_8_7, Bool.true_and]

theorem branch_0 : branch 1 [0] [0] 8 = true := by
  rw [branch_succ]
  change (branch 2 [1, 0] [0, 1] 7 && (branch 2 [4, 0] [0, 4] 7 && (branch 2 [6, 0] [0, 6] 7 && (branch 2 [8, 0] [0, 8] 7 && true)))) = true
  simp only [branch_0_1, branch_0_4, branch_0_6, branch_0_8, Bool.true_and]

theorem branch_3_1_0_6 : branch 4 [6, 0, 1, 3] [3, 1, 0, 6] 5 = true := by decide +kernel

theorem branch_3_1_0_8 : branch 4 [8, 0, 1, 3] [3, 1, 0, 8] 5 = true := by decide +kernel

theorem branch_3_1_0 : branch 3 [0, 1, 3] [3, 1, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [6, 0, 1, 3] [3, 1, 0, 6] 5 && (branch 4 [8, 0, 1, 3] [3, 1, 0, 8] 5 && true)) = true
  simp only [branch_3_1_0_6, branch_3_1_0_8, Bool.true_and]

theorem branch_3_1_2_6 : branch 4 [6, 2, 1, 3] [3, 1, 2, 6] 5 = true := by decide +kernel

theorem branch_3_1_2_8 : branch 4 [8, 2, 1, 3] [3, 1, 2, 8] 5 = true := by decide +kernel

theorem branch_3_1_2 : branch 3 [2, 1, 3] [3, 1, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [6, 2, 1, 3] [3, 1, 2, 6] 5 && (branch 4 [8, 2, 1, 3] [3, 1, 2, 8] 5 && true)) = true
  simp only [branch_3_1_2_6, branch_3_1_2_8, Bool.true_and]

theorem branch_3_1_5_6 : branch 4 [6, 5, 1, 3] [3, 1, 5, 6] 5 = true := by decide +kernel

theorem branch_3_1_5_8 : branch 4 [8, 5, 1, 3] [3, 1, 5, 8] 5 = true := by decide +kernel

theorem branch_3_1_5 : branch 3 [5, 1, 3] [3, 1, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [6, 5, 1, 3] [3, 1, 5, 6] 5 && (branch 4 [8, 5, 1, 3] [3, 1, 5, 8] 5 && true)) = true
  simp only [branch_3_1_5_6, branch_3_1_5_8, Bool.true_and]

theorem branch_3_1_7_6 : branch 4 [6, 7, 1, 3] [3, 1, 7, 6] 5 = true := by decide +kernel

theorem branch_3_1_7_8 : branch 4 [8, 7, 1, 3] [3, 1, 7, 8] 5 = true := by decide +kernel

theorem branch_3_1_7 : branch 3 [7, 1, 3] [3, 1, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [6, 7, 1, 3] [3, 1, 7, 6] 5 && (branch 4 [8, 7, 1, 3] [3, 1, 7, 8] 5 && true)) = true
  simp only [branch_3_1_7_6, branch_3_1_7_8, Bool.true_and]

theorem branch_3_1 : branch 2 [1, 3] [3, 1] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 1, 3] [3, 1, 0] 6 && (branch 3 [2, 1, 3] [3, 1, 2] 6 && (branch 3 [5, 1, 3] [3, 1, 5] 6 && (branch 3 [7, 1, 3] [3, 1, 7] 6 && true)))) = true
  simp only [branch_3_1_0, branch_3_1_2, branch_3_1_5, branch_3_1_7, Bool.true_and]

theorem branch_3_4_0_1 : branch 4 [1, 0, 4, 3] [3, 4, 0, 1] 5 = true := by decide +kernel

theorem branch_3_4_0_6 : branch 4 [6, 0, 4, 3] [3, 4, 0, 6] 5 = true := by decide +kernel

theorem branch_3_4_0_8 : branch 4 [8, 0, 4, 3] [3, 4, 0, 8] 5 = true := by decide +kernel

theorem branch_3_4_0 : branch 3 [0, 4, 3] [3, 4, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 4, 3] [3, 4, 0, 1] 5 && (branch 4 [6, 0, 4, 3] [3, 4, 0, 6] 5 && (branch 4 [8, 0, 4, 3] [3, 4, 0, 8] 5 && true))) = true
  simp only [branch_3_4_0_1, branch_3_4_0_6, branch_3_4_0_8, Bool.true_and]

theorem branch_3_4_2_1 : branch 4 [1, 2, 4, 3] [3, 4, 2, 1] 5 = true := by decide +kernel

theorem branch_3_4_2_6 : branch 4 [6, 2, 4, 3] [3, 4, 2, 6] 5 = true := by decide +kernel

theorem branch_3_4_2_8 : branch 4 [8, 2, 4, 3] [3, 4, 2, 8] 5 = true := by decide +kernel

theorem branch_3_4_2 : branch 3 [2, 4, 3] [3, 4, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 4, 3] [3, 4, 2, 1] 5 && (branch 4 [6, 2, 4, 3] [3, 4, 2, 6] 5 && (branch 4 [8, 2, 4, 3] [3, 4, 2, 8] 5 && true))) = true
  simp only [branch_3_4_2_1, branch_3_4_2_6, branch_3_4_2_8, Bool.true_and]

theorem branch_3_4_5_1 : branch 4 [1, 5, 4, 3] [3, 4, 5, 1] 5 = true := by decide +kernel

theorem branch_3_4_5_6 : branch 4 [6, 5, 4, 3] [3, 4, 5, 6] 5 = true := by decide +kernel

theorem branch_3_4_5_8 : branch 4 [8, 5, 4, 3] [3, 4, 5, 8] 5 = true := by decide +kernel

theorem branch_3_4_5 : branch 3 [5, 4, 3] [3, 4, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 4, 3] [3, 4, 5, 1] 5 && (branch 4 [6, 5, 4, 3] [3, 4, 5, 6] 5 && (branch 4 [8, 5, 4, 3] [3, 4, 5, 8] 5 && true))) = true
  simp only [branch_3_4_5_1, branch_3_4_5_6, branch_3_4_5_8, Bool.true_and]

theorem branch_3_4_7_1 : branch 4 [1, 7, 4, 3] [3, 4, 7, 1] 5 = true := by decide +kernel

theorem branch_3_4_7_6 : branch 4 [6, 7, 4, 3] [3, 4, 7, 6] 5 = true := by decide +kernel

theorem branch_3_4_7_8 : branch 4 [8, 7, 4, 3] [3, 4, 7, 8] 5 = true := by decide +kernel

theorem branch_3_4_7 : branch 3 [7, 4, 3] [3, 4, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 4, 3] [3, 4, 7, 1] 5 && (branch 4 [6, 7, 4, 3] [3, 4, 7, 6] 5 && (branch 4 [8, 7, 4, 3] [3, 4, 7, 8] 5 && true))) = true
  simp only [branch_3_4_7_1, branch_3_4_7_6, branch_3_4_7_8, Bool.true_and]

theorem branch_3_4 : branch 2 [4, 3] [3, 4] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 4, 3] [3, 4, 0] 6 && (branch 3 [2, 4, 3] [3, 4, 2] 6 && (branch 3 [5, 4, 3] [3, 4, 5] 6 && (branch 3 [7, 4, 3] [3, 4, 7] 6 && true)))) = true
  simp only [branch_3_4_0, branch_3_4_2, branch_3_4_5, branch_3_4_7, Bool.true_and]

theorem branch_3_6_0_1 : branch 4 [1, 0, 6, 3] [3, 6, 0, 1] 5 = true := by decide +kernel

theorem branch_3_6_0_8 : branch 4 [8, 0, 6, 3] [3, 6, 0, 8] 5 = true := by decide +kernel

theorem branch_3_6_0 : branch 3 [0, 6, 3] [3, 6, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 6, 3] [3, 6, 0, 1] 5 && (branch 4 [8, 0, 6, 3] [3, 6, 0, 8] 5 && true)) = true
  simp only [branch_3_6_0_1, branch_3_6_0_8, Bool.true_and]

theorem branch_3_6_2_1 : branch 4 [1, 2, 6, 3] [3, 6, 2, 1] 5 = true := by decide +kernel

theorem branch_3_6_2_8 : branch 4 [8, 2, 6, 3] [3, 6, 2, 8] 5 = true := by decide +kernel

theorem branch_3_6_2 : branch 3 [2, 6, 3] [3, 6, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 6, 3] [3, 6, 2, 1] 5 && (branch 4 [8, 2, 6, 3] [3, 6, 2, 8] 5 && true)) = true
  simp only [branch_3_6_2_1, branch_3_6_2_8, Bool.true_and]

theorem branch_3_6_5_1 : branch 4 [1, 5, 6, 3] [3, 6, 5, 1] 5 = true := by decide +kernel

theorem branch_3_6_5_8 : branch 4 [8, 5, 6, 3] [3, 6, 5, 8] 5 = true := by decide +kernel

theorem branch_3_6_5 : branch 3 [5, 6, 3] [3, 6, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 6, 3] [3, 6, 5, 1] 5 && (branch 4 [8, 5, 6, 3] [3, 6, 5, 8] 5 && true)) = true
  simp only [branch_3_6_5_1, branch_3_6_5_8, Bool.true_and]

theorem branch_3_6_7_1 : branch 4 [1, 7, 6, 3] [3, 6, 7, 1] 5 = true := by decide +kernel

theorem branch_3_6_7_8 : branch 4 [8, 7, 6, 3] [3, 6, 7, 8] 5 = true := by decide +kernel

theorem branch_3_6_7 : branch 3 [7, 6, 3] [3, 6, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 6, 3] [3, 6, 7, 1] 5 && (branch 4 [8, 7, 6, 3] [3, 6, 7, 8] 5 && true)) = true
  simp only [branch_3_6_7_1, branch_3_6_7_8, Bool.true_and]

theorem branch_3_6 : branch 2 [6, 3] [3, 6] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 6, 3] [3, 6, 0] 6 && (branch 3 [2, 6, 3] [3, 6, 2] 6 && (branch 3 [5, 6, 3] [3, 6, 5] 6 && (branch 3 [7, 6, 3] [3, 6, 7] 6 && true)))) = true
  simp only [branch_3_6_0, branch_3_6_2, branch_3_6_5, branch_3_6_7, Bool.true_and]

theorem branch_3_8_0_1 : branch 4 [1, 0, 8, 3] [3, 8, 0, 1] 5 = true := by decide +kernel

theorem branch_3_8_0_6 : branch 4 [6, 0, 8, 3] [3, 8, 0, 6] 5 = true := by decide +kernel

theorem branch_3_8_0 : branch 3 [0, 8, 3] [3, 8, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 8, 3] [3, 8, 0, 1] 5 && (branch 4 [6, 0, 8, 3] [3, 8, 0, 6] 5 && true)) = true
  simp only [branch_3_8_0_1, branch_3_8_0_6, Bool.true_and]

theorem branch_3_8_2_1 : branch 4 [1, 2, 8, 3] [3, 8, 2, 1] 5 = true := by decide +kernel

theorem branch_3_8_2_6 : branch 4 [6, 2, 8, 3] [3, 8, 2, 6] 5 = true := by decide +kernel

theorem branch_3_8_2 : branch 3 [2, 8, 3] [3, 8, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 8, 3] [3, 8, 2, 1] 5 && (branch 4 [6, 2, 8, 3] [3, 8, 2, 6] 5 && true)) = true
  simp only [branch_3_8_2_1, branch_3_8_2_6, Bool.true_and]

theorem branch_3_8_5_1 : branch 4 [1, 5, 8, 3] [3, 8, 5, 1] 5 = true := by decide +kernel

theorem branch_3_8_5_6 : branch 4 [6, 5, 8, 3] [3, 8, 5, 6] 5 = true := by decide +kernel

theorem branch_3_8_5 : branch 3 [5, 8, 3] [3, 8, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 8, 3] [3, 8, 5, 1] 5 && (branch 4 [6, 5, 8, 3] [3, 8, 5, 6] 5 && true)) = true
  simp only [branch_3_8_5_1, branch_3_8_5_6, Bool.true_and]

theorem branch_3_8_7_1 : branch 4 [1, 7, 8, 3] [3, 8, 7, 1] 5 = true := by decide +kernel

theorem branch_3_8_7_6 : branch 4 [6, 7, 8, 3] [3, 8, 7, 6] 5 = true := by decide +kernel

theorem branch_3_8_7 : branch 3 [7, 8, 3] [3, 8, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 8, 3] [3, 8, 7, 1] 5 && (branch 4 [6, 7, 8, 3] [3, 8, 7, 6] 5 && true)) = true
  simp only [branch_3_8_7_1, branch_3_8_7_6, Bool.true_and]

theorem branch_3_8 : branch 2 [8, 3] [3, 8] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 8, 3] [3, 8, 0] 6 && (branch 3 [2, 8, 3] [3, 8, 2] 6 && (branch 3 [5, 8, 3] [3, 8, 5] 6 && (branch 3 [7, 8, 3] [3, 8, 7] 6 && true)))) = true
  simp only [branch_3_8_0, branch_3_8_2, branch_3_8_5, branch_3_8_7, Bool.true_and]

theorem branch_3 : branch 1 [3] [3] 8 = true := by
  rw [branch_succ]
  change (branch 2 [1, 3] [3, 1] 7 && (branch 2 [4, 3] [3, 4] 7 && (branch 2 [6, 3] [3, 6] 7 && (branch 2 [8, 3] [3, 8] 7 && true)))) = true
  simp only [branch_3_1, branch_3_4, branch_3_6, branch_3_8, Bool.true_and]

theorem branch_5_1_0_3 : branch 4 [3, 0, 1, 5] [5, 1, 0, 3] 5 = true := by decide +kernel

theorem branch_5_1_0_6 : branch 4 [6, 0, 1, 5] [5, 1, 0, 6] 5 = true := by decide +kernel

theorem branch_5_1_0_8 : branch 4 [8, 0, 1, 5] [5, 1, 0, 8] 5 = true := by decide +kernel

theorem branch_5_1_0 : branch 3 [0, 1, 5] [5, 1, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 0, 1, 5] [5, 1, 0, 3] 5 && (branch 4 [6, 0, 1, 5] [5, 1, 0, 6] 5 && (branch 4 [8, 0, 1, 5] [5, 1, 0, 8] 5 && true))) = true
  simp only [branch_5_1_0_3, branch_5_1_0_6, branch_5_1_0_8, Bool.true_and]

theorem branch_5_1_2_3 : branch 4 [3, 2, 1, 5] [5, 1, 2, 3] 5 = true := by decide +kernel

theorem branch_5_1_2_6 : branch 4 [6, 2, 1, 5] [5, 1, 2, 6] 5 = true := by decide +kernel

theorem branch_5_1_2_8 : branch 4 [8, 2, 1, 5] [5, 1, 2, 8] 5 = true := by decide +kernel

theorem branch_5_1_2 : branch 3 [2, 1, 5] [5, 1, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 2, 1, 5] [5, 1, 2, 3] 5 && (branch 4 [6, 2, 1, 5] [5, 1, 2, 6] 5 && (branch 4 [8, 2, 1, 5] [5, 1, 2, 8] 5 && true))) = true
  simp only [branch_5_1_2_3, branch_5_1_2_6, branch_5_1_2_8, Bool.true_and]

theorem branch_5_1_7_3 : branch 4 [3, 7, 1, 5] [5, 1, 7, 3] 5 = true := by decide +kernel

theorem branch_5_1_7_6 : branch 4 [6, 7, 1, 5] [5, 1, 7, 6] 5 = true := by decide +kernel

theorem branch_5_1_7_8 : branch 4 [8, 7, 1, 5] [5, 1, 7, 8] 5 = true := by decide +kernel

theorem branch_5_1_7 : branch 3 [7, 1, 5] [5, 1, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 7, 1, 5] [5, 1, 7, 3] 5 && (branch 4 [6, 7, 1, 5] [5, 1, 7, 6] 5 && (branch 4 [8, 7, 1, 5] [5, 1, 7, 8] 5 && true))) = true
  simp only [branch_5_1_7_3, branch_5_1_7_6, branch_5_1_7_8, Bool.true_and]

theorem branch_5_1 : branch 2 [1, 5] [5, 1] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 1, 5] [5, 1, 0] 6 && (branch 3 [2, 1, 5] [5, 1, 2] 6 && (branch 3 [7, 1, 5] [5, 1, 7] 6 && true))) = true
  simp only [branch_5_1_0, branch_5_1_2, branch_5_1_7, Bool.true_and]

theorem branch_5_4_0_1 : branch 4 [1, 0, 4, 5] [5, 4, 0, 1] 5 = true := by decide +kernel

theorem branch_5_4_0_3 : branch 4 [3, 0, 4, 5] [5, 4, 0, 3] 5 = true := by decide +kernel

theorem branch_5_4_0_6 : branch 4 [6, 0, 4, 5] [5, 4, 0, 6] 5 = true := by decide +kernel

theorem branch_5_4_0_8 : branch 4 [8, 0, 4, 5] [5, 4, 0, 8] 5 = true := by decide +kernel

theorem branch_5_4_0 : branch 3 [0, 4, 5] [5, 4, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 4, 5] [5, 4, 0, 1] 5 && (branch 4 [3, 0, 4, 5] [5, 4, 0, 3] 5 && (branch 4 [6, 0, 4, 5] [5, 4, 0, 6] 5 && (branch 4 [8, 0, 4, 5] [5, 4, 0, 8] 5 && true)))) = true
  simp only [branch_5_4_0_1, branch_5_4_0_3, branch_5_4_0_6, branch_5_4_0_8, Bool.true_and]

theorem branch_5_4_2_1 : branch 4 [1, 2, 4, 5] [5, 4, 2, 1] 5 = true := by decide +kernel

theorem branch_5_4_2_3 : branch 4 [3, 2, 4, 5] [5, 4, 2, 3] 5 = true := by decide +kernel

theorem branch_5_4_2_6 : branch 4 [6, 2, 4, 5] [5, 4, 2, 6] 5 = true := by decide +kernel

theorem branch_5_4_2_8 : branch 4 [8, 2, 4, 5] [5, 4, 2, 8] 5 = true := by decide +kernel

theorem branch_5_4_2 : branch 3 [2, 4, 5] [5, 4, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 4, 5] [5, 4, 2, 1] 5 && (branch 4 [3, 2, 4, 5] [5, 4, 2, 3] 5 && (branch 4 [6, 2, 4, 5] [5, 4, 2, 6] 5 && (branch 4 [8, 2, 4, 5] [5, 4, 2, 8] 5 && true)))) = true
  simp only [branch_5_4_2_1, branch_5_4_2_3, branch_5_4_2_6, branch_5_4_2_8, Bool.true_and]

theorem branch_5_4_7_1 : branch 4 [1, 7, 4, 5] [5, 4, 7, 1] 5 = true := by decide +kernel

theorem branch_5_4_7_3 : branch 4 [3, 7, 4, 5] [5, 4, 7, 3] 5 = true := by decide +kernel

theorem branch_5_4_7_6 : branch 4 [6, 7, 4, 5] [5, 4, 7, 6] 5 = true := by decide +kernel

theorem branch_5_4_7_8 : branch 4 [8, 7, 4, 5] [5, 4, 7, 8] 5 = true := by decide +kernel

theorem branch_5_4_7 : branch 3 [7, 4, 5] [5, 4, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 4, 5] [5, 4, 7, 1] 5 && (branch 4 [3, 7, 4, 5] [5, 4, 7, 3] 5 && (branch 4 [6, 7, 4, 5] [5, 4, 7, 6] 5 && (branch 4 [8, 7, 4, 5] [5, 4, 7, 8] 5 && true)))) = true
  simp only [branch_5_4_7_1, branch_5_4_7_3, branch_5_4_7_6, branch_5_4_7_8, Bool.true_and]

theorem branch_5_4 : branch 2 [4, 5] [5, 4] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 4, 5] [5, 4, 0] 6 && (branch 3 [2, 4, 5] [5, 4, 2] 6 && (branch 3 [7, 4, 5] [5, 4, 7] 6 && true))) = true
  simp only [branch_5_4_0, branch_5_4_2, branch_5_4_7, Bool.true_and]

theorem branch_5_6_0_1 : branch 4 [1, 0, 6, 5] [5, 6, 0, 1] 5 = true := by decide +kernel

theorem branch_5_6_0_3 : branch 4 [3, 0, 6, 5] [5, 6, 0, 3] 5 = true := by decide +kernel

theorem branch_5_6_0_8 : branch 4 [8, 0, 6, 5] [5, 6, 0, 8] 5 = true := by decide +kernel

theorem branch_5_6_0 : branch 3 [0, 6, 5] [5, 6, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 6, 5] [5, 6, 0, 1] 5 && (branch 4 [3, 0, 6, 5] [5, 6, 0, 3] 5 && (branch 4 [8, 0, 6, 5] [5, 6, 0, 8] 5 && true))) = true
  simp only [branch_5_6_0_1, branch_5_6_0_3, branch_5_6_0_8, Bool.true_and]

theorem branch_5_6_2_1 : branch 4 [1, 2, 6, 5] [5, 6, 2, 1] 5 = true := by decide +kernel

theorem branch_5_6_2_3 : branch 4 [3, 2, 6, 5] [5, 6, 2, 3] 5 = true := by decide +kernel

theorem branch_5_6_2_8 : branch 4 [8, 2, 6, 5] [5, 6, 2, 8] 5 = true := by decide +kernel

theorem branch_5_6_2 : branch 3 [2, 6, 5] [5, 6, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 6, 5] [5, 6, 2, 1] 5 && (branch 4 [3, 2, 6, 5] [5, 6, 2, 3] 5 && (branch 4 [8, 2, 6, 5] [5, 6, 2, 8] 5 && true))) = true
  simp only [branch_5_6_2_1, branch_5_6_2_3, branch_5_6_2_8, Bool.true_and]

theorem branch_5_6_7_1 : branch 4 [1, 7, 6, 5] [5, 6, 7, 1] 5 = true := by decide +kernel

theorem branch_5_6_7_3 : branch 4 [3, 7, 6, 5] [5, 6, 7, 3] 5 = true := by decide +kernel

theorem branch_5_6_7_8 : branch 4 [8, 7, 6, 5] [5, 6, 7, 8] 5 = true := by decide +kernel

theorem branch_5_6_7 : branch 3 [7, 6, 5] [5, 6, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 6, 5] [5, 6, 7, 1] 5 && (branch 4 [3, 7, 6, 5] [5, 6, 7, 3] 5 && (branch 4 [8, 7, 6, 5] [5, 6, 7, 8] 5 && true))) = true
  simp only [branch_5_6_7_1, branch_5_6_7_3, branch_5_6_7_8, Bool.true_and]

theorem branch_5_6 : branch 2 [6, 5] [5, 6] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 6, 5] [5, 6, 0] 6 && (branch 3 [2, 6, 5] [5, 6, 2] 6 && (branch 3 [7, 6, 5] [5, 6, 7] 6 && true))) = true
  simp only [branch_5_6_0, branch_5_6_2, branch_5_6_7, Bool.true_and]

theorem branch_5_8_0_1 : branch 4 [1, 0, 8, 5] [5, 8, 0, 1] 5 = true := by decide +kernel

theorem branch_5_8_0_3 : branch 4 [3, 0, 8, 5] [5, 8, 0, 3] 5 = true := by decide +kernel

theorem branch_5_8_0_6 : branch 4 [6, 0, 8, 5] [5, 8, 0, 6] 5 = true := by decide +kernel

theorem branch_5_8_0 : branch 3 [0, 8, 5] [5, 8, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 8, 5] [5, 8, 0, 1] 5 && (branch 4 [3, 0, 8, 5] [5, 8, 0, 3] 5 && (branch 4 [6, 0, 8, 5] [5, 8, 0, 6] 5 && true))) = true
  simp only [branch_5_8_0_1, branch_5_8_0_3, branch_5_8_0_6, Bool.true_and]

theorem branch_5_8_2_1 : branch 4 [1, 2, 8, 5] [5, 8, 2, 1] 5 = true := by decide +kernel

theorem branch_5_8_2_3 : branch 4 [3, 2, 8, 5] [5, 8, 2, 3] 5 = true := by decide +kernel

theorem branch_5_8_2_6 : branch 4 [6, 2, 8, 5] [5, 8, 2, 6] 5 = true := by decide +kernel

theorem branch_5_8_2 : branch 3 [2, 8, 5] [5, 8, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 8, 5] [5, 8, 2, 1] 5 && (branch 4 [3, 2, 8, 5] [5, 8, 2, 3] 5 && (branch 4 [6, 2, 8, 5] [5, 8, 2, 6] 5 && true))) = true
  simp only [branch_5_8_2_1, branch_5_8_2_3, branch_5_8_2_6, Bool.true_and]

theorem branch_5_8_7_1 : branch 4 [1, 7, 8, 5] [5, 8, 7, 1] 5 = true := by decide +kernel

theorem branch_5_8_7_3 : branch 4 [3, 7, 8, 5] [5, 8, 7, 3] 5 = true := by decide +kernel

theorem branch_5_8_7_6 : branch 4 [6, 7, 8, 5] [5, 8, 7, 6] 5 = true := by decide +kernel

theorem branch_5_8_7 : branch 3 [7, 8, 5] [5, 8, 7] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 7, 8, 5] [5, 8, 7, 1] 5 && (branch 4 [3, 7, 8, 5] [5, 8, 7, 3] 5 && (branch 4 [6, 7, 8, 5] [5, 8, 7, 6] 5 && true))) = true
  simp only [branch_5_8_7_1, branch_5_8_7_3, branch_5_8_7_6, Bool.true_and]

theorem branch_5_8 : branch 2 [8, 5] [5, 8] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 8, 5] [5, 8, 0] 6 && (branch 3 [2, 8, 5] [5, 8, 2] 6 && (branch 3 [7, 8, 5] [5, 8, 7] 6 && true))) = true
  simp only [branch_5_8_0, branch_5_8_2, branch_5_8_7, Bool.true_and]

theorem branch_5 : branch 1 [5] [5] 8 = true := by
  rw [branch_succ]
  change (branch 2 [1, 5] [5, 1] 7 && (branch 2 [4, 5] [5, 4] 7 && (branch 2 [6, 5] [5, 6] 7 && (branch 2 [8, 5] [5, 8] 7 && true)))) = true
  simp only [branch_5_1, branch_5_4, branch_5_6, branch_5_8, Bool.true_and]

theorem branch_7_1_0_3 : branch 4 [3, 0, 1, 7] [7, 1, 0, 3] 5 = true := by decide +kernel

theorem branch_7_1_0_6 : branch 4 [6, 0, 1, 7] [7, 1, 0, 6] 5 = true := by decide +kernel

theorem branch_7_1_0_8 : branch 4 [8, 0, 1, 7] [7, 1, 0, 8] 5 = true := by decide +kernel

theorem branch_7_1_0 : branch 3 [0, 1, 7] [7, 1, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 0, 1, 7] [7, 1, 0, 3] 5 && (branch 4 [6, 0, 1, 7] [7, 1, 0, 6] 5 && (branch 4 [8, 0, 1, 7] [7, 1, 0, 8] 5 && true))) = true
  simp only [branch_7_1_0_3, branch_7_1_0_6, branch_7_1_0_8, Bool.true_and]

theorem branch_7_1_2_3 : branch 4 [3, 2, 1, 7] [7, 1, 2, 3] 5 = true := by decide +kernel

theorem branch_7_1_2_6 : branch 4 [6, 2, 1, 7] [7, 1, 2, 6] 5 = true := by decide +kernel

theorem branch_7_1_2_8 : branch 4 [8, 2, 1, 7] [7, 1, 2, 8] 5 = true := by decide +kernel

theorem branch_7_1_2 : branch 3 [2, 1, 7] [7, 1, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 2, 1, 7] [7, 1, 2, 3] 5 && (branch 4 [6, 2, 1, 7] [7, 1, 2, 6] 5 && (branch 4 [8, 2, 1, 7] [7, 1, 2, 8] 5 && true))) = true
  simp only [branch_7_1_2_3, branch_7_1_2_6, branch_7_1_2_8, Bool.true_and]

theorem branch_7_1_5_3 : branch 4 [3, 5, 1, 7] [7, 1, 5, 3] 5 = true := by decide +kernel

theorem branch_7_1_5_6 : branch 4 [6, 5, 1, 7] [7, 1, 5, 6] 5 = true := by decide +kernel

theorem branch_7_1_5_8 : branch 4 [8, 5, 1, 7] [7, 1, 5, 8] 5 = true := by decide +kernel

theorem branch_7_1_5 : branch 3 [5, 1, 7] [7, 1, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [3, 5, 1, 7] [7, 1, 5, 3] 5 && (branch 4 [6, 5, 1, 7] [7, 1, 5, 6] 5 && (branch 4 [8, 5, 1, 7] [7, 1, 5, 8] 5 && true))) = true
  simp only [branch_7_1_5_3, branch_7_1_5_6, branch_7_1_5_8, Bool.true_and]

theorem branch_7_1 : branch 2 [1, 7] [7, 1] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 1, 7] [7, 1, 0] 6 && (branch 3 [2, 1, 7] [7, 1, 2] 6 && (branch 3 [5, 1, 7] [7, 1, 5] 6 && true))) = true
  simp only [branch_7_1_0, branch_7_1_2, branch_7_1_5, Bool.true_and]

theorem branch_7_4_0_1 : branch 4 [1, 0, 4, 7] [7, 4, 0, 1] 5 = true := by decide +kernel

theorem branch_7_4_0_3 : branch 4 [3, 0, 4, 7] [7, 4, 0, 3] 5 = true := by decide +kernel

theorem branch_7_4_0_6 : branch 4 [6, 0, 4, 7] [7, 4, 0, 6] 5 = true := by decide +kernel

theorem branch_7_4_0_8 : branch 4 [8, 0, 4, 7] [7, 4, 0, 8] 5 = true := by decide +kernel

theorem branch_7_4_0 : branch 3 [0, 4, 7] [7, 4, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 4, 7] [7, 4, 0, 1] 5 && (branch 4 [3, 0, 4, 7] [7, 4, 0, 3] 5 && (branch 4 [6, 0, 4, 7] [7, 4, 0, 6] 5 && (branch 4 [8, 0, 4, 7] [7, 4, 0, 8] 5 && true)))) = true
  simp only [branch_7_4_0_1, branch_7_4_0_3, branch_7_4_0_6, branch_7_4_0_8, Bool.true_and]

theorem branch_7_4_2_1 : branch 4 [1, 2, 4, 7] [7, 4, 2, 1] 5 = true := by decide +kernel

theorem branch_7_4_2_3 : branch 4 [3, 2, 4, 7] [7, 4, 2, 3] 5 = true := by decide +kernel

theorem branch_7_4_2_6 : branch 4 [6, 2, 4, 7] [7, 4, 2, 6] 5 = true := by decide +kernel

theorem branch_7_4_2_8 : branch 4 [8, 2, 4, 7] [7, 4, 2, 8] 5 = true := by decide +kernel

theorem branch_7_4_2 : branch 3 [2, 4, 7] [7, 4, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 4, 7] [7, 4, 2, 1] 5 && (branch 4 [3, 2, 4, 7] [7, 4, 2, 3] 5 && (branch 4 [6, 2, 4, 7] [7, 4, 2, 6] 5 && (branch 4 [8, 2, 4, 7] [7, 4, 2, 8] 5 && true)))) = true
  simp only [branch_7_4_2_1, branch_7_4_2_3, branch_7_4_2_6, branch_7_4_2_8, Bool.true_and]

theorem branch_7_4_5_1 : branch 4 [1, 5, 4, 7] [7, 4, 5, 1] 5 = true := by decide +kernel

theorem branch_7_4_5_3 : branch 4 [3, 5, 4, 7] [7, 4, 5, 3] 5 = true := by decide +kernel

theorem branch_7_4_5_6 : branch 4 [6, 5, 4, 7] [7, 4, 5, 6] 5 = true := by decide +kernel

theorem branch_7_4_5_8 : branch 4 [8, 5, 4, 7] [7, 4, 5, 8] 5 = true := by decide +kernel

theorem branch_7_4_5 : branch 3 [5, 4, 7] [7, 4, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 4, 7] [7, 4, 5, 1] 5 && (branch 4 [3, 5, 4, 7] [7, 4, 5, 3] 5 && (branch 4 [6, 5, 4, 7] [7, 4, 5, 6] 5 && (branch 4 [8, 5, 4, 7] [7, 4, 5, 8] 5 && true)))) = true
  simp only [branch_7_4_5_1, branch_7_4_5_3, branch_7_4_5_6, branch_7_4_5_8, Bool.true_and]

theorem branch_7_4 : branch 2 [4, 7] [7, 4] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 4, 7] [7, 4, 0] 6 && (branch 3 [2, 4, 7] [7, 4, 2] 6 && (branch 3 [5, 4, 7] [7, 4, 5] 6 && true))) = true
  simp only [branch_7_4_0, branch_7_4_2, branch_7_4_5, Bool.true_and]

theorem branch_7_6_0_1 : branch 4 [1, 0, 6, 7] [7, 6, 0, 1] 5 = true := by decide +kernel

theorem branch_7_6_0_3 : branch 4 [3, 0, 6, 7] [7, 6, 0, 3] 5 = true := by decide +kernel

theorem branch_7_6_0_8 : branch 4 [8, 0, 6, 7] [7, 6, 0, 8] 5 = true := by decide +kernel

theorem branch_7_6_0 : branch 3 [0, 6, 7] [7, 6, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 6, 7] [7, 6, 0, 1] 5 && (branch 4 [3, 0, 6, 7] [7, 6, 0, 3] 5 && (branch 4 [8, 0, 6, 7] [7, 6, 0, 8] 5 && true))) = true
  simp only [branch_7_6_0_1, branch_7_6_0_3, branch_7_6_0_8, Bool.true_and]

theorem branch_7_6_2_1 : branch 4 [1, 2, 6, 7] [7, 6, 2, 1] 5 = true := by decide +kernel

theorem branch_7_6_2_3 : branch 4 [3, 2, 6, 7] [7, 6, 2, 3] 5 = true := by decide +kernel

theorem branch_7_6_2_8 : branch 4 [8, 2, 6, 7] [7, 6, 2, 8] 5 = true := by decide +kernel

theorem branch_7_6_2 : branch 3 [2, 6, 7] [7, 6, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 6, 7] [7, 6, 2, 1] 5 && (branch 4 [3, 2, 6, 7] [7, 6, 2, 3] 5 && (branch 4 [8, 2, 6, 7] [7, 6, 2, 8] 5 && true))) = true
  simp only [branch_7_6_2_1, branch_7_6_2_3, branch_7_6_2_8, Bool.true_and]

theorem branch_7_6_5_1 : branch 4 [1, 5, 6, 7] [7, 6, 5, 1] 5 = true := by decide +kernel

theorem branch_7_6_5_3 : branch 4 [3, 5, 6, 7] [7, 6, 5, 3] 5 = true := by decide +kernel

theorem branch_7_6_5_8 : branch 4 [8, 5, 6, 7] [7, 6, 5, 8] 5 = true := by decide +kernel

theorem branch_7_6_5 : branch 3 [5, 6, 7] [7, 6, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 6, 7] [7, 6, 5, 1] 5 && (branch 4 [3, 5, 6, 7] [7, 6, 5, 3] 5 && (branch 4 [8, 5, 6, 7] [7, 6, 5, 8] 5 && true))) = true
  simp only [branch_7_6_5_1, branch_7_6_5_3, branch_7_6_5_8, Bool.true_and]

theorem branch_7_6 : branch 2 [6, 7] [7, 6] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 6, 7] [7, 6, 0] 6 && (branch 3 [2, 6, 7] [7, 6, 2] 6 && (branch 3 [5, 6, 7] [7, 6, 5] 6 && true))) = true
  simp only [branch_7_6_0, branch_7_6_2, branch_7_6_5, Bool.true_and]

theorem branch_7_8_0_1 : branch 4 [1, 0, 8, 7] [7, 8, 0, 1] 5 = true := by decide +kernel

theorem branch_7_8_0_3 : branch 4 [3, 0, 8, 7] [7, 8, 0, 3] 5 = true := by decide +kernel

theorem branch_7_8_0_6 : branch 4 [6, 0, 8, 7] [7, 8, 0, 6] 5 = true := by decide +kernel

theorem branch_7_8_0 : branch 3 [0, 8, 7] [7, 8, 0] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 0, 8, 7] [7, 8, 0, 1] 5 && (branch 4 [3, 0, 8, 7] [7, 8, 0, 3] 5 && (branch 4 [6, 0, 8, 7] [7, 8, 0, 6] 5 && true))) = true
  simp only [branch_7_8_0_1, branch_7_8_0_3, branch_7_8_0_6, Bool.true_and]

theorem branch_7_8_2_1 : branch 4 [1, 2, 8, 7] [7, 8, 2, 1] 5 = true := by decide +kernel

theorem branch_7_8_2_3 : branch 4 [3, 2, 8, 7] [7, 8, 2, 3] 5 = true := by decide +kernel

theorem branch_7_8_2_6 : branch 4 [6, 2, 8, 7] [7, 8, 2, 6] 5 = true := by decide +kernel

theorem branch_7_8_2 : branch 3 [2, 8, 7] [7, 8, 2] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 2, 8, 7] [7, 8, 2, 1] 5 && (branch 4 [3, 2, 8, 7] [7, 8, 2, 3] 5 && (branch 4 [6, 2, 8, 7] [7, 8, 2, 6] 5 && true))) = true
  simp only [branch_7_8_2_1, branch_7_8_2_3, branch_7_8_2_6, Bool.true_and]

theorem branch_7_8_5_1 : branch 4 [1, 5, 8, 7] [7, 8, 5, 1] 5 = true := by decide +kernel

theorem branch_7_8_5_3 : branch 4 [3, 5, 8, 7] [7, 8, 5, 3] 5 = true := by decide +kernel

theorem branch_7_8_5_6 : branch 4 [6, 5, 8, 7] [7, 8, 5, 6] 5 = true := by decide +kernel

theorem branch_7_8_5 : branch 3 [5, 8, 7] [7, 8, 5] 6 = true := by
  rw [branch_succ]
  change (branch 4 [1, 5, 8, 7] [7, 8, 5, 1] 5 && (branch 4 [3, 5, 8, 7] [7, 8, 5, 3] 5 && (branch 4 [6, 5, 8, 7] [7, 8, 5, 6] 5 && true))) = true
  simp only [branch_7_8_5_1, branch_7_8_5_3, branch_7_8_5_6, Bool.true_and]

theorem branch_7_8 : branch 2 [8, 7] [7, 8] 7 = true := by
  rw [branch_succ]
  change (branch 3 [0, 8, 7] [7, 8, 0] 6 && (branch 3 [2, 8, 7] [7, 8, 2] 6 && (branch 3 [5, 8, 7] [7, 8, 5] 6 && true))) = true
  simp only [branch_7_8_0, branch_7_8_2, branch_7_8_5, Bool.true_and]

theorem branch_7 : branch 1 [7] [7] 8 = true := by
  rw [branch_succ]
  change (branch 2 [1, 7] [7, 1] 7 && (branch 2 [4, 7] [7, 4] 7 && (branch 2 [6, 7] [7, 6] 7 && (branch 2 [8, 7] [7, 8] 7 && true)))) = true
  simp only [branch_7_1, branch_7_4, branch_7_6, branch_7_8, Bool.true_and]

theorem branch_root : branch 0 [] [] 9 = true := by
  rw [branch_succ]
  change (branch 1 [0] [0] 8 && (branch 1 [3] [3] 8 && (branch 1 [5] [5] 8 && (branch 1 [7] [7] 8 && true)))) = true
  simp only [branch_0, branch_3, branch_5, branch_7, Bool.true_and]

theorem census : (enumerate 0 [] 9).all obstruction = true := by
  simpa [branch] using branch_root

theorem normalized_obstruction (p : List Nat) (hl : p.length = 9) (hn : p.Nodup)
    (hp : ∀ i (hi : i < p.length), p[i] < 9 ∧ (independentMask p[i]).testBit i = true) :
    obstruction p = true := by
  have h := enumerate_complete 0 [] p hn (by simp) (by simpa using hp)
  rw [hl] at h
  exact List.all_eq_true.mp census p h

#print axioms enumerate_complete
#print axioms census
#print axioms normalized_obstruction
end FiniteCycle28
