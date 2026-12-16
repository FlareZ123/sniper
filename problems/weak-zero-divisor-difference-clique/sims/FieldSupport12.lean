import Std

namespace FieldSupport12

/-- The only field facts used by the support theorem are nontriviality and
    the absence of nonzero zero-products. Coordinates may have different types. -/
structure FactorData (n : Nat) where
  F : Fin n → Type
  z : (i : Fin n) → F i
  o : (i : Fin n) → F i
  mul : (i : Fin n) → F i → F i → F i
  one_ne_zero : ∀ i, o i ≠ z i
  zero_product : ∀ i a b, mul i a b = z i ↔ a = z i ∨ b = z i

namespace FactorData

variable {n : Nat} (D : FactorData n)
abbrev Elem := (i : Fin n) → D.F i

def zero (x : D.Elem) : Prop := ∀ i, x i = D.z i
def prodZero (x y : D.Elem) : Prop := ∀ i, D.mul i (x i) (y i) = D.z i
def vertex (x : D.Elem) : Prop := ¬ D.zero x ∧ ∃ i, x i = D.z i
def weak (x y : D.Elem) : Prop := ∃ r s : D.Elem,
  ¬ D.zero r ∧ ¬ D.zero s ∧ D.prodZero x r ∧ D.prodZero y s ∧ D.prodZero r s
def edge (x y : D.Elem) : Prop := x ≠ y ∧ D.vertex x ∧ D.vertex y ∧ D.weak x y ∧ ¬ D.prodZero x y

def unitAt (i : Fin n) : D.Elem := fun j => if j = i then D.o j else D.z j

theorem nonzero_at (i : Fin n) : ¬ D.zero (D.unitAt i) := by
  intro h
  exact D.one_ne_zero i (by simpa [unitAt] using h i)

theorem unitAt_prodZero_iff (x : D.Elem) (i : Fin n) :
    D.prodZero x (D.unitAt i) ↔ x i = D.z i := by
  constructor
  · intro h
    have H := (D.zero_product i (x i) (D.unitAt i i)).mp (h i)
    rcases H with H|H
    · exact H
    · exact False.elim (D.one_ne_zero i (by simpa [unitAt] using H))
  · intro h j
    apply (D.zero_product j _ _).mpr
    by_cases hj : j = i
    · subst j; exact Or.inl h
    · exact Or.inr (by simp [unitAt,hj])

theorem ordinary_iff (x y : D.Elem) :
    D.prodZero x y ↔ ∀ i, x i = D.z i ∨ y i = D.z i := by
  exact ⟨fun h i => (D.zero_product i _ _).mp (h i),
    fun h i => (D.zero_product i _ _).mpr (h i)⟩

theorem weak_iff (x y : D.Elem) :
    D.weak x y ↔ ∃ i j : Fin n, i ≠ j ∧ x i = D.z i ∧ y j = D.z j := by
  classical
  constructor
  · rintro ⟨r,s,hr,hs,hxr,hys,hrs⟩
    obtain ⟨i,hi⟩ := Classical.not_forall.mp hr
    obtain ⟨j,hj⟩ := Classical.not_forall.mp hs
    have hij : i ≠ j := by
      intro h; subst j
      rcases (D.ordinary_iff r s).mp hrs i with h|h
      · exact hi h
      · exact hj h
    exact ⟨i,j,hij,((D.ordinary_iff x r).mp hxr i).resolve_right hi,
      ((D.ordinary_iff y s).mp hys j).resolve_right hj⟩
  · rintro ⟨i,j,hij,hi,hj⟩
    refine ⟨D.unitAt i,D.unitAt j,D.nonzero_at i,D.nonzero_at j,
      (D.unitAt_prodZero_iff x i).mpr hi,(D.unitAt_prodZero_iff y j).mpr hj,?_⟩
    apply (D.ordinary_iff _ _).mpr
    intro k
    by_cases hk : k = i
    · subst k; exact Or.inr (by simp [unitAt,hij])
    · exact Or.inl (by simp [unitAt,hk])

theorem nonzero_prod_iff (x y : D.Elem) :
    ¬ D.prodZero x y ↔ ∃ i, x i ≠ D.z i ∧ y i ≠ D.z i := by
  classical
  rw [D.ordinary_iff]
  constructor
  · intro h
    obtain ⟨i,hi⟩ := Classical.not_forall.mp h
    exact ⟨i,fun H => hi (Or.inl H),fun H => hi (Or.inr H)⟩
  · rintro ⟨i,hi,hj⟩ H
    exact (H i).elim hi hj

/-- Exact literal difference-edge relation before deleting isolated vertices. -/
theorem difference_edge_iff (x y : D.Elem) : D.edge x y ↔
    x ≠ y ∧ D.vertex x ∧ D.vertex y ∧
    (∃ i j : Fin n, i ≠ j ∧ x i = D.z i ∧ y j = D.z j) ∧
    (∃ i, x i ≠ D.z i ∧ y i ≠ D.z i) := by
  unfold edge
  rw [D.weak_iff,D.nonzero_prod_iff]

