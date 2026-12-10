import Std

/-! Core certificates for the divisible-remainder construction. The group
palettes are specified by the accompanying manuscript. These theorems check
cyclic label assignment, residual block arithmetic, and the complete Latin
lift from a group palette certificate to a proper near-interval matrix. -/
namespace DivisibleNearInterval111

theorem close_mod {a b k : Nat} (h : a % k = b % k)
    (hab : a < b+k) (hba : b < a+k) : a=b := by
  have ha := Nat.mod_add_div a k
  have hb := Nat.mod_add_div b k
  have hq : a/k=b/k := by
    rcases Nat.lt_trichotomy (a/k) (b/k) with hh | hh | hh
    · have hp := Nat.mul_le_mul_left k (Nat.succ_le_of_lt hh)
      rw [Nat.succ_eq_add_one,Nat.mul_add,Nat.mul_one] at hp
      omega
    · exact hh
    · have hp := Nat.mul_le_mul_left k (Nat.succ_le_of_lt hh)
      rw [Nat.succ_eq_add_one,Nat.mul_add,Nat.mul_one] at hp
      omega
  rw [hq] at ha
  omega

def addIndex {k : Nat} (i j : Fin k) : Fin k :=
  ⟨(i.val+j.val)%k, Nat.mod_lt _ (by have := i.isLt; omega)⟩

theorem addIndex_right_injective {k : Nat} (i : Fin k) :
    Function.Injective (addIndex i) := by
  intro a b h
  have hm := congrArg Fin.val h
  change (i.val+a.val)%k=(i.val+b.val)%k at hm
  have h' := close_mod hm (by have := a.isLt; omega) (by have := b.isLt; omega)
  exact Fin.ext (by omega)

theorem addIndex_comm {k : Nat} (i j : Fin k) : addIndex i j = addIndex j i := by
  apply Fin.ext
  simp [addIndex,Nat.add_comm]

theorem addIndex_left_injective {k : Nat} (j : Fin k) :
    Function.Injective (fun i => addIndex i j) := by
  intro a b h
  apply addIndex_right_injective j
  simpa only [addIndex_comm j a, addIndex_comm j b] using h

-- Cyclic age: all g consecutive births receive distinct ages at a block.
def age (B b j : Nat) : Nat := (b+B-j)%B

theorem age_injective {B b i j : Nat} (_hb : b<B) (hi : i<B) (hj : j<B)
    (h : age B b i=age B b j) : i=j := by
  have h' := close_mod h (by omega) (by omega)
  omega

theorem age_birth {B b j : Nat} (hb : b<B) (hj : j<B) :
    age B b j = if j≤b then b-j else b+B-j := by
  unfold age
  split
  · rename_i h
    have he : b+B-j=B+(b-j) := by omega
    rw [he,Nat.add_mod_left,Nat.mod_eq_of_lt (by omega : b-j<B)]
  · rename_i h
    exact Nat.mod_eq_of_lt (by omega)

-- The g+1-time exceptional chunk is K_(g+1,g+1) minus the matching of
-- omitted groups. A nonzero cyclic difference gives labels 0,...,g-1.
def exceptionalLabel {g : Nat} (j h : Fin (g+1)) : Nat :=
  age (g+1) j.val h.val - 1

theorem exceptionalLabel_range {g : Nat} (j h : Fin (g+1)) (hne : j≠h) :
    exceptionalLabel j h<g := by
  have hp := j.isLt
  have hh := h.isLt
  have ha := Nat.mod_lt (j.val+(g+1)-h.val) (by omega : 0<g+1)
  have hz : age (g+1) j.val h.val ≠ 0 := by
    intro h0
    have hj : age (g+1) j.val j.val=0 := by simp [age]
    exact hne (Fin.ext (age_injective hp hh hp (h0.trans hj.symm)).symm)
  unfold exceptionalLabel age at *
  omega

