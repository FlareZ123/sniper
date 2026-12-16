import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace BoundaryCenter72

-- Carry index i represents the signed carry i-1, in {-1,0,1,2,3}.
-- d + (j-1) = 5*(i-1)+b is exactly d+j+4=5*i+b.
def block : List Nat := [2,6,7]
def D : List Nat := block.foldl (fun ds w => ds ++ ds.map (w + ·)) [0]
abbrev State := List Nat

def step (s : State) (b : Nat) : State :=
  (List.range 5).filter (fun j => s.any (fun i => D.any (fun d => d+j+4 == 5*i+b)))

def run (s : State) (w : List Nat) : State := w.foldl step s

def value : List Nat → Nat
  | [] => 0
  | d::ds => d * 5^ds.length + value ds

inductive Path : Nat → List Nat → List Nat → Nat → Prop where
  | nil (i : Nat) : Path i [] [] i
  | cons {i j z b d : Nat} {w ds : List Nat} (hj : j < 5) (hd : d ∈ D)
      (he : d+j+4 = 5*i+b) (tail : Path j w ds z) : Path i (b::w) (d::ds) z

theorem stepMem {s : State} {b j : Nat} :
    j ∈ step s b ↔ j < 5 ∧ ∃ i ∈ s, ∃ d ∈ D, d+j+4 = 5*i+b := by
  simp [step, List.mem_filter, List.mem_range, List.any_eq_true]

-- Equivalence, not just a one-direction certificate, for arbitrary-length words.
theorem runMem {s : State} {w : List Nat} {z : Nat} :
    z ∈ run s w ↔ ∃ i ∈ s, ∃ ds, Path i w ds z := by
  induction w generalizing s with
  | nil =>
    constructor
    · intro hz
      exact ⟨z,hz,[],Path.nil z⟩
    · rintro ⟨i,hi,ds,h⟩
      cases h
      exact hi
  | cons b w ih =>
    change z ∈ run (step s b) w ↔ _
    rw [ih]
    constructor
    · rintro ⟨j,hj,ds,hp⟩
      obtain ⟨hj5,i,hi,d,hd,he⟩ := stepMem.mp hj
      exact ⟨i,hi,d::ds,Path.cons hj5 hd he hp⟩
    · rintro ⟨i,hi,ds,hp⟩
      cases hp with
      | cons hj hd he tail =>
        exact ⟨_,stepMem.mpr ⟨hj,i,hi,_,hd,he⟩,_,tail⟩

-- Telescoping the signed carry equations without natural-number subtraction.
theorem pathValue {i z : Nat} {w ds : List Nat} (h : Path i w ds z) (hi : i < 5) :
    ds.length = w.length ∧ (∀ d ∈ ds, d ∈ D) ∧ z < 5 ∧
      value ds + z + 5^w.length = i*5^w.length + value w + 1 := by
  induction h with
  | nil i => simp [value,hi]
  | @cons i j z b d w ds hj hd he tail ih =>
    obtain ⟨hl,hdall,hz,hval⟩ := ih hj
    refine ⟨by simp [hl], ?_, hz, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with h|h
      · simpa [h] using hd
      · exact hdall a h
    · simp only [value,List.length_cons,hl,Nat.pow_succ]
      have hmul := congrArg (fun x : Nat => x * 5^w.length) he
      simp only [Nat.add_mul, Nat.mul_assoc] at hmul
      have hm : 5 * (i * 5^w.length) = i * (5^w.length * 5) := by ac_rfl
      rw [hm] at hmul
      omega

def U : List State := [[1,3],[0,2,3],[0,1,2,3],[2,4],[0,2,4],[1,2,4],
  [0,1,2,4],[0,1,3,4],[2,3,4],[0,2,3,4],[1,2,3,4],[0,1,2,3,4]]

theorem universalClosed : U.all (fun s => (List.range 5).all (fun b => U.contains (step s b))) = true := by decide

theorem universalNonempty : U.all (fun s => !s.isEmpty) = true := by decide

theorem universalRun {s : State} (hs : s ∈ U) (w : List Nat) (hw : ∀ b ∈ w, b < 5) :
    run s w ∈ U := by
  induction w generalizing s with
  | nil => exact hs
  | cons b w ih =>
    apply ih
    · exact List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp universalClosed s hs) b (List.mem_range.mpr (hw b (by simp))))
    · intro x hx
      exact hw x (by simp [hx])

theorem universalPath {s : State} (hs : s ∈ U) (w : List Nat) (hw : ∀ b ∈ w, b < 5) :
    ∃ i ∈ s, ∃ ds z, Path i w ds z := by
  have hn := List.all_eq_true.mp universalNonempty (run s w) (universalRun hs w hw)
  have hne : run s w ≠ [] := by simpa using hn
  obtain ⟨z,hz⟩ := List.exists_mem_of_ne_nil _ hne
  obtain ⟨i,hi,ds,hp⟩ := runMem.mp hz
  exact ⟨i,hi,ds,z,hp⟩

-- Starting integer part k/125 (carry index = k/125+1), followed by three digits.
def cellState (k : Nat) : State := run [k/125+1] [(k/25)%5,(k/5)%5,k%5]

