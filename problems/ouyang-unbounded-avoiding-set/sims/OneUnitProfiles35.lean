import Std

namespace OneUnitProfiles35

/-- The three distinct neighbours of an isolated occupied vertex. -/
structure NeighbourTriple (α : Type) where
  x : α
  y : α
  z : α
  hxy : x ≠ y
  hxz : x ≠ z
  hyz : y ≠ z

/-- At least two of three distinct neighbours are B1 if every neighbour
is B1 or B3 and there is at most one B3 vertex in the whole graph. -/
theorem two_of_three_are_B1 {α : Type} (B1 B3 : α → Prop)
    (hunique : ∀ x y, B3 x → B3 y → x = y)
    (t : NeighbourTriple α)
    (hx : B1 t.x ∨ B3 t.x) (hy : B1 t.y ∨ B3 t.y)
    (hz : B1 t.z ∨ B3 t.z) :
    (B1 t.x ∧ B1 t.y) ∨ (B1 t.x ∧ B1 t.z) ∨ (B1 t.y ∧ B1 t.z) := by
  by_cases hx3 : B3 t.x
  · have hy1 : B1 t.y := by
      rcases hy with h | h
      · exact h
      · have hEq : t.y = t.x := hunique t.y t.x h hx3
        exact False.elim (t.hxy hEq.symm)
    have hz1 : B1 t.z := by
      rcases hz with h | h
      · exact h
      · have hEq : t.z = t.x := hunique t.z t.x h hx3
        exact False.elim (t.hxz hEq.symm)
    exact Or.inr (Or.inr ⟨hy1, hz1⟩)
  · have hx1 : B1 t.x := by
      rcases hx with h | h
      · exact h
      · exact False.elim (hx3 h)
    by_cases hy1 : B1 t.y
    · exact Or.inl ⟨hx1, hy1⟩
    · have hy3 : B3 t.y := by
        rcases hy with h | h
        · exact False.elim (hy1 h)
        · exact h
      have hz1 : B1 t.z := by
        rcases hz with h | h
        · exact h
        · have hEq : t.z = t.y := hunique t.z t.y h hy3
          exact False.elim (t.hyz hEq.symm)
      exact Or.inr (Or.inl ⟨hx1, hz1⟩)

/-- The local incidence consequence: every such triple has at least two B1
neighbours. -/
noncomputable def b1Count {α : Type} (B1 : α → Prop) (t : NeighbourTriple α) : Nat := by
  classical
  exact (if B1 t.x then 1 else 0) + (if B1 t.y then 1 else 0) + (if B1 t.z then 1 else 0)

theorem b1_count_ge_two {α : Type} (B1 B3 : α → Prop)
    (hunique : ∀ x y, B3 x → B3 y → x = y)
    (t : NeighbourTriple α)
    (hx : B1 t.x ∨ B3 t.x) (hy : B1 t.y ∨ B3 t.y)
    (hz : B1 t.z ∨ B3 t.z) :
    2 ≤ b1Count B1 t := by
  classical
  rcases two_of_three_are_B1 B1 B3 hunique t hx hy hz with h | h | h
  · simp [b1Count, h.1, h.2]
  · simp [b1Count, h.1, h.2]
  · simp [b1Count, h.1, h.2]

/-- Count isolated-vertex neighbourhoods having zero B1 neighbours. -/
noncomputable def zeroB1Count {α : Type} (B1 : α → Prop)
    (ts : List (NeighbourTriple α)) : Nat := by
  classical
  exact List.countP (fun t => decide (b1Count B1 t = 0)) ts

/-- Count isolated-vertex neighbourhoods having exactly one B1 neighbour. -/
noncomputable def oneB1Count {α : Type} (B1 : α → Prop)
    (ts : List (NeighbourTriple α)) : Nat := by
  classical
  exact List.countP (fun t => decide (b1Count B1 t = 1)) ts

theorem zeroB1Count_eq_zero {α : Type} (B1 B3 : α → Prop)
    (hunique : ∀ x y, B3 x → B3 y → x = y)
    (ts : List (NeighbourTriple α))
    (hclass : ∀ t, t ∈ ts →
      (B1 t.x ∨ B3 t.x) ∧ (B1 t.y ∨ B3 t.y) ∧ (B1 t.z ∨ B3 t.z)) :
    zeroB1Count B1 ts = 0 := by
  classical
  apply List.countP_eq_zero.mpr
  intro t ht hzero
  have htwo := b1_count_ge_two B1 B3 hunique t (hclass t ht).1
    (hclass t ht).2.1 (hclass t ht).2.2
  have hz : b1Count B1 t = 0 := of_decide_eq_true hzero
  omega

theorem oneB1Count_eq_zero {α : Type} (B1 B3 : α → Prop)
    (hunique : ∀ x y, B3 x → B3 y → x = y)
    (ts : List (NeighbourTriple α))
    (hclass : ∀ t, t ∈ ts →
      (B1 t.x ∨ B3 t.x) ∧ (B1 t.y ∨ B3 t.y) ∧ (B1 t.z ∨ B3 t.z)) :
    oneB1Count B1 ts = 0 := by
  classical
  apply List.countP_eq_zero.mpr
  intro t ht hone
  have htwo := b1_count_ge_two B1 B3 hunique t (hclass t ht).1
    (hclass t ht).2.1 (hclass t ht).2.2
  have ho : b1Count B1 t = 1 := of_decide_eq_true hone
  omega

