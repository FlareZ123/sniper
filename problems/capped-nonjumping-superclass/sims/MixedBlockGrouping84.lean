import Std

namespace MixedBlockGrouping84

def DiagFree (M : Nat → Nat → Prop) : Prop :=
  ∀ i j k l, i < j → k < l → M i k → ¬ M i l → ¬ M j k → M j l → False

def AllOne (M : Nat → Nat → Prop) (R C : Nat → Nat → Prop) (i j : Nat) : Prop :=
  ∀ x y, R i x → C j y → M x y

/-- The all-one quotient preserves diagonal avoidance for separated ordered groups. -/
theorem allOne_quotient (M : Nat → Nat → Prop) (R C : Nat → Nat → Prop)
    (hM : DiagFree M)
    (hR : ∀ i j x y, i < j → R i x → R j y → x < y)
    (hC : ∀ k l x y, k < l → C k x → C l y → x < y) :
    DiagFree (AllOne M R C) := by
  classical
  intro i j k l hij hkl hik hil hjk hjl
  have hw1 : ∃ x y, R i x ∧ C l y ∧ ¬ M x y := by
    apply Classical.byContradiction
    intro h
    apply hil
    intro x y hr hc
    apply Classical.byContradiction
    intro hm
    exact h ⟨x,y,hr,hc,hm⟩
  have hw2 : ∃ x y, R j x ∧ C k y ∧ ¬ M x y := by
    apply Classical.byContradiction
    intro h
    apply hjk
    intro x y hr hc
    apply Classical.byContradiction
    intro hm
    exact h ⟨x,y,hr,hc,hm⟩
  obtain ⟨x,v,hx,hv,hxv⟩ := hw1
  obtain ⟨y,u,hy,hu,hyu⟩ := hw2
  exact hM x y u v (hR i j x y hij hx hy) (hC k l u v hkl hu hv)
    (hik x u hx hu) hxv hyu (hjl y v hy hv)

/-- Representatives in increasing order always form an inherited ordered matrix. -/
theorem representatives (M : Nat → Nat → Prop) (r c : Nat → Nat)
    (hM : DiagFree M) (hr : ∀ i j, i < j → r i < r j)
    (hc : ∀ i j, i < j → c i < c j) : DiagFree (fun i j => M (r i) (c j)) := by
  intro i j k l hij hkl
  exact hM (r i) (r j) (c k) (c l) (hr i j hij) (hc k l hkl)

/-- Every 01 column precedes every 10 column for the fixed ordered row pair. -/
theorem switch_order (M : Nat → Nat → Prop) (hM : DiagFree M)
    (x y u v : Nat) (hxy : x < y)
    (hu0 : ¬ M x u) (hu1 : M y u) (hv1 : M x v) (hv0 : ¬ M y v) : u < v := by
  rcases Nat.lt_trichotomy u v with h | h | h
  · exact h
  · subst v; exact False.elim (hu0 hv1)
  · exact False.elim (hM x y v u hxy h hv1 hu0 hv0 hu1)

/-- Two ordered disjoint column groups cannot each contain both unequal types. -/
theorem no_two_switch_blocks (M : Nat → Nat → Prop) (hM : DiagFree M)
    (x y u v : Nat) (hxy : x < y) (huv : u < v)
    (hu1 : M x u) (hu0 : ¬ M y u) (hv0 : ¬ M x v) (hv1 : M y v) : False :=
  hM x y u v hxy huv hu1 hv0 hu0 hv1

/-- The three repair categories are disjoint, and omit only holes. -/
theorem repair_split (rowAffected colAffected hole : Prop)
    (hrow : hole → rowAffected) (hcol : hole → colAffected) :
    (¬ hole ↔ (¬ rowAffected) ∨ (rowAffected ∧ ¬ colAffected) ∨
      (rowAffected ∧ colAffected ∧ ¬ hole)) := by
  classical
  constructor
  · intro hn
    by_cases hr : rowAffected
    · by_cases hc : colAffected
      · exact Or.inr (Or.inr ⟨hr,hc,hn⟩)
      · exact Or.inr (Or.inl ⟨hr,hc⟩)
    · exact Or.inl hr
  · intro h hh
    rcases h with hr | ⟨_,hc⟩ | ⟨_,_,hn⟩
    · exact hr (hrow hh)
    · exact hc (hcol hh)
    · exact hn hh

/-- Moderate group aspects guarantee that the interaction term dominates both sides. -/
theorem aspect_product (a b n : Nat) (hab : a*b ≤ n) (ha : a ≤ b*b) : a*a ≤ n*b := by
  calc
    a*a ≤ a*(b*b) := Nat.mul_le_mul_left a ha
    _ = (a*b)*b := by simp [Nat.mul_assoc]
    _ ≤ n*b := Nat.mul_le_mul_right b hab

/-- Cubed square-root switch charge at the ST mixed-block scale. -/
theorem switch_charge (i a b n c : Nat)
    (h : i^3*(a*b)^2 ≤ c^3*n^4) (hab : a*b ≤ n) :
    (i*a*b*n)^3 ≤ c^3*n^8 := by
  calc
    (i*a*b*n)^3 = (i^3*(a*b)^2)*((a*b)*n^3) := by
      simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ ≤ (c^3*n^4)*((a*b)*n^3) := Nat.mul_le_mul_right _ h
    _ ≤ (c^3*n^4)*(n*n^3) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hab)
    _ = c^3*n^8 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

/-- Cubed light-shore additive charge in the grouped-mixed theorem. -/
theorem additive_charge (i a b n c l : Nat)
    (h : i^3*(a*b)^2 ≤ c^3*n^4) (ha : l^3*b ≤ a^2) :
    (b*i*l)^3 ≤ c^3*n^4 := by
  calc
    (b*i*l)^3 = (i^3*b^2)*(l^3*b) := by
      simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ ≤ (i^3*b^2)*a^2 := Nat.mul_le_mul_left _ ha
    _ = i^3*(a*b)^2 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ ≤ c^3*n^4 := h

/-- The ninth-power form of the grouped interaction charge. -/
theorem interaction_charge (i a b n c l : Nat)
    (h : i^3*(a*b)^2 ≤ c^3*n^4) (ha : 0 < a) (hb : l^3*b^2 ≤ n*a) :
    (l*a*n*(b*i)^2)^3 ≤ c^6*n^12 := by
  have hh := Nat.mul_le_mul h h
  have hmul : a*(l*a*n*(b*i)^2)^3 ≤ a*(c^6*n^12) := by
    calc
      a*(l*a*n*(b*i)^2)^3 = ((i^3*(a*b)^2)*(i^3*(a*b)^2))*(l^3*b^2*n^3) := by
        simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ ((c^3*n^4)*(c^3*n^4))*(l^3*b^2*n^3) := Nat.mul_le_mul_right _ hh
      _ ≤ ((c^3*n^4)*(c^3*n^4))*(n*a*n^3) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hb)
      _ = a*(c^6*n^12) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  exact Nat.le_of_mul_le_mul_left hmul ha

#print axioms allOne_quotient
#print axioms representatives
#print axioms switch_order
#print axioms no_two_switch_blocks
#print axioms repair_split
#print axioms aspect_product
#print axioms switch_charge
#print axioms additive_charge
#print axioms interaction_charge
end MixedBlockGrouping84