/-- Distinct supports imply the weak condition, provided both are zero-divisors. -/
theorem weak_of_distinct_support (x y : D.Elem)
    (hx : D.vertex x) (hy : D.vertex y)
    (h : ¬ ∀ i, x i = D.z i ↔ y i = D.z i) : D.weak x y := by
  classical
  apply Classical.byContradiction
  intro hW
  have hn := fun i j (hi : x i = D.z i) (hj : y j = D.z j) =>
    (Classical.byContradiction (fun hij => hW ((D.weak_iff x y).mpr ⟨i,j,hij,hi,hj⟩)) : i = j)
  obtain ⟨a,ha⟩ := hx.2
  obtain ⟨b,hb⟩ := hy.2
  apply h
  intro i
  constructor
  · intro hi
    have hh := hn i b hi hb
    rw [hh]; exact hb
  · intro hi
    have hh := hn a i ha hi
    rw [← hh]; exact ha

theorem different_support_edge (x y : D.Elem)
    (hx : D.vertex x) (hy : D.vertex y)
    (h : ¬ ∀ i, x i = D.z i ↔ y i = D.z i) : D.edge x y ↔
    ∃ i, x i ≠ D.z i ∧ y i ≠ D.z i := by
  have hxy : x ≠ y := by intro e; subst y; exact h (fun _ => Iff.rfl)
  simp [edge,hxy,hx,hy,D.weak_of_distinct_support x y hx hy h,D.nonzero_prod_iff]

theorem same_support_edge (x y : D.Elem)
    (hx : D.vertex x) (hy : D.vertex y) (hne : x ≠ y)
    (h : ∀ i, x i = D.z i ↔ y i = D.z i) : D.edge x y ↔
    ∃ i j : Fin n, i ≠ j ∧ x i = D.z i ∧ x j = D.z j := by
  classical
  obtain ⟨a,ha⟩ := Classical.not_forall.mp hx.1
  have hn : ¬ D.prodZero x y := (D.nonzero_prod_iff x y).mpr
    ⟨a,ha,fun H => ha ((h a).mpr H)⟩
  constructor
  · intro H
    obtain ⟨i,j,hij,hi,hj⟩ := (D.weak_iff x y).mp H.2.2.2.1
    exact ⟨i,j,hij,hi,(h j).mpr hj⟩
  · rintro ⟨i,j,hij,hi,hj⟩
    exact ⟨hne,hx,hy,(D.weak_iff x y).mpr ⟨i,j,hij,hi,(h j).mp hj⟩,hn⟩

/-- A coatom supported everywhere except k. -/
def coatom (k : Fin n) : D.Elem := fun j => if j = k then D.z j else D.o j

theorem coatom_zero_iff (k j : Fin n) : D.coatom k j = D.z j ↔ j = k := by
  by_cases h : j = k
  · simp [coatom,h]
  · simp [coatom,h,D.one_ne_zero]

theorem third_index (hn : 3 ≤ n) (i j : Fin n) : ∃ k : Fin n, k ≠ i ∧ k ≠ j := by
  have h0 : 0 < n := by omega
  have h1 : 1 < n := by omega
  have h2 : 2 < n := by omega
  let a : Fin n := ⟨0,h0⟩
  let b : Fin n := ⟨1,h1⟩
  let c : Fin n := ⟨2,h2⟩
  have ab : a ≠ b := by intro h; have H := congrArg Fin.val h; simp [a,b] at H
  have ac : a ≠ c := by intro h; have H := congrArg Fin.val h; simp [a,c] at H
  have bc : b ≠ c := by intro h; have H := congrArg Fin.val h; simp [b,c] at H
  by_cases ha : a = i ∨ a = j
  · by_cases hb : b = i ∨ b = j
    · refine ⟨c,?_,?_⟩ <;> intro H <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;> simp_all
    · exact ⟨b,by grind,by grind⟩
  · exact ⟨a,by grind,by grind⟩

theorem no_isolates (hn : 3 ≤ n) (x : D.Elem) (hx : D.vertex x) :
    ∃ y : D.Elem, D.edge x y := by
  classical
  obtain ⟨i,hi⟩ := Classical.not_forall.mp hx.1
  obtain ⟨j,hj⟩ := hx.2
  obtain ⟨k,hki,hkj⟩ := third_index hn i j
  let y := D.coatom k
  have hiy : y i ≠ D.z i := fun H => hki ((D.coatom_zero_iff k i).mp H).symm
  have hjy : y j ≠ D.z j := fun H => hkj ((D.coatom_zero_iff k j).mp H).symm
  have hy : D.vertex y := ⟨fun H => hiy (H i),⟨k,(D.coatom_zero_iff k k).mpr rfl⟩⟩
  exact ⟨y,(D.different_support_edge x y hx hy (fun H => hjy ((H j).mp hj))).mpr ⟨i,hi,hiy⟩⟩

#print axioms ordinary_iff
#print axioms weak_iff
#print axioms difference_edge_iff
#print axioms different_support_edge
#print axioms same_support_edge
#print axioms no_isolates
end FactorData
end FieldSupport12