/-- Exact arithmetic classification of the one-unit residual defects.
The premise hb3simple is supplied by the preceding incidence lemmas when
b3=1 and every isolated-vertex neighbour is B1 or B3. -/
theorem residual_profiles
    (c d f b3 i0 i1 i2 : Nat)
    (hdef : 2*c + d + 2*f = 4)
    (hd : d = 0 ∨ d = 2)
    (hb3 : b3 ≤ 1)
    (hineq : 3*b3 + 2*d + i0 ≤ c + 4)
    (hi : i2 ≤ 3*c)
    (hf : f = 2*i0 + i1)
    (hcount : 3*i0 + 2*i1 + i2 = 3*b3 + d)
    (hb3simple : b3 = 1 → i0 = 0 ∧ i1 = 0) :
    (b3=0 ∧ d=0 ∧ c=2 ∧ f=0 ∧ i0=0 ∧ i1=0 ∧ i2=0) ∨
    (b3=0 ∧ d=2 ∧ c=0 ∧ f=1 ∧ i0=0 ∧ i1=1 ∧ i2=0) ∨
    (b3=0 ∧ d=2 ∧ c=1 ∧ f=0 ∧ i0=0 ∧ i1=0 ∧ i2=2) ∨
    (b3=1 ∧ d=0 ∧ c=2 ∧ f=0 ∧ i0=0 ∧ i1=0 ∧ i2=3) := by
  rcases hd with hd | hd
  · subst d
    by_cases hz : b3 = 0
    · subst b3
      omega
    · have h1 : b3 = 1 := by omega
      subst b3
      rcases hb3simple rfl with ⟨hi0, hi1⟩
      subst i0
      subst i1
      omega
  · subst d
    have hb0 : b3 = 0 := by omega
    subst b3
    by_cases hc : c = 0
    · subst c
      have hf1 : f = 1 := by omega
      subst f
      have hi0 : i0 = 0 := by omega
      have hi1 : i1 = 1 := by omega
      subst i0
      subst i1
      omega
    · have hc1 : c = 1 := by omega
      subst c
      have hf0 : f = 0 := by omega
      subst f
      have hi0 : i0 = 0 := by omega
      have hi1 : i1 = 0 := by omega
      subst i0
      subst i1
      omega

end OneUnitProfiles35

#print axioms OneUnitProfiles35.two_of_three_are_B1
#print axioms OneUnitProfiles35.b1_count_ge_two
#print axioms OneUnitProfiles35.zeroB1Count_eq_zero
#print axioms OneUnitProfiles35.oneB1Count_eq_zero
#print axioms OneUnitProfiles35.residual_profiles

namespace OneUnitProfiles35

/-- Global count and parity in the b3=0,d=0 residual profile. -/
theorem profile_b3_zero_d_zero (e z s0 b1 g u s n : Nat)
    (hz : z = s0) (hc : 2+z=e) (hd : b1=3*s0)
    (ha : g=2*e) (hb : u=2*e+g+b1)
    (hdeg : 2*e+2*s+s0=3*u) (hdef : 8*s+1=9*n)
    (hmod : n%16=1) : n=8*s0+9 ∧ s0%2=1 := by omega

/-- Global count and parity in the b3=0,d=2,c=0 residual profile. -/
theorem profile_b3_zero_d_two_c_zero (e z s0 b1 g u s n : Nat)
    (hz : z+1=s0) (hc : z=e) (hd : 2+b1=3*s0)
    (ha : g=2*e) (hb : u=2*e+g+b1)
    (hdeg : 2*e+2*s+s0=3*u) (hdef : 8*s+1=9*n)
    (hmod : n%16=1) : n=8*e+1 ∧ e%2=0 := by omega

/-- Global count and parity in the b3=0,d=2,c=1 residual profile. -/
theorem profile_b3_zero_d_two_c_one (e z s0 b1 g u s n : Nat)
    (hz : z+2=s0) (hc : 1+z=e) (hd : 2+b1=3*s0)
    (ha : g=2*e) (hb : u=2*e+g+b1)
    (hdeg : 2*e+2*s+s0=3*u) (hdef : 8*s+1=9*n)
    (hmod : n%16=1) : n=8*e+1 ∧ e%2=0 := by omega

/-- Global count and parity in the b3=1,d=0 residual profile. -/
theorem profile_b3_one_d_zero (e z s0 b1 g u s n : Nat)
    (hz : z+3=s0) (hc : 2+z=e) (hd : b1+3=3*s0)
    (ha : g=2*e) (hb : u=2*e+g+b1+1)
    (hdeg : 2*e+2*s+s0=3*u) (hdef : 8*s+1=9*n)
    (hmod : n%16=1) : n=8*e+1 ∧ e%2=0 := by omega

end OneUnitProfiles35

#print axioms OneUnitProfiles35.profile_b3_zero_d_zero
#print axioms OneUnitProfiles35.profile_b3_zero_d_two_c_zero
#print axioms OneUnitProfiles35.profile_b3_zero_d_two_c_one
#print axioms OneUnitProfiles35.profile_b3_one_d_zero
