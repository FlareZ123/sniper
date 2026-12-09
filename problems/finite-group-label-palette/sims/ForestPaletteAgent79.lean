import Std

namespace ForestPalette79

/-- Rooted finite trees; each child represents one actual edge. -/
inductive Tree where
  | node : List Tree -> Tree
  deriving Inhabited

def bit : Bool -> Nat
  | false => 0
  | true => 1

def weight (m : Nat) (b : Bool) (k : Nat) : Nat :=
  (m + 1 + 2 * (bit b + k)) % 8

def safe (w : Nat) : Prop := w ≠ 1 ∧ w ≠ 3

-- A branch has one incoming edge, of weight 1+2*bit b. The
-- children have incoming edges of the same two allowed weights.
-- ChildrenOK counts the number of child edges of weight 3, and
-- checks the literal adjacent inequality at every child edge.
mutual
  inductive BranchOK : Tree -> Bool -> Nat -> Prop where
    | node {cs : List Tree} {b : Bool} {k w : Nat} :
        ChildrenOK cs w k -> w = weight cs.length b k ->
        BranchOK (.node cs) b w
  inductive ChildrenOK : List Tree -> Nat -> Nat -> Prop where
    | nil (w : Nat) : ChildrenOK [] w 0
    | cons {t : Tree} {cs : List Tree} {b : Bool} {z w k : Nat} :
        BranchOK t b z -> z ≠ w -> ChildrenOK cs w k ->
        ChildrenOK (t :: cs) w (bit b + k)
end

/-- An empty child list forces exactly the weight of the incoming edge. -/
theorem leaf_weight (b : Bool) : BranchOK (.node []) b (1 + 2 * bit b) := by
  apply BranchOK.node (k := 0) (ChildrenOK.nil _)
  cases b <;> decide

/-- Every nonleaf branch has two achievable candidate safe residues,
provided every child edge can be independently chosen. -/
theorem local_two (m : Nat) (b : Bool) (hm : 1 <= m) :
    ∃ i j, i <= m ∧ j <= m ∧
      safe (weight m b i) ∧ safe (weight m b j) ∧
      weight m b i ≠ weight m b j := by
  have hb : bit b <= 1 := by cases b <;> decide
  by_cases he : (m + 1) % 2 = 0
  · refine ⟨0, 1, by omega, by omega, ?_, ?_, ?_⟩
    all_goals simp only [safe, weight]; omega
  · by_cases h2 : m = 2
    · subst m
      cases b
      · exact ⟨1, 2, by decide, by decide, by simp [safe, weight, bit], by simp [safe, weight, bit], by decide⟩
      · exact ⟨0, 1, by decide, by decide, by simp [safe, weight, bit], by simp [safe, weight, bit], by decide⟩
    · have h4 : 4 <= m := by omega
      have hr : (m + 1 + 2 * bit b) % 8 = 1 ∨
        (m + 1 + 2 * bit b) % 8 = 3 ∨
        (m + 1 + 2 * bit b) % 8 = 5 ∨
        (m + 1 + 2 * bit b) % 8 = 7 := by omega
      rcases hr with h | h | h | h
      · refine ⟨2, 3, by omega, by omega, ?_, ?_, ?_⟩
        all_goals simp only [safe, weight]; omega
      · refine ⟨1, 2, by omega, by omega, ?_, ?_, ?_⟩
        all_goals simp only [safe, weight]; omega
      · refine ⟨0, 1, by omega, by omega, ?_, ?_, ?_⟩
        all_goals simp only [safe, weight]; omega
      · refine ⟨3, 0, by omega, by omega, ?_, ?_, ?_⟩
        all_goals simp only [safe, weight]; omega

