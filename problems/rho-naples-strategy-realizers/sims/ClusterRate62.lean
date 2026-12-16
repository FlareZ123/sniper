import Std

namespace NaplesCluster62

/-- The gap of a surviving vacancy is the number of tokens before it. -/
def tokenCount (l : List Bool) : Nat := l.count true

def zeroGaps : List Bool → List Nat
  | [] => []
  | false :: t => 0 :: zeroGaps t
  | true :: t => (zeroGaps t).map Nat.succ

theorem tokenCount_append (a b : List Bool) :
    tokenCount (a ++ b) = tokenCount a + tokenCount b := by
  simp [tokenCount, List.count_append]

theorem zeroGaps_append (a b : List Bool) :
    zeroGaps (a ++ b) = zeroGaps a ++ (zeroGaps b).map (fun j => tokenCount a + j) := by
  induction a with
  | nil => simp [zeroGaps, tokenCount]
  | cons x a ih =>
    cases x
    · simp [zeroGaps, tokenCount, ih]
    · simp [zeroGaps, tokenCount, ih, List.map_append, List.map_map, Function.comp_def]
      congr 1
      intro j hj
      omega

/-- Delete one vacancy, preserving every other gap label, not merely the
number of occupied runs. -/
theorem zero_delete (a b : List Bool) :
    zeroGaps (a ++ false :: b) =
      zeroGaps a ++ tokenCount a :: (zeroGaps b).map (fun j => tokenCount a + j) ∧
    zeroGaps (a ++ b) =
      zeroGaps a ++ (zeroGaps b).map (fun j => tokenCount a + j) ∧
    tokenCount (a ++ false :: b) = tokenCount (a ++ b) := by
  simp [zeroGaps_append, zeroGaps, tokenCount]

/-- The unlabeled occupancy strings of an actual nearest move are obtained by
removing the bounding zero: the occupied run containing the request keeps
its size. A physical request splits that run into u ones, one request, v ones.
The selected side must have the bounding vacancy; the opposite side need not. -/
def NearestFirstStep (before after : List Bool) : Prop :=
  (∃ (a b : List Bool) (u v : Nat),
    before = a ++ [false] ++ List.replicate u true ++ [true] ++ List.replicate v true ++ b ∧
    after = a ++ [true] ++ List.replicate u true ++ List.replicate v true ++ b) ∨
  (∃ (a b : List Bool) (u v : Nat),
    before = a ++ List.replicate u true ++ [true] ++ List.replicate v true ++ [false] ++ b ∧
    after = a ++ List.replicate u true ++ List.replicate v true ++ [true] ++ b)

theorem nearest_first_deletes_zero {before after : List Bool}
    (h : NearestFirstStep before after) :
    ∃ a b : List Bool, before = a ++ false :: b ∧ after = a ++ b := by
  have hm (u v : Nat) : List.replicate u true ++ [true] ++ List.replicate v true =
      List.replicate (u+1+v) true := by
    change List.replicate u true ++ List.replicate 1 true ++ List.replicate v true = _
    rw [List.replicate_append_replicate, List.replicate_append_replicate]
  have hl (u v : Nat) : [true] ++ List.replicate u true ++ List.replicate v true =
      List.replicate (u+1+v) true := by
    change List.replicate 1 true ++ List.replicate u true ++ List.replicate v true = _
    rw [List.replicate_append_replicate, List.replicate_append_replicate, Nat.add_comm 1 u]
  have hr (u v : Nat) : List.replicate u true ++ List.replicate v true ++ [true] =
      List.replicate (u+1+v) true := by
    change List.replicate u true ++ List.replicate v true ++ List.replicate 1 true = _
    rw [List.replicate_append_replicate, List.replicate_append_replicate]
    congr 1
    omega
  rcases h with ⟨a,b,u,v,hb,ha⟩ | ⟨a,b,u,v,hb,ha⟩
  · refine ⟨a, List.replicate (u+1+v) true ++ b, ?_, ?_⟩
    · rw [hb]
      simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using
        congrArg (fun z => a ++ [false] ++ z ++ b) (hm u v)
    · rw [ha]
      simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using
        congrArg (fun z => a ++ z ++ b) (hl u v)
  · refine ⟨a ++ List.replicate (u+1+v) true,b,?_,?_⟩
    · rw [hb]
      simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using
        congrArg (fun z => a ++ z ++ [false] ++ b) (hm u v)
    · rw [ha]
      simpa only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append] using
        congrArg (fun z => a ++ z ++ b) (hr u v)

theorem nearest_first_gap_monotone {before after : List Bool}
    (h : NearestFirstStep before after) :
    tokenCount before = tokenCount after ∧
    ∀ j, j ∈ zeroGaps after → j ∈ zeroGaps before := by
  obtain ⟨a,b,rfl,rfl⟩ := nearest_first_deletes_zero h
  obtain ⟨h1,h2,h3⟩ := zero_delete a b
  refine ⟨h3,?_⟩
  intro j hj
  rw [h2] at hj
  rw [h1]
  simp only [List.mem_append, List.mem_cons] at *
  rcases hj with hj | hj
  · exact Or.inl hj
  · exact Or.inr (Or.inr hj)

