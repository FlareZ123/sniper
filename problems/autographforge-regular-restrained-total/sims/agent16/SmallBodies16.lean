import PairCycleGeneral16
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SmallBodies16
open HubModulesGeneral16 HubFamilyGeneral16 HubFamilyGeneral16.Vertex PairCycleGeneral16
def rows9 : List (List Nat) := [[3, 9, 10, 12, 13], [2, 4, 7, 11, 12], [1, 6, 7, 8, 13], [0, 6, 8, 9, 11], [1, 6, 7, 8, 10], [9, 10, 11, 12, 13], [2, 3, 4, 8, 13], [1, 2, 4, 9, 10], [2, 3, 4, 6, 11], [0, 3, 5, 7, 10], [0, 4, 5, 7, 9], [1, 3, 5, 8, 12], [0, 1, 5, 11, 13], [0, 2, 5, 6, 12]]
def H9 (x y : Fin 14) : Bool := (rows9[x.val]!).contains y.val

instance spec9 : BodySpec (Fin 14) where
  verts := List.finRange 14
  half := 7
  H := H9
  parity := fun x => x.val%2 == 1
  triple := [0, 1, 2]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half9 : half (Fin 14) = 7 := rfl
theorem exact9 (n : Nat) :
    let d := half (Fin 14)+2
    (verts n d (Fin 14)).Nodup ∧ (∀ v : V n d (Fin 14), v ∈ verts n d (Fin 14)) ∧
    (verts n d (Fin 14)).length = 2*(n+1)+(2*half (Fin 14)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 14), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 14), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 14), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 14), Reach v w) ∧
    (∃ S : V n d (Fin 14) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 14) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 14) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 14) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 14) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 14) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 14) n
#print axioms half9
#print axioms spec9
#print axioms exact9
def H10 (x y : Fin 16) : Bool := ([1, 2, 7, 9, 14, 15] : List Nat).contains ((y.val+16-x.val)%16)

instance spec10 : BodySpec (Fin 16) where
  verts := List.finRange 16
  half := 8
  H := H10
  parity := fun x => x.val%2 == 1
  triple := [0, 1, 2]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half10 : half (Fin 16) = 8 := rfl
theorem exact10 (n : Nat) :
    let d := half (Fin 16)+2
    (verts n d (Fin 16)).Nodup ∧ (∀ v : V n d (Fin 16), v ∈ verts n d (Fin 16)) ∧
    (verts n d (Fin 16)).length = 2*(n+1)+(2*half (Fin 16)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 16), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 16), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 16), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 16), Reach v w) ∧
    (∃ S : V n d (Fin 16) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 16) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 16) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 16) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 16) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 16) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 16) n
#print axioms half10
#print axioms spec10
#print axioms exact10
def H11 (x y : Fin 18) : Bool := ([1, 2, 7, 9, 11, 16, 17] : List Nat).contains ((y.val+18-x.val)%18)

instance spec11 : BodySpec (Fin 18) where
  verts := List.finRange 18
  half := 9
  H := H11
  parity := fun x => x.val%2 == 1
  triple := [0, 1, 2]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half11 : half (Fin 18) = 9 := rfl
theorem exact11 (n : Nat) :
    let d := half (Fin 18)+2
    (verts n d (Fin 18)).Nodup ∧ (∀ v : V n d (Fin 18), v ∈ verts n d (Fin 18)) ∧
    (verts n d (Fin 18)).length = 2*(n+1)+(2*half (Fin 18)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 18), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 18), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 18), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 18), Reach v w) ∧
    (∃ S : V n d (Fin 18) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 18) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 18) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 18) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 18) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 18) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 18) n
#print axioms half11
#print axioms spec11
#print axioms exact11
def H12 (x y : Fin 20) : Bool := ([1, 2, 3, 9, 11, 17, 18, 19] : List Nat).contains ((y.val+20-x.val)%20)

instance spec12 : BodySpec (Fin 20) where
  verts := List.finRange 20
  half := 10
  H := H12
  parity := fun x => x.val%2 == 1
  triple := [0, 2, 7]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half12 : half (Fin 20) = 10 := rfl
