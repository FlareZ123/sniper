import Std

namespace MunizAppendix52

-- The literal fixed-cap game. No fixed length or intermediate exact-max condition.
def Valid (n : Nat) (L : List Nat) : Prop :=
  L.Nodup ∧ ∀ x ∈ L, 0 < x ∧ x ≤ n

def Move (n : Nat) (L M : List Nat) : Prop :=
  Valid n L ∧ Valid n M ∧ ∃ P S : List Nat, ∃ a b : Nat,
    (L = P ++ [a+b] ++ S ∧ M = P ++ [a,b] ++ S) ∨
    (L = P ++ [a,b] ++ S ∧ M = P ++ [a+b] ++ S)

inductive Reach (n : Nat) : List Nat → List Nat → Prop where
  | refl (L : List Nat) (h : Valid n L) : Reach n L L
  | tail {L M K : List Nat} : Reach n L M → Move n M K → Reach n L K

def Reversible (n : Nat) (L : List Nat) : Prop := Reach n L L.reverse

def validB (n : Nat) (L : List Nat) : Bool :=
  decide L.Nodup && L.all (fun x => decide (0 < x ∧ x ≤ n))

theorem validB_spec (n : Nat) (L : List Nat) : validB n L = true ↔ Valid n L := by
  simp [validB, Valid, List.all_eq_true]

-- Raw splits include zero summands; validity filter removes them. Raw merges
-- include all adjacent pairs. Recursing under the first entry covers all sites.
def raw : List Nat → List (List Nat)
  | [] => []
  | a :: T =>
      ((List.range (a+1)).map (fun x => x :: (a-x) :: T)) ++
      (match T with | [] => [] | b::U => [(a+b)::U]) ++
      (raw T).map (List.cons a)

def neighbors (n : Nat) (L : List Nat) : List (List Nat) := (raw L).filter (validB n)

theorem split_mem_raw (P S : List Nat) (a b : Nat) :
    P ++ [a,b] ++ S ∈ raw (P ++ [a+b] ++ S) := by
  induction P with
  | nil =>
    simp only [List.nil_append, List.cons_append, List.nil_append, raw, List.mem_append]
    left; left
    apply List.mem_map.mpr
    refine ⟨a, ?_, ?_⟩
    · simp; omega
    · simp
  | cons p P ih =>
    simp only [List.cons_append, raw, List.mem_append]
    right
    exact List.mem_map.mpr ⟨_, ih, rfl⟩

theorem merge_mem_raw (P S : List Nat) (a b : Nat) :
    P ++ [a+b] ++ S ∈ raw (P ++ [a,b] ++ S) := by
  induction P with
  | nil => simp [raw]
  | cons p P ih =>
    simp only [List.cons_append, raw, List.mem_append]
    right
    exact List.mem_map.mpr ⟨_, ih, rfl⟩

theorem move_mem_neighbors {n : Nat} {L M : List Nat} (h : Move n L M) :
    M ∈ neighbors n L := by
  obtain ⟨_, hM, P, S, a, b, hs | hm⟩ := h
  · obtain ⟨rfl,rfl⟩ := hs
    exact List.mem_filter.mpr ⟨split_mem_raw P S a b, (validB_spec _ _).mpr hM⟩
  · obtain ⟨rfl,rfl⟩ := hm
    exact List.mem_filter.mpr ⟨merge_mem_raw P S a b, (validB_spec _ _).mpr hM⟩

-- Binary-search trees make certificate evaluation logarithmic in component size.
-- Correctness does not assume that keys are injective or the tree is ordered:
-- membership can succeed only by exact equality with an actual stored list.
inductive CertTree where
  | leaf
  | node (key : Nat) (value : List Nat) (left right : CertTree)

def code (L : List Nat) : Nat := L.foldl (fun k a => k * 16 + a) 0

def CertTree.lookup (T : CertTree) (key : Nat) (L : List Nat) : Bool :=
  match T with
  | .leaf => false
  | .node k v t u => if key < k then t.lookup key L
                    else if k < key then u.lookup key L else L == v

def CertTree.has (T : CertTree) (L : List Nat) : Bool := T.lookup (code L) L

def CertTree.all (T : CertTree) (f : List Nat → Bool) : Bool :=
  match T with
  | .leaf => true
  | .node _ v t u => f v && t.all f && u.all f

theorem CertTree.lookup_all {T : CertTree} {key : Nat} {L : List Nat}
    {f : List Nat → Bool} (h : T.all f = true) (hm : T.lookup key L = true) : f L = true := by
  induction T with
  | leaf => simp [CertTree.lookup] at hm
  | node k v t u iht ihu =>
    simp only [CertTree.all, Bool.and_eq_true] at h
    simp only [CertTree.lookup] at hm
    split at hm
    · exact iht h.1.2 hm
    · split at hm
      · exact ihu h.2 hm
      · have : L = v := beq_iff_eq.mp hm
        simpa [this] using h.1.1

def closedB (n : Nat) (C : CertTree) : Bool :=
  C.all (fun L => (neighbors n L).all (fun M => C.has M))

theorem closed_step {n : Nat} {C : CertTree} (h : closedB n C = true)
    {L M : List Nat} (hL : C.has L = true) (hMove : Move n L M) : C.has M = true := by
  have h1 := CertTree.lookup_all h hL
  exact (List.all_eq_true.mp h1) M (move_mem_neighbors hMove)

theorem closed_reach {n : Nat} {C : CertTree} (h : closedB n C = true)
    {L M : List Nat} (hL : C.has L = true) (hReach : Reach n L M) : C.has M = true := by
  induction hReach with
  | refl => exact hL
  | tail _ hMove ih => exact closed_step h ih hMove

theorem closed_irreversible {n : Nat} {C : CertTree} {L : List Nat}
    (hC : closedB n C = true) (hin : C.has L = true) (hout : C.has L.reverse = false) :
    ¬ Reversible n L := by
  intro hr
  have ht := closed_reach hC hin hr
  simp [hout] at ht

end MunizAppendix52