/-- For actual physical locations, no other surviving vacancy is crossed. -/
def Nearest (vac : Nat → Prop) (x y : Nat) : Prop :=
  vac y ∧ ((y < x ∧ ∀ z, vac z → ¬ (y < z ∧ z < x)) ∨
           (x < y ∧ ∀ z, vac z → ¬ (x < z ∧ z < y)))

theorem survivor_same_side (vac : Nat → Prop) (x y z : Nat)
    (h : Nearest vac x y) (hz : vac z) (hzy : z ≠ y) (hzx : z ≠ x) :
    (x < z ↔ y < z) := by
  rcases h.2 with ⟨hxy,hn⟩ | ⟨hxy,hn⟩
  · have hh := hn z hz
    omega
  · have hh := hn z hz
    omega

def leftCount (tokens : List Nat) (z : Nat) : Nat :=
  (tokens.filter (fun t => t < z)).length

theorem physical_gap_preserved (vac : Nat → Prop) (x y z : Nat)
    (others : List Nat) (h : Nearest vac x y) (hz : vac z)
    (hzy : z ≠ y) (hzx : z ≠ x) :
    leftCount (x :: others) z = leftCount (y :: others) z := by
  have hside := survivor_same_side vac x y z h hz hzy hzx
  by_cases hx : x < z
  · have hy := hside.mp hx
    simp [leftCount, hx, hy]
  · have hy : ¬ y < z := fun hy => hx (hside.mpr hy)
    simp [leftCount, hx, hy]

/-- At most L deleted vacancies cannot exhaust L+1 distinct barrier candidates.
This list form supplies the exact finite pigeonhole estimate for a gap. -/
theorem surviving_candidate {a : Type} [DecidableEq a]
    (cand deleted : List a) (hn : cand.Nodup) (hl : deleted.length < cand.length) :
    ∃ x ∈ cand, x ∉ deleted := by
  apply Classical.byContradiction
  intro h
  have hsub : cand ⊆ deleted := by
    intro x hx
    apply Classical.byContradiction
    intro hnx
    exact h ⟨x,hx,hnx⟩
  exact Nat.not_lt_of_ge (List.Nodup.length_le_of_subset hn hsub) hl

/-- Arithmetic core of the single-cluster update in the compressed street.
The selected bounding left vacancy becomes the new left endpoint. -/
def deleteIndex (x j : Int) : Int := if j < x then j else j-1

theorem cluster_left_interval (b s x z : Int) (_hs : 1 ≤ s)
    (hx : b ≤ x ∧ x < b+s) :
    (b-1 ≤ z ∧ z < b+s-1) ↔
    z = b-1 ∨ ∃ j : Int, b ≤ j ∧ j < b+s ∧ j ≠ x ∧ z = deleteIndex x j := by
  constructor
  · intro hz
    by_cases h : z = b-1
    · exact Or.inl h
    · right
      by_cases hz' : z < x
      · exact ⟨z,by omega,by omega,by omega,by simp [deleteIndex,hz']⟩
      · refine ⟨z+1,by omega,by omega,by omega,?_⟩
        simp [deleteIndex, show ¬ z+1 < x by omega]
  · intro h
    rcases h with rfl | ⟨j,hb,hj,hne,rfl⟩
    · omega
    · unfold deleteIndex
      split <;> omega

theorem cluster_right_interval (b s x z : Int) (_hs : 1 ≤ s)
    (hx : b ≤ x ∧ x < b+s) :
    (b ≤ z ∧ z < b+s) ↔
    z = b+s-1 ∨ ∃ j : Int, b ≤ j ∧ j < b+s ∧ j ≠ x ∧ z = deleteIndex x j := by
  constructor
  · intro hz
    by_cases h : z = b+s-1
    · exact Or.inl h
    · right
      by_cases hz' : z < x
      · exact ⟨z,by omega,by omega,by omega,by simp [deleteIndex,hz']⟩
      · refine ⟨z+1,by omega,by omega,by omega,?_⟩
        simp [deleteIndex, show ¬ z+1 < x by omega]
  · intro h
    rcases h with rfl | ⟨j,hb,hj,hne,rfl⟩
    · omega
    · unfold deleteIndex
      split <;> omega

/-- Every shifted window transition is a column selection of one of two
bidiagonal matrices (with all-zero columns allowed). -/
theorem shifted_window_positive (s i j d : Int) (hi : 0 ≤ i ∧ i < s)
    (hj : 0 ≤ j ∧ j < s) (hd : 0 ≤ d)
    (h : j+d=i ∨ j+d=i-1) : 0 ≤ j+d ∧ j+d < s := by omega

theorem shifted_window_negative (s i j d : Int) (hi : 0 ≤ i ∧ i < s)
    (hj : 0 ≤ j ∧ j < s) (hd : d ≤ -1)
    (h : j+d=i ∨ j+d=i-1) :
    (0 ≤ j+d+1 ∧ j+d+1 < s) ∧ (j+d+1=i+1 ∨ j+d+1=i) := by omega

#print axioms zeroGaps_append
#print axioms zero_delete
#print axioms nearest_first_deletes_zero
#print axioms nearest_first_gap_monotone
#print axioms survivor_same_side
#print axioms physical_gap_preserved
#print axioms surviving_candidate
#print axioms cluster_left_interval
#print axioms cluster_right_interval
#print axioms shifted_window_positive
#print axioms shifted_window_negative

end NaplesCluster62