theorem exact12 (n : Nat) :
    let d := half (Fin 20)+2
    (verts n d (Fin 20)).Nodup ∧ (∀ v : V n d (Fin 20), v ∈ verts n d (Fin 20)) ∧
    (verts n d (Fin 20)).length = 2*(n+1)+(2*half (Fin 20)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 20), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 20), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 20), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 20), Reach v w) ∧
    (∃ S : V n d (Fin 20) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 20) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 20) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 20) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 20) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 20) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 20) n
#print axioms half12
#print axioms spec12
#print axioms exact12
def H13 (x y : Fin 22) : Bool := ([1, 2, 3, 8, 11, 14, 19, 20, 21] : List Nat).contains ((y.val+22-x.val)%22)

instance spec13 : BodySpec (Fin 22) where
  verts := List.finRange 22
  half := 11
  H := H13
  parity := fun x => x.val%2 == 1
  triple := [0, 1, 8]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half13 : half (Fin 22) = 11 := rfl
theorem exact13 (n : Nat) :
    let d := half (Fin 22)+2
    (verts n d (Fin 22)).Nodup ∧ (∀ v : V n d (Fin 22), v ∈ verts n d (Fin 22)) ∧
    (verts n d (Fin 22)).length = 2*(n+1)+(2*half (Fin 22)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 22), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 22), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 22), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 22), Reach v w) ∧
    (∃ S : V n d (Fin 22) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 22) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 22) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 22) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 22) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 22) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 22) n
#print axioms half13
#print axioms spec13
#print axioms exact13
def H14 (x y : Fin 24) : Bool := ([1, 2, 3, 4, 8, 16, 20, 21, 22, 23] : List Nat).contains ((y.val+24-x.val)%24)

instance spec14 : BodySpec (Fin 24) where
  verts := List.finRange 24
  half := 12
  H := H14
  parity := fun x => x.val%2 == 1
  triple := [0, 2, 13]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half14 : half (Fin 24) = 12 := rfl
theorem exact14 (n : Nat) :
    let d := half (Fin 24)+2
    (verts n d (Fin 24)).Nodup ∧ (∀ v : V n d (Fin 24), v ∈ verts n d (Fin 24)) ∧
    (verts n d (Fin 24)).length = 2*(n+1)+(2*half (Fin 24)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 24), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 24), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 24), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 24), Reach v w) ∧
    (∃ S : V n d (Fin 24) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 24) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 24) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 24) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 24) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 24) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 24) n
#print axioms half14
#print axioms spec14
#print axioms exact14
def H15 (x y : Fin 26) : Bool := ([1, 2, 3, 4, 9, 13, 17, 22, 23, 24, 25] : List Nat).contains ((y.val+26-x.val)%26)

instance spec15 : BodySpec (Fin 26) where
  verts := List.finRange 26
  half := 13
  H := H15
  parity := fun x => x.val%2 == 1
  triple := [0, 1, 9]
  verts_nodup := by decide
  verts_complete := by decide
  verts_length := by decide
  H_irreflexive := by decide
  H_symmetric := by decide
  body_degree := by decide
  parity_degree := by decide
  common_neighbour := by decide
  both_halves := by decide
  triple_dominates := by decide
  triple_meets_halves := by decide
  body_nonisolate_after_triple := by decide
  triple_filter_count := by decide
  body_has_neighbor := by decide

/-- The parameterized family uses this concrete kernel-checked body. -/
theorem half15 : half (Fin 26) = 13 := rfl
theorem exact15 (n : Nat) :
    let d := half (Fin 26)+2
    (verts n d (Fin 26)).Nodup ∧ (∀ v : V n d (Fin 26), v ∈ verts n d (Fin 26)) ∧
    (verts n d (Fin 26)).length = 2*(n+1)+(2*half (Fin 26)+2)*(d*(n+1)) ∧
    (∀ v w : V n d (Fin 26), Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d (Fin 26), ¬ Adj endpoint v v) ∧ (∀ v : V n d (Fin 26), Degree endpoint v d) ∧
    (∀ v w : V n d (Fin 26), Reach v w) ∧
    (∃ S : V n d (Fin 26) → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 26) → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 26) → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d (Fin 26) → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d (Fin 26) → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d (Fin 26) → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := PairCycleGeneral16.family_exact (B:=Fin 26) n
#print axioms half15
#print axioms spec15
#print axioms exact15
end SmallBodies16