/-- If every child has an extension for either prescribed incoming bit
avoiding w, any exact number k of weight-three child edges is realizable. -/
theorem children_count (cs : List Tree) (w k : Nat)
    (hk : k <= cs.length)
    (h : ∀ t ∈ cs, ∀ b : Bool, ∃ z, BranchOK t b z ∧ z ≠ w) :
    ChildrenOK cs w k := by
  induction cs generalizing k with
  | nil =>
    have : k = 0 := by simpa using hk
    subst k
    exact ChildrenOK.nil w
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts : ∀ t ∈ ts, ∀ b : Bool, ∃ z, BranchOK t b z ∧ z ≠ w :=
      fun t ht b => h t (by simp [ht]) b
    cases k with
    | zero =>
      obtain ⟨z, hz, hn⟩ := ht false
      exact ChildrenOK.cons (b := false) hz hn (ih 0 (by omega) hts)
    | succ k =>
      obtain ⟨z, hz, hn⟩ := ht true
      have hk' : k <= ts.length := by simpa using hk
      have hc := ChildrenOK.cons (b := true) hz hn (ih k hk' hts)
      simpa [bit, Nat.add_comm] using hc

/-- Induction on the exact rooted tree: a leaf has its one literal weight;
a nonleaf has two distinct possible weights, both avoiding 1 and 3.
The parent-edge bit is prescribed, not chosen by the induction. -/
theorem branch_two (t : Tree) (b : Bool) :
    match t with
    | .node [] => BranchOK t b (1 + 2 * bit b)
    | .node (_ :: _) => ∃ u v, safe u ∧ safe v ∧ u ≠ v ∧
        BranchOK t b u ∧ BranchOK t b v := by
  cases t with
  | node cs =>
    cases cs with
    | nil => exact leaf_weight b
    | cons c cs =>
      obtain ⟨i,j,hi,hj,si,sj,hij⟩ := local_two (c::cs).length b (by simp)
      have child_avoids (w : Nat) (hw : safe w) :
          ∀ t ∈ c::cs, ∀ b' : Bool, ∃ z, BranchOK t b' z ∧ z ≠ w := by
        intro t ht b'
        have hsz : sizeOf t < sizeOf (Tree.node (c::cs)) := by
          have hmem := List.sizeOf_lt_of_mem ht
          simp only [Tree.node.sizeOf_spec]
          omega
        have ih := branch_two t b'
        cases t with
        | node ds =>
          cases ds with
          | nil =>
            refine ⟨1 + 2 * bit b', ih, ?_⟩
            cases b' <;> simp [safe, bit] at * <;> omega
          | cons d ds =>
            obtain ⟨u,v,_,_,huv,hu,hv⟩ := ih
            by_cases h : u = w
            · exact ⟨v,hv,by omega⟩
            · exact ⟨u,hu,h⟩
      refine ⟨weight (c::cs).length b i, weight (c::cs).length b j, si,sj,hij,?_,?_⟩
      · exact BranchOK.node (children_count _ _ _ hi (child_avoids _ si)) rfl
      · exact BranchOK.node (children_count _ _ _ hj (child_avoids _ sj)) rfl
termination_by sizeOf t

/-- Root the whole tree at a leaf. Its unique incident edge is labeled 1.
The remaining branch is nonleaf exactly when the whole tree has >=3
vertices. The branch certificate includes all other edges and their
proper incident-sum constraints. -/
theorem whole_tree (c : Tree) (cs : List Tree) :
    ∃ w, BranchOK (.node (c::cs)) false w ∧ w ≠ 1 := by
  obtain ⟨u,v,hu,_,_,h,_⟩ := branch_two (.node (c::cs)) false
  exact ⟨u,h,by unfold safe at hu; omega⟩

/-- At a cycle vertex, the two incoming cycle labels have bits of sum s.
A branch with one off-cycle child offers both k=0 and k=1; each
candidate is different from the literal leaf weight (if the child is a leaf).
A branch with an even positive number of children offers three safe weights.
An odd number of at least three children offers the two safe weights 5,7. -/
def cycleWeight (m s k : Nat) : Nat := (m + 2 + 2 * (s + k)) % 8

theorem cycle_one (s : Nat) (hs : s <= 2) :
    cycleWeight 1 s 0 ≠ cycleWeight 1 s 1 ∧
    cycleWeight 1 s 0 ≠ 1 ∧ cycleWeight 1 s 1 ≠ 3 := by
  unfold cycleWeight; omega

theorem cycle_even (m s : Nat) (hm : 2 <= m) (he : m % 2 = 0) :
    safe (cycleWeight m s 0) ∧ safe (cycleWeight m s 1) ∧
    safe (cycleWeight m s 2) ∧
    cycleWeight m s 0 ≠ cycleWeight m s 1 ∧
    cycleWeight m s 0 ≠ cycleWeight m s 2 ∧
    cycleWeight m s 1 ≠ cycleWeight m s 2 := by
  simp only [safe, cycleWeight]; omega

theorem cycle_odd (m s : Nat) (hm : 3 <= m) (ho : m % 2 = 1) :
    ∃ i j, i <= m ∧ j <= m ∧ cycleWeight m s i = 5 ∧ cycleWeight m s j = 7 := by
  have hr : (m + 2 + 2*s) % 8 = 1 ∨ (m + 2 + 2*s) % 8 = 3 ∨
    (m + 2 + 2*s) % 8 = 5 ∨ (m + 2 + 2*s) % 8 = 7 := by omega
  rcases hr with h | h | h | h
  · refine ⟨2,3,by omega,by omega,?_,?_⟩ <;> unfold cycleWeight <;> omega
  · refine ⟨1,2,by omega,by omega,?_,?_⟩ <;> unfold cycleWeight <;> omega
  · refine ⟨0,1,by omega,by omega,?_,?_⟩ <;> unfold cycleWeight <;> omega
  · refine ⟨3,0,by omega,by omega,?_,?_⟩ <;> unfold cycleWeight <;> omega

/-- With no off-cycle children, neighboring degree-two cycle vertices
are distinguished exactly when their two exterior edge bits differ. -/
theorem cycle_zero_zero (a b c : Bool) :
    cycleWeight 0 (bit a + bit b) 0 ≠ cycleWeight 0 (bit b + bit c) 0 ↔ a ≠ c := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms local_two
#print axioms children_count
#print axioms branch_two
#print axioms whole_tree
#print axioms cycle_one
#print axioms cycle_even
#print axioms cycle_odd
#print axioms cycle_zero_zero
end ForestPalette79
