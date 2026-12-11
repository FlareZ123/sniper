import GossipScope45

/-! Weighted degree-deficiency strengthening of the binary-history collision
lemma. The graph-theoretic multi-separator and asymptotic passage are
proved in the companion manuscript. -/
namespace GossipScope45

open List

theorem dedup_cons_length {a : Type} [BEq a] [LawfulBEq a]
    (x : a) (xs : List a) :
    (x::xs).eraseDups.length = xs.eraseDups.length + (if x ∈ xs then 0 else 1) := by
  by_cases h : x ∈ xs
  · have hs : (x::xs).eraseDups ⊆ xs.eraseDups := by
      intro y hy
      rw [mem_eraseDups] at hy ⊢
      rcases mem_cons.mp hy with e|e
      · subst y; exact h
      · exact e
    have hs' : xs.eraseDups ⊆ (x::xs).eraseDups := by
      intro y hy
      rw [mem_eraseDups] at hy ⊢
      exact mem_cons.mpr (Or.inr hy)
    simp [h]
    exact Nat.le_antisymm ((dedup_nodup _).length_le_of_subset hs)
      ((dedup_nodup _).length_le_of_subset hs')
  · have hn : (x::xs.eraseDups).Nodup := nodup_cons.mpr ⟨by simpa using h,dedup_nodup _⟩
    have hs : (x::xs).eraseDups ⊆ x::xs.eraseDups := by
      intro y hy
      rw [mem_eraseDups] at hy
      simpa only [mem_cons,mem_eraseDups] using hy
    have hs' : (x::xs.eraseDups) ⊆ (x::xs).eraseDups := by
      intro y hy
      rw [mem_eraseDups]
      simpa only [mem_cons,mem_eraseDups] using hy
    have he := Nat.le_antisymm ((dedup_nodup _).length_le_of_subset hs) (hn.length_le_of_subset hs')
    simpa [h] using he

-- A sublist of histories already containing collisions forces at least
-- that much total multiplicity loss in the full endpoint list.
theorem deficit_sublist {a : Type} [BEq a] [LawfulBEq a]
    {xs ys : List a} (h : xs.Sublist ys) :
    ys.eraseDups.length + xs.length ≤ ys.length + xs.eraseDups.length := by
  induction h with
  | slnil => simp
  | cons x h ih =>
    rw [dedup_cons_length,List.length_cons]
    split <;> omega
  | @cons_cons xs ys x h ih =>
    rw [dedup_cons_length,dedup_cons_length,List.length_cons,List.length_cons]
    by_cases h₁ : x ∈ xs
    · have h₂ := h.subset h₁
      simp [h₁,h₂]; omega
    · by_cases h₂ : x ∈ ys <;> simp [h₁,h₂] <;> omega

variable {n : Nat}

-- All-wait and exactly-one-move histories in the order induced by endpoints.
def singles : List (Round n) -> Fin n -> List (Fin n)
  | [], x => [x]
  | r::rs, x => singles rs x ++ [r.step x]

theorem wait_reach (rs : List (Round n)) (x : Fin n) : Reach rs x x := by
  induction rs with
  | nil => exact (reach_nil x x).mpr rfl
  | cons r rs ih => exact (reach_cons r rs x x).mpr (Or.inl ih)

theorem singles_sublist (rs : List (Round n)) (x : Fin n) :
    (singles rs x).Sublist (endpoints rs x) := by
  induction rs with
  | nil => simp [singles,endpoints]
  | cons r rs ih =>
    exact ih.append (singleton_sublist.mpr (wait_reach rs (r.step x)))

theorem singles_length (rs : List (Round n)) (x : Fin n) :
    (singles rs x).length = rs.length+1 := by
  induction rs with
  | nil => simp [singles]
  | cons r rs ih => simp [singles,ih,Nat.add_assoc]

theorem singles_mem (rs : List (Round n)) (x y : Fin n) :
    y ∈ singles rs x ↔ y = x ∨ ∃ r ∈ rs, y = r.step x := by
  induction rs with
  | nil => simp [singles]
  | cons r rs ih => simp [singles,ih,or_assoc,eq_comm]; grind

-- neighbors can be the exact duplicate-free neighbor list of x in the
-- whole support graph. Idle rounds need not be represented in that list.
theorem block_deficit (rs : List (Round n)) (x : Fin n) (neighbors : List (Fin n))
    (h : ∀ r ∈ rs, r.step x = x ∨ r.step x ∈ neighbors) :
    (endpoints rs x).eraseDups.length + (rs.length-neighbors.length) ≤ 2^rs.length := by
  have sub : (singles rs x).eraseDups ⊆ x::neighbors := by
    intro y hy
    rw [mem_eraseDups,singles_mem] at hy
    rcases hy with e|⟨r,hr,e⟩
    · exact mem_cons.mpr (Or.inl e)
    · rcases h r hr with hh|hh
      · exact mem_cons.mpr (Or.inl (e.trans hh))
      · exact mem_cons.mpr (Or.inr (e.symm ▸ hh))
  have cap := (dedup_nodup _).length_le_of_subset sub
  have hf := deficit_sublist (singles_sublist rs x)
  rw [singles_length,endpoints_length] at hf
  simp only [length_cons] at cap
  have capFull := (dedup_nodup (endpoints rs x)).length_le_of_subset (fun y hy => (mem_eraseDups.mp hy))
  rw [endpoints_length] at capFull
  omega

-- Integer weights w_i are actual knowledge cardinalities (or any
-- nonnegative weights) with common prefix cap P. Degrees are support degrees.
structure DegreeWeight where
  degree : Nat
  weight : Nat

def totalWeight (xs : List DegreeWeight) : Nat := (xs.map DegreeWeight.weight).sum
def excess (xs : List DegreeWeight) : Nat := (xs.map (fun x => x.degree-2)).sum
def loss (k : Nat) (xs : List DegreeWeight) : Nat := (xs.map (fun x => (k-x.degree)*x.weight)).sum

theorem degree_weight_scalar (k P : Nat) (x : DegreeWeight) (h : x.weight ≤ P) :
    (k-2)*x.weight ≤ (k-x.degree)*x.weight + P*(x.degree-2) := by
  have hs : k-2 ≤ (k-x.degree)+(x.degree-2) := by omega
  have hm := Nat.mul_le_mul_right x.weight hs
  rw [Nat.add_mul] at hm
  have hp := Nat.mul_le_mul_left (x.degree-2) h
  rw [Nat.mul_comm (x.degree-2) P] at hp
  omega

theorem weighted_deficiency (k P : Nat) (xs : List DegreeWeight)
    (h : ∀ x ∈ xs, x.weight ≤ P) :
    (k-2)*totalWeight xs ≤ loss k xs + P*excess xs := by
  induction xs with
  | nil => simp [totalWeight,loss,excess]
  | cons x xs ih =>
    have hs := degree_weight_scalar k P x (h x (by simp))
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [totalWeight,loss,excess,List.map_cons,List.sum_cons] at *
    rw [Nat.mul_add,Nat.mul_add]
    omega

-- The exact final mass inequality after weighting distinct block endpoint
-- counts and applying the prefix cap. Each count is a count of DISTINCT
-- endpoints; multiplicity has already been removed by block_deficit.
structure EndpointWeight extends DegreeWeight where
  count : Nat

def nextMass (xs : List EndpointWeight) : Nat := (xs.map (fun x => x.weight*x.count)).sum

theorem weighted_block_loss (k P : Nat) (xs : List EndpointWeight)
    (hcap : ∀ x ∈ xs, x.weight ≤ P)
    (hcount : ∀ x ∈ xs, x.count+(k-x.degree) ≤ 2^k) :
    nextMass xs + (k-2)*totalWeight (xs.map EndpointWeight.toDegreeWeight) ≤
      2^k*totalWeight (xs.map EndpointWeight.toDegreeWeight) +
      P*excess (xs.map EndpointWeight.toDegreeWeight) := by
  induction xs with
  | nil => simp [nextMass,totalWeight,excess]
  | cons x xs ih =>
    have hs := degree_weight_scalar k P x.toDegreeWeight (hcap x (by simp))
    have ht := ih (fun y hy => hcap y (by simp [hy])) (fun y hy => hcount y (by simp [hy]))
    have hc := Nat.mul_le_mul_right x.weight (hcount x (by simp))
    rw [Nat.add_mul] at hc
    simp only [nextMass,totalWeight,excess,List.map_cons,List.sum_cons] at *
    rw [Nat.mul_add,Nat.mul_add,Nat.mul_add]
    have he : x.count*x.weight=x.weight*x.count := Nat.mul_comm _ _
    omega

#print axioms dedup_cons_length
#print axioms deficit_sublist
#print axioms singles_sublist
#print axioms block_deficit
#print axioms weighted_deficiency
#print axioms weighted_block_loss
end GossipScope45