def F : List (Int × Int) := [(0,2),(4,8),(21,25),(27,32),(34,37),(107,110),
  (112,117),(119,123),(136,140),(142,144),(149,152),(154,158),(171,175),
  (179,182),(287,290),(294,298),(311,315),(317,319),(324,327),(329,333),
  (346,350),(352,357),(359,362),(432,435),(437,442),(444,448),(461,465),(467,469)]

def inCover (x : Int) : Bool := F.any (fun (l,r) => decide (l ≤ x ∧ x ≤ r))

def cellCovered (k : Nat) : Bool := F.any (fun (l,r) => decide (l ≤ (k:Int) ∧ (k:Int)+1 ≤ r))

-- Every possible depth-3 cell not known entirely full or entirely empty
-- is enclosed by F. All integer parts 0,1,2,3 and 125 cells each are checked.
theorem boundaryCells : (List.range 500).all (fun k =>
    (cellState k).isEmpty || U.contains (cellState k) || cellCovered k) = true := by decide

theorem boundaryCell {k : Nat} (hk : k < 500) (he : cellState k ≠ []) (hu : cellState k ∉ U) :
    ∃ I ∈ F, I.1 ≤ (k:Int) ∧ (k:Int)+1 ≤ I.2 := by
  have h := List.all_eq_true.mp boundaryCells k (List.mem_range.mpr hk)
  simp [he,hu,cellCovered,List.any_eq_true] at h
  obtain ⟨l,r,hm,hl,hr⟩ := h
  exact ⟨(l,r),hm,hl,hr⟩

-- Both hull endpoints are covered, using [467,469] for 125*(15/4)=468.75.
theorem hullEndpointCells : cellCovered 0 = true ∧ cellCovered 468 = true := by decide

theorem bigBoundaryGap : F.all (fun (l,r) => decide (r ≤ 182 ∨ 287 ≤ l)) = true := by decide

def witnesses : List Nat := [23,115,156]

theorem witnessPrefixes : cellState 23 = [1] ∧ cellState 115 = [1] ∧ cellState 156 = [0,1] := by decide

theorem witnessTail : step [1] 0 = [1] ∧ step [0,1] 0 = [1] := by decide

theorem witnessMissingWord : run [1] [1,0,3,4] = [] ∧ run [0,1] [1,0,3,4] = [] := by decide

theorem witnessNonemptyAllZero {s : State} (hs : s=[1] ∨ s=[0,1]) (n : Nat) :
    run s (List.replicate n 0) ≠ [] := by
  induction n generalizing s with
  | zero => rcases hs with h|h <;> simp [h,run]
  | succ n ih =>
    rw [List.replicate_succ]
    change run (step s 0) (List.replicate n 0) ≠ []
    apply ih
    left
    rcases hs with h|h <;> subst s
    · exact witnessTail.1
    · exact witnessTail.2

theorem witnessMissingAtAllDepths {s : State} (hs : s=[1] ∨ s=[0,1]) (n : Nat) :
    run s (List.replicate n 0 ++ [1,0,3,4]) = [] := by
  induction n generalizing s with
  | zero =>
    rcases hs with h|h <;> subst s
    · exact witnessMissingWord.1
    · exact witnessMissingWord.2
  | succ n ih =>
    rw [List.replicate_succ,List.cons_append]
    change run (step s 0) (List.replicate n 0 ++ [1,0,3,4]) = []
    apply ih
    left
    rcases hs with h|h <;> subst s
    · exact witnessTail.1
    · exact witnessTail.2

-- z is signed in these tests: x-z must NOT be truncated to a natural number.
def possibleDistance (z : Nat) : Bool := inCover (z:Int) &&
  witnesses.all (fun x => inCover ((x:Int)+(z:Int)) || inCover ((x:Int)-(z:Int)))

theorem noLargeGridDistance : (List.range 470).all (fun z => z < 105 || !possibleDistance z) = true := by decide

theorem noLargeDistance {z : Nat} (hl : 105 ≤ z) (hu : z ≤ 469) : possibleDistance z = false := by
  have h := List.all_eq_true.mp noLargeGridDistance z (List.mem_range.mpr (by omega))
  simp [show ¬ z < 105 by omega] at h
  exact h

theorem residueAndTail : (List.range 5).all (fun b => D.any (fun d => d%5==b)) = true ∧
    2+6+7=15 ∧ 7≤5*2 ∧ 6*4>2*4+15 := by decide

#print axioms stepMem
#print axioms runMem
#print axioms pathValue
#print axioms universalClosed
#print axioms universalNonempty
#print axioms universalRun
#print axioms universalPath
#print axioms boundaryCells
#print axioms boundaryCell
#print axioms hullEndpointCells
#print axioms bigBoundaryGap
#print axioms witnessPrefixes
#print axioms witnessTail
#print axioms witnessMissingWord
#print axioms witnessNonemptyAllZero
#print axioms witnessMissingAtAllDepths
#print axioms noLargeGridDistance
#print axioms noLargeDistance
#print axioms residueAndTail

end BoundaryCenter72
