import Scalar39DP

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- One entry for each indexed k-subset, not one per distinct residue or sum.
    Inclusion and omission are disjoint choices even for duplicate labels. -/
def indexedSums : List Nat → Nat → List Nat
  | [], k => if k=0 then [0] else []
  | x::xs, k => if k=0 then indexedSums xs 0 else
      indexedSums xs k ++ (indexedSums xs (k-1)).map (fun y => (x+y)%11)

def countAt (xs : List Nat) (k y : Nat) : Nat := (indexedSums xs k).count y

theorem indexedSums_bound (xs : List Nat) (k : Nat) : ∀ y∈indexedSums xs k,y<11 := by
  induction xs generalizing k with
  | nil => simp [indexedSums]
  | cons x xs ih =>
    unfold indexedSums
    split
    · exact ih 0
    · intro y h
      rcases List.mem_append.mp h with h|h
      · exact ih k y h
      · obtain ⟨z,hz,rfl⟩ := List.mem_map.mp h
        exact Nat.mod_lt _ (by decide)

theorem count_shift (xs : List Nat) (x y : Nat) (hy:y<11)
    (hx : ∀ z∈xs,z<11) :
    (xs.map (fun z => (x+z)%11)).count y = xs.count ((y+11-x%11)%11) := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    have hz := hx z (by simp)
    have he : (x+z)%11 = y ↔ z=(y+11-x%11)%11 := by omega
    simp only [List.map_cons,List.count_cons,ih (fun t ht => hx t (by simp [ht]))]
    rw [show ((x+z)%11 == y) = (z == (y+11-x%11)%11) from Bool.eq_iff_iff.mpr (beq_iff_eq.trans (he.trans beq_iff_eq.symm))]

theorem countAt_step (x : Nat) (xs : List Nat) (k y : Nat) (hy:y<11) :
    countAt (x::xs) k y = countAt xs k y + (if k=0 then 0 else countAt xs (k-1) ((y+11-x%11)%11)) := by
  unfold countAt
  by_cases hk:k=0
  · subst k; simp [indexedSums]
  · simp only [indexedSums,if_neg hk,List.count_append]
    rw [count_shift _ _ _ hy (indexedSums_bound xs (k-1))]

def packedRec : List Nat → Nat
  | [] => 1
  | x::xs => addIndex x (packedRec xs)

theorem initialValid : PackedValid 121 440 1 := by
  constructor
  · decide
  · intro i hi
    by_cases h : i=0
    · subst i; decide
    · have hp : 1<256^i := by
        have hh := Nat.pow_le_pow_right (n:=256) (by decide) (show 1≤i by omega)
        change 256≤256^i at hh
        omega
      simp [byte,Nat.div_eq_of_lt hp]

theorem initialLane (k y : Nat) (hk:k<40) (hy:y<11) : lane 1 k y = countAt [] k y % 121 := by
  by_cases h : 11*k+y=0
  · have hk' : k=0 := by omega
    have hy' : y=0 := by omega
    subst k; subst y; decide
  · have hp : 1<256^(11*k+y) := by
      have hh := Nat.pow_le_pow_right (n:=256) (by decide) (show 1≤11*k+y by omega)
      change 256≤256^(11*k+y) at hh
      omega
    unfold lane countAt
    rw [Nat.mod_eq_of_lt hy,Nat.div_eq_of_lt hp]
    by_cases h0:k=0
    · subst k; have hy' : y≠0 := by omega
      simp [indexedSums,hy',Ne.symm hy']
    · simp [indexedSums,h0]

/-- Exact semantics of every lane of the low-digit modular DP. -/
theorem packedRec_correct (xs : List Nat) : PackedValid 121 440 (packedRec xs) ∧
    ∀ k<40,∀ y<11,lane (packedRec xs) k y = countAt xs k y % 121 := by
  induction xs with
  | nil => exact ⟨initialValid,fun k hk y hy => initialLane k y hk hy⟩
  | cons x xs ih =>
    refine ⟨addIndex_valid x _ ih.1,?_⟩
    intro k hk y hy
    rw [packedRec,addIndex_lanes _ _ _ _ ih.1 hk hy,countAt_step _ _ _ _ hy,ih.2 _ hk _ hy]
    by_cases hz : k=0
    · simp [hz,Nat.mod_mod]
    · rw [if_neg hz,if_neg hz,ih.2 _ (by omega) _ (Nat.mod_lt _ (by decide))]
      exact (Nat.add_mod _ _ _).symm

theorem foldl_packedRec (xs ys : List Nat) : xs.foldl (fun rows x => addIndex x rows) (packedRec ys) = packedRec (xs.reverse ++ ys) := by
  induction xs generalizing ys with
  | nil => rfl
  | cons x xs ih =>
    rw [List.foldl_cons,show addIndex x (packedRec ys)=packedRec (x::ys) by rfl,ih]
    simp [List.reverse_cons,List.append_assoc]

theorem lowRows_correct (a : List Nat) : PackedValid 121 440 (lowRows a) ∧
    ∀ k<40,∀ y<11,lane (lowRows a) k y = countAt (labels a).reverse k y %121 := by
  have h := foldl_packedRec (labels a) []
  simp only [packedRec,List.append_nil] at h
  unfold lowRows
  rw [h]
  exact packedRec_correct _

#print axioms count_shift
#print axioms packedRec_correct
#print axioms lowRows_correct
end Scalar39Agent50
