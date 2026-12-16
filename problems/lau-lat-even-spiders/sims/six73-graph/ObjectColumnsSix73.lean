import GraphModel73

namespace SixGraph73
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Disjoint actual objects: the hub, six edges per leg, six vertices per leg. -/
inductive Object where
  | hub
  | edge (i j : Nat)
  | vertex (i j : Nat)
  deriving DecidableEq, Repr

def ValidObject (k : Nat) : Object → Prop
  | .hub => True
  | .edge i j => i < k ∧ j < 6
  | .vertex i j => i < k ∧ j < 6

def columnObject (j i : Nat) : Object :=
  if j < 6 then .edge i j else .vertex i (j-6)

def weightedSlots : List Nat := [0,10,8,2,4,6,7,1,3,5,9,11]

def objects (k : Nat) : List Object :=
  .hub :: weightedSlots.flatMap (fun j => (List.range k).map (columnObject j))

theorem weightedSlots_mem (j : Nat) : j ∈ weightedSlots ↔ j < 12 := by
  simp [weightedSlots]
  omega

theorem weightedSlots_nodup : weightedSlots.Nodup := by decide

theorem columnObject_injective {j j' i i' : Nat}
    (he : columnObject j i = columnObject j' i') : j = j' ∧ i = i' := by
  by_cases h : j < 6 <;> by_cases h' : j' < 6
  all_goals simp [columnObject,h,h'] at he
  all_goals constructor <;> omega

theorem columnObject_ne_hub (j i : Nat) : columnObject j i ≠ .hub := by
  unfold columnObject
  split <;> simp

theorem object_column_nodup (k j : Nat) :
    ((List.range k).map (columnObject j)).Nodup := by
  apply List.pairwise_map.mpr
  exact List.nodup_range.imp_of_mem (by
    intro a b _ _ hne he
    exact hne (columnObject_injective he).2)

theorem objects_nodup (k : Nat) : (objects k).Nodup := by
  apply List.nodup_cons.mpr
  constructor
  · intro hm
    obtain ⟨j,_,hm⟩ := List.mem_flatMap.mp hm
    obtain ⟨i,_,he⟩ := List.mem_map.mp hm
    exact columnObject_ne_hub j i he
  · apply List.pairwise_flatMap.mpr
    constructor
    · intro j _
      exact object_column_nodup k j
    · exact weightedSlots_nodup.imp_of_mem (by
        intro j j' _ _ hne x hx y hy he
        obtain ⟨i,_,hx⟩ := List.mem_map.mp hx
        obtain ⟨i',_,hy⟩ := List.mem_map.mp hy
        exact hne (columnObject_injective (hx.trans (he.trans hy.symm))).1)

theorem mem_objects_iff_valid (k : Nat) (x : Object) :
    x ∈ objects k ↔ ValidObject k x := by
  constructor
  · intro hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      trivial
    · obtain ⟨j,hj,hx⟩ := List.mem_flatMap.mp hx
      obtain ⟨i,hi,he⟩ := List.mem_map.mp hx
      have hj' := (weightedSlots_mem j).mp hj
      have hi' := List.mem_range.mp hi
      rw [← he]
      by_cases h : j < 6
      · simpa [columnObject,h,ValidObject] using And.intro hi' h
      · simp only [columnObject,h,ite_false,ValidObject]
        exact ⟨hi',by omega⟩
  · intro hx
    cases x with
    | hub => exact List.mem_cons_self
    | edge i j =>
      apply List.mem_cons_of_mem
      apply List.mem_flatMap.mpr
      refine ⟨j,(weightedSlots_mem j).mpr (by have := hx.2; omega),?_⟩
      apply List.mem_map.mpr
      exact ⟨i,List.mem_range.mpr hx.1,by simp [columnObject,hx.2]⟩
    | vertex i j =>
      apply List.mem_cons_of_mem
      apply List.mem_flatMap.mpr
      refine ⟨j+6,(weightedSlots_mem (j+6)).mpr (by have := hx.2; omega),?_⟩
      apply List.mem_map.mpr
      exact ⟨i,List.mem_range.mpr hx.1,by simp [columnObject]⟩

theorem objects_length (k : Nat) : (objects k).length = 12*k+1 := by
  simp only [objects,weightedSlots,List.flatMap_cons,List.flatMap_nil,
    List.length_cons,List.length_append,List.length_map,List.length_range,List.length_nil]
  omega

#print axioms objects_nodup
#print axioms mem_objects_iff_valid
#print axioms objects_length
end SixGraph73
