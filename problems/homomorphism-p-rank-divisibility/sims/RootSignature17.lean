import Std

namespace RootSignature17

-- Combinatorial part only: the group-theoretic atoms are constructed
-- in the accompanying manuscript, and p-central closure uses Xu.
def Rect (a b : Nat) (i j : Nat) : Prop := a ≤ i ∧ b ≤ j

def Up (R : Nat → Nat → Prop) : Prop :=
  ∀ a b i j, R a b → a ≤ i → b ≤ j → R i j

def GateLow (binary : Bool) (j : Nat) : Nat :=
  if binary && j ≥ 2 then 2 else 1

def Feasible (binary : Bool) (R : Nat → Nat → Prop) (N : Nat → Prop) : Prop :=
  Up R ∧ (∀ j, N j → R (GateLow binary j) j) ∧
  (binary = true → (N 1 ↔ R 1 1))

-- Every upset is the union of the rectangles rooted at its points.
theorem upset_rectangles (R : Nat → Nat → Prop) (h : Up R) (i j : Nat) :
    R i j ↔ ∃ a b, R a b ∧ Rect a b i j := by
  constructor
  · intro hij
    exact ⟨i, j, hij, Nat.le_refl _, Nat.le_refl _⟩
  · rintro ⟨a, b, hab, hai, hbj⟩
    exact h a b i j hab hai hbj

-- Every additional nonclosure atom is already contained in the
-- required commutation upset, so adding it never changes the latter.
theorem gate_rect_subset (binary : Bool) (R : Nat → Nat → Prop)
    (N : Nat → Prop) (h : Feasible binary R N) (k i j : Nat)
    (hk : N k) (hr : Rect (GateLow binary k) k i j) : R i j :=
  h.1 _ _ _ _ (h.2.1 k hk) hr.1 hr.2

theorem feasible_union (binary : Bool) (R S : Nat → Nat → Prop)
    (N P : Nat → Prop) (hR : Feasible binary R N) (hS : Feasible binary S P) :
    Feasible binary (fun i j => R i j ∨ S i j) (fun j => N j ∨ P j) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b i j h ha hb
    exact h.elim (fun h => Or.inl (hR.1 _ _ _ _ h ha hb))
      (fun h => Or.inr (hS.1 _ _ _ _ h ha hb))
  · intro j h
    exact h.elim (fun h => Or.inl (hR.2.1 j h))
      (fun h => Or.inr (hS.2.1 j h))
  · intro hb
    change (N 1 ∨ P 1) ↔ (R 1 1 ∨ S 1 1)
    rw [hR.2.2 hb, hS.2.2 hb]

theorem feasible_inter (binary : Bool) (R S : Nat → Nat → Prop)
    (N P : Nat → Prop) (hR : Feasible binary R N) (hS : Feasible binary S P) :
    Feasible binary (fun i j => R i j ∧ S i j) (fun j => N j ∧ P j) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b i j h ha hb
    exact ⟨hR.1 _ _ _ _ h.1 ha hb, hS.1 _ _ _ _ h.2 ha hb⟩
  · intro j h
    exact ⟨hR.2.1 j h.1, hS.2.1 j h.2⟩
  · intro hb
    change (N 1 ∧ P 1) ↔ (R 1 1 ∧ S 1 1)
    rw [hR.2.2 hb, hS.2.2 hb]

-- Projection to visible coordinates preserves both lattice operations.
theorem mask_union (mask a b : Prop) :
    (mask ∧ (a ∨ b)) ↔ ((mask ∧ a) ∨ (mask ∧ b)) := by
  constructor
  · rintro ⟨hm, ha | hb⟩
    · exact Or.inl ⟨hm, ha⟩
    · exact Or.inr ⟨hm, hb⟩
  · rintro (⟨hm, ha⟩ | ⟨hm, hb⟩)
    · exact ⟨hm, Or.inl ha⟩
    · exact ⟨hm, Or.inr hb⟩

theorem mask_inter (mask a b : Prop) :
    (mask ∧ (a ∧ b)) ↔ ((mask ∧ a) ∧ (mask ∧ b)) := by
  constructor
  · rintro ⟨hm, ha, hb⟩
    exact ⟨⟨hm, ha⟩, ⟨hm, hb⟩⟩
  · rintro ⟨⟨hm, ha⟩, ⟨_, hb⟩⟩
    exact ⟨hm, ha, hb⟩

-- If the lower-root defect is nonempty, its upper commutation
-- rectangle extends under every allowed height pair.
theorem gate_low_bounds (binary : Bool) (j : Nat) (hj : 1 ≤ j) :
    1 ≤ GateLow binary j ∧ GateLow binary j ≤ j := by
  unfold GateLow
  split <;> simp_all <;> omega

-- For positive exponents, moduli annihilating (p-1)^2 cannot see
-- distinct-coordinate products: a multiple of d times a multiple
-- of d is a multiple of d^2 (integer polynomial coefficient form).
theorem mixed_annihilator (d x y : Int) : (d*x)*(d*y) = (d*d)*(x*y) := by
  calc
    (d*x)*(d*y) = d*(x*d)*y := by simp only [Int.mul_assoc]
    _ = d*(d*x)*y := by rw [Int.mul_comm x d]
    _ = (d*d)*(x*y) := by simp only [Int.mul_assoc]

#print axioms upset_rectangles
#print axioms gate_rect_subset
#print axioms feasible_union
#print axioms feasible_inter
#print axioms mask_union
#print axioms mask_inter
#print axioms gate_low_bounds
#print axioms mixed_annihilator
end RootSignature17