theorem exceptionalLabel_fixedTime {g : Nat} (j j' h : Fin (g+1))
    (hne : j≠h) (hne' : j'≠h)
    (he : exceptionalLabel j h=exceptionalLabel j' h) : j=j' := by
  have h1 := j.isLt
  have h2 := j'.isLt
  have hh := h.isLt
  have hz : age (g+1) j.val h.val ≠ 0 := by
    intro h0
    rw [age_birth h1 hh] at h0
    split at h0 <;> (rename_i hc; try omega)
  have hz' : age (g+1) j'.val h.val ≠ 0 := by
    intro h0
    rw [age_birth h2 hh] at h0
    split at h0 <;> (rename_i hc; try omega)
  have hm : age (g+1) j.val h.val=age (g+1) j'.val h.val := by
    unfold exceptionalLabel at he
    omega
  have h := close_mod hm (by omega) (by omega)
  exact Fin.ext (by omega)

theorem exceptionalLabel_fixedGroup {g : Nat} (j h h' : Fin (g+1))
    (hne : j≠h) (hne' : j≠h')
    (he : exceptionalLabel j h=exceptionalLabel j h') : h=h' := by
  have hj := j.isLt
  have h1 := h.isLt
  have h2 := h'.isLt
  have hz : age (g+1) j.val h.val ≠ 0 := by
    intro h0
    have hself : age (g+1) j.val j.val=0 := by simp [age]
    exact hne (Fin.ext (age_injective hj h1 hj (h0.trans hself.symm)).symm)
  have hz' : age (g+1) j.val h'.val ≠ 0 := by
    intro h0
    have hself : age (g+1) j.val j.val=0 := by simp [age]
    exact hne' (Fin.ext (age_injective hj h2 hj (h0.trans hself.symm)).symm)
  have hm : age (g+1) j.val h.val=age (g+1) j.val h'.val := by
    unfold exceptionalLabel at he
    omega
  exact Fin.ext (age_injective hj h1 h2 hm)

-- Arithmetic of the q residual segments: before the exceptional chunk
-- there are q-k-1 ordinary g-chunks; afterwards there are k of them.
theorem residual_lengths (g q k d r : Nat) (hr : r=q+d) (hk : k<q) :
    g*d+g*(q-k-1)=g*(r-k-1) ∧
    g*(r-k-1)+(g+1)+g*k=g*r+1 := by
  have h : d+(q-k-1)=r-k-1 := by omega
  have h' : (r-k-1)+1+k=r := by omega
  constructor
  · rw [← Nat.mul_add,h]
  · calc
      g*(r-k-1)+(g+1)+g*k = g*((r-k-1)+1+k)+1 := by simp only [Nat.mul_add,Nat.mul_one]; omega
      _ = g*r+1 := by rw [h']

theorem palette_length (g q d r : Nat) (hr : r=q+d) :
    q*(g*r+1)+g*d=q*(g*r)+r+d*(g-1) ∨ g=0 := by
  by_cases hg : g=0
  · exact Or.inr hg
  · apply Or.inl
    have he : g-1+1=g := by omega
    have hm : d*(g-1)+d=d*g := by
      calc d*(g-1)+d = d*(g-1+1) := by simp [Nat.mul_add]
           _ = d*g := by rw [he]
    rw [Nat.mul_add,Nat.mul_one,hr]
    rw [Nat.mul_comm g d]
    -- the rewritten product q*(g*(q+d)) is common to both sides
    omega

-- Latin expansion: row groups i, column groups j, and local coordinates u,v.
-- P is the r-color list for each pair of groups. A row palette certificate
-- means (j,k) -> P i j k is injective and lies in the prescribed row interval;
-- similarly for a column palette certificate.
def lift {g B r : Nat} (P : Fin g → Fin B → Fin r → Nat)
    (i : Fin g × Fin r) (j : Fin B × Fin r) : Nat :=
  P i.1 j.1 (addIndex i.2 j.2)

theorem lift_row_injective {g B r : Nat} (P : Fin g → Fin B → Fin r → Nat)
    (h : ∀ i, Function.Injective (fun x : Fin B × Fin r => P i x.1 x.2))
    (i : Fin g × Fin r) : Function.Injective (lift P i) := by
  intro j j' he
  have hj := h i.1 (a₁ := (j.1, addIndex i.2 j.2)) (a₂ := (j'.1, addIndex i.2 j'.2)) (show P i.1 j.1 (addIndex i.2 j.2) = P i.1 j'.1 (addIndex i.2 j'.2) from he)
  have hj1 := congrArg Prod.fst hj
  have hj2 := congrArg Prod.snd hj
  exact Prod.ext hj1 (addIndex_right_injective i.2 hj2)

theorem lift_col_injective {g B r : Nat} (P : Fin g → Fin B → Fin r → Nat)
    (h : ∀ j, Function.Injective (fun x : Fin g × Fin r => P x.1 j x.2))
    (j : Fin B × Fin r) : Function.Injective (fun i => lift P i j) := by
  intro i i' he
  have hi := h j.1 (a₁ := (i.1, addIndex i.2 j.2)) (a₂ := (i'.1, addIndex i'.2 j.2)) (show P i.1 j.1 (addIndex i.2 j.2) = P i'.1 j.1 (addIndex i'.2 j.2) from he)
  have hi1 := congrArg Prod.fst hi
  have hi2 := congrArg Prod.snd hi
  exact Prod.ext hi1 (addIndex_left_injective j.2 hi2)

theorem lift_bounds {g B r : Nat} (P : Fin g → Fin B → Fin r → Nat)
    (rowStart : Fin g → Nat) (colStart : Fin B → Nat)
    (hr : ∀ i j k, rowStart i ≤ P i j k ∧ P i j k < rowStart i+B*r)
    (hc : ∀ i j k, colStart j ≤ P i j k ∧ P i j k < colStart j+g*r+1)
    (i : Fin g × Fin r) (j : Fin B × Fin r) :
    (rowStart i.1 ≤ lift P i j ∧ lift P i j<rowStart i.1+B*r) ∧
    (colStart j.1 ≤ lift P i j ∧ lift P i j<colStart j.1+g*r+1) :=
  ⟨hr _ _ _, hc _ _ _⟩

theorem lift_color_surjective {g B r t : Nat} (P : Fin g → Fin B → Fin r → Nat)
    (hr : 0<r) (hp : ∀ c<t, ∃ i j k, P i j k=c) :
    ∀ c<t, ∃ i j, lift P i j=c := by
  intro c hc
  obtain ⟨i,j,k,h⟩ := hp c hc
  refine ⟨(i,⟨0,hr⟩),(j,k),?_⟩
  unfold lift
  have ha : addIndex (⟨0,hr⟩ : Fin r) k=k := by
    apply Fin.ext
    simp [addIndex,Nat.mod_eq_of_lt k.isLt]
  rw [ha,h]

end DivisibleNearInterval111

#print axioms DivisibleNearInterval111.age_injective
#print axioms DivisibleNearInterval111.age_birth
#print axioms DivisibleNearInterval111.exceptionalLabel_range
#print axioms DivisibleNearInterval111.exceptionalLabel_fixedTime
#print axioms DivisibleNearInterval111.exceptionalLabel_fixedGroup
#print axioms DivisibleNearInterval111.residual_lengths
#print axioms DivisibleNearInterval111.palette_length
#print axioms DivisibleNearInterval111.lift_row_injective
#print axioms DivisibleNearInterval111.lift_col_injective
#print axioms DivisibleNearInterval111.lift_bounds
#print axioms DivisibleNearInterval111.lift_color_surjective
